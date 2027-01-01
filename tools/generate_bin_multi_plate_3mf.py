#!/usr/bin/env python3
"""Generate multi-plate 3MF files from bin.scad for the per-connector MakerWorld listings.

Per listing (see LISTINGS in make_listing_scad.py) 16 files are written to export/3mf/:
depth {40, 80} x height {20, 40, 70, 100} x {small (A1 mini), medium (A1)}. Each plate holds
one bin; the outer width of a bin is n x the grid pitch of the board, one n per plate.

    .venv/bin/python tools/generate_bin_multi_plate_3mf.py --batch --dryrun
    .venv/bin/python tools/generate_bin_multi_plate_3mf.py --batch --single-method opengrid_snap \
        --profile-renders export/listings/bin-opengrid.scad
    .venv/bin/python tools/generate_bin_multi_plate_3mf.py --batch --single-method snaps_multiboard \
        --single-generation simplicity --profile-renders export/listings/bin-snaps.scad

The script renders each bin via OpenSCAD to an intermediate 3MF, extracts the mesh, and
assembles a combined 3MF with Bambu-style `Metadata/model_settings.config` plate assignments.
"""

from __future__ import annotations

import argparse
import copy
import html
import json
import math
import subprocess
import sys
import tempfile
import zipfile
from dataclasses import dataclass
from datetime import datetime
from pathlib import Path
import xml.etree.ElementTree as ET

sys.path.insert(0, str(Path(__file__).resolve().parent))
from opengrid_support import add_support_blockers  # noqa: E402
from make_listing_scad import LISTINGS, STARTER_LISTINGS, STARTER_SIZES, starter_size  # noqa: E402


def _run_png_render(cmd: list[str], attempts: int = 3) -> None:
    """Run an OpenSCAD PNG render; retry when OpenSCAD crashes (it segfaults now and then on PNG output)."""
    for attempt in range(1, attempts + 1):
        result = subprocess.run(cmd, capture_output=True)
        if result.returncode == 0:
            return
        if result.returncode > 0 or attempt == attempts:
            raise subprocess.CalledProcessError(result.returncode, cmd, result.stdout, result.stderr)
        print(f"OpenSCAD crashed (signal {-result.returncode}), retrying ({attempt}/{attempts - 1})", file=sys.stderr)


try:
    from PIL import Image, ImageDraw, ImageFont

    PIL_AVAILABLE = True
except ImportError:
    Image = None  # type: ignore[assignment]
    ImageDraw = None  # type: ignore[assignment]
    ImageFont = None  # type: ignore[assignment]
    PIL_AVAILABLE = False


PROJECT_ROOT = Path(__file__).resolve().parent.parent

CORE_NS = "http://schemas.microsoft.com/3dmanufacturing/core/2015/02"


ET.register_namespace("", CORE_NS)


ONE_BY_ONE_PNG = (
    b"\x89PNG\r\n\x1a\n"
    b"\x00\x00\x00\rIHDR"
    b"\x00\x00\x00\x01\x00\x00\x00\x01\x08\x06\x00\x00\x00\x1f\x15\xc4\x89"
    b"\x00\x00\x00\x0cIDATx\x9cc```\xf8\xcf\xc0\x00\x00\x03\x01\x01\x00\xc9\xfe\x92\xef"
    b"\x00\x00\x00\x00IEND\xaeB`\x82"
)


PROJECT_TEMPLATE_ALIASES = {
    "default": "example_bambu_smf_file_two_plates-A1.3mf",
    "a1": "example_bambu_smf_file_two_plates-A1.3mf",
    "a1_mini": "example_bambu_smf_file_two_plates-A1_mini.3mf",
    "none": "",
}


# Size matrix (see doc/plan-listings.md): inner depth and inner height per profile, plus the
# largest outer width per printer. A bin is n x pitch wide on the outside, one n per plate.
DEPTHS = (40, 80)
HEIGHTS = (20, 40, 70, 100)
SMALL_MAX_OUTER_WIDTH = 170.0   # A1 mini (180 mm bed)
MEDIUM_MAX_OUTER_WIDTH = 240.0  # A1 (256 mm bed)
SIDE_WALL_THICKNESS = 3.0       # side_wall_thickness in bin.scad for the default walls (wall_thickness = 3)
BED_MARGIN = 2.0                # mm that a plate's bounding box must stay clear of the bed size


def width_counts(pitch: float) -> tuple[list[int], list[int]]:
    """Plate numbers n (outer width n x pitch) for the small and the medium printer."""
    small_max = int(SMALL_MAX_OUTER_WIDTH // pitch)
    medium_max = int(MEDIUM_MAX_OUTER_WIDTH // pitch)
    return list(range(1, small_max + 1)), list(range(small_max + 1, medium_max + 1))


# Per listing whose fitting does not fit on a bin of one grid unit: the smallest outer width in whole mm
# that leaves fitting_edge_clearance (3 mm) on both sides of it. Narrower bins come out without a fitting.
MIN_OUTER_WIDTH = {"opengrid": 31.0, "snaps": 27.0, "snaps-original": 30.0, "multiconnect": 27.0}


def inner_width_for(n: int, pitch: float, key: str) -> float:
    return max(n * pitch, MIN_OUTER_WIDTH.get(key, 0)) - 2 * SIDE_WALL_THICKNESS


@dataclass
class Plate:
    """One bin or tray on its own plate."""
    name: str
    model_name: str
    defines: list[str]  # OpenSCAD settings, as name=value
    outer_width: float


@dataclass
class Job:
    output: Path
    key: str
    mounting_method: str
    multiboard_generation: str
    inner_depth: float
    inner_height: float
    inner_widths: list[float]
    pitch: float
    project_template_alias: str | None = None
    printer: str | None = None  # small or medium; None = from the file name
    size_name: str | None = None  # Small, Medium or Large for a single starter bin
    plates: list[Plate] | None = None  # own plates instead of one per inner width (Gridfinity listing)


@dataclass
class RenderedObject:
    element: ET.Element
    face_count: int
    bbox: tuple[float, float, float, float, float, float]


@dataclass
class RenderedPreview:
    plate: bytes
    plate_small: bytes
    plate_no_light: bytes
    top: bytes
    pick: bytes


METHOD_ALIASES = {
    "multibin": "rails_lite_multibin", "multibin_rails": "rails_lite_multibin", "multibin rails": "rails_lite_multibin",
    "round pegs": "pegs_round", "multiboard pegs": "pegs_multiboard", "multiboard snaps": "snaps_multiboard",
    "skadis hooks": "hooks_skadis", "opengrid snap": "opengrid_snap",
}
VALID_METHODS = sorted({cfg["method"] for cfg in LISTINGS.values()})
MULTIBOARD_GENERATIONS = ("simplicity", "original")


def _norm_mounting_method(method: str) -> str:
    key = method.strip().lower()
    key = METHOD_ALIASES.get(key, key)
    if key not in VALID_METHODS:
        raise ValueError(f"Unsupported mounting_method '{method}'. Valid values: {', '.join(VALID_METHODS)}")
    return key


def _job_generation(job: Job) -> str:
    return job.multiboard_generation


def _float_text(value: float) -> str:
    text = f"{value:.6f}".rstrip("0").rstrip(".")
    return text if text else "0"


def _model_name(inner_width: float, inner_depth: float, inner_height: float) -> str:
    return f"bin_{_float_text(inner_width)}x{_float_text(inner_depth)}x{_float_text(inner_height)}"


def _plate_name(inner_width: float, inner_depth: float, inner_height: float) -> str:
    return f"Bin {_float_text(inner_width)} x {_float_text(inner_depth)} x {_float_text(inner_height)}"


def _job_printer(job: Job) -> str:
    if job.printer:
        return job.printer
    return "small" if job.output.stem.endswith("_small") else "medium"


def _width_range(job: Job) -> tuple[int, int]:
    return int(math.floor(min(job.inner_widths))), int(math.floor(max(job.inner_widths)))


def _title_and_description(job: Job) -> tuple[str, str]:
    cfg = LISTINGS[job.key]
    min_w, max_w = _width_range(job)
    title = f"Depth {_float_text(job.inner_depth)} mm, height {_float_text(job.inner_height)} mm, widths {min_w}-{max_w} mm"
    printer = "A1 mini and larger printers" if _job_printer(job) == "small" else "A1 and larger printers"
    if job.size_name:
        size = " x ".join(_float_text(v) for v in (job.inner_widths[0], job.inner_depth, job.inner_height))
        return f"{job.size_name} bin, {size} mm inside", "\n".join([
            f"Bin for {cfg['board']}, {cfg['connector']}",
            f"Inside: {size} mm (width x depth x height)",
            f"For {printer}",
        ])
    description = "\n".join([
        f"Bin for {cfg['board']}, {cfg['connector']}",
        f"Inner depth {_float_text(job.inner_depth)} mm, inner height {_float_text(job.inner_height)} mm",
        f"Inner widths {min_w} to {max_w} mm (one size per plate)",
        f"For {printer}",
    ])
    return title, description


def _html_output_path(job: Job) -> Path:
    return job.output.parent / f"{job.output.name}.html"


def _social_image_output_path(html_path: Path) -> Path:
    return html_path.with_name(f"{html_path.stem}__mw.jpeg")


def _load_social_font(size: int, *, bold: bool = False):
    if not PIL_AVAILABLE:
        raise RuntimeError("Pillow is required to render social images")

    font_candidates = [
        "/System/Library/Fonts/Supplemental/Arial Bold.ttf" if bold else "/System/Library/Fonts/Supplemental/Arial.ttf",
        "/System/Library/Fonts/Supplemental/Helvetica.ttc",
        "/Library/Fonts/Arial.ttf",
    ]
    for candidate in font_candidates:
        path = Path(candidate)
        if path.exists():
            try:
                return ImageFont.truetype(str(path), size=size)
            except OSError:
                continue
    return ImageFont.load_default()


def _wrap_text_line(draw, text: str, font, max_width: int) -> list[str]:
    words = text.split()
    if not words:
        return [""]

    lines: list[str] = []
    current = words[0]
    for word in words[1:]:
        trial = f"{current} {word}"
        trial_width = draw.textbbox((0, 0), trial, font=font)[2]
        if trial_width <= max_width:
            current = trial
        else:
            lines.append(current)
            current = word
    lines.append(current)
    return lines



PROFILE_RENDER_VIEWS = (-70, 110)  # camera z-rotation: front, back (connectors)
PROFILE_RENDER_BACKGROUND = (255, 255, 229)  # OpenSCAD Cornfield background


def _job_plates(job: Job) -> list[Plate]:
    if job.plates:
        return job.plates
    return [
        Plate(_plate_name(w, job.inner_depth, job.inner_height), _model_name(w, job.inner_depth, job.inner_height),
              _openscad_defines(job, w)[1::2], w + 2 * SIDE_WALL_THICKNESS)
        for w in job.inner_widths
    ]


def _openscad_defines(job: Job, inner_width: float) -> list[str]:
    return [
        "-D", f'mounting_system="{_norm_mounting_method(job.mounting_method)}"',
        "-D", f'multiboard_generation="{_job_generation(job)}"',
        "-D", f"inner_width={_float_text(inner_width)}",
        "-D", f"inner_depth={_float_text(job.inner_depth)}",
        "-D", f"inner_height={_float_text(job.inner_height)}",
    ]


def _render_profile_image(scad_path: Path, job: Job, output_png: Path) -> None:
    """Render a front and a back view of a typical bin of the job, side by side."""
    cfg = LISTINGS[job.key]
    widths = sorted(job.inner_widths)
    width = widths[len(widths) // 2]
    view_w, view_h = 800, 900
    canvas = Image.new("RGB", (2 * view_w, 1200), PROFILE_RENDER_BACKGROUND)
    for idx, rot_z in enumerate(PROFILE_RENDER_VIEWS):
        view_png = output_png.with_name(f"{output_png.stem}_{idx}.png")
        cmd = [
            "openscad", "--backend=manifold", "-o", str(view_png), "--render", "--autocenter", "--viewall",
            "--colorscheme=Cornfield", f"--camera=0,0,0,62,0,{rot_z},0", f"--imgsize={view_w},{view_h}",
            *_openscad_defines(job, width),
            str(scad_path),
        ]
        _run_png_render(cmd)
        with Image.open(view_png) as view:
            # Shrink a little so wide bins keep a margin to the edge of the image.
            fitted = view.convert("RGB").crop((0, 60, view_w, view_h - 40))
            fitted = fitted.resize((int(view_w * 0.88), int(fitted.height * 0.88)), Image.LANCZOS)
            canvas.paste(fitted, (idx * view_w + (view_w - fitted.width) // 2, 20 + (800 - fitted.height) // 2))
        view_png.unlink()

    min_w, max_w = _width_range(job)
    printer = "A1 mini and larger" if _job_printer(job) == "small" else "A1 and larger"
    connector = cfg["connector"]
    if not connector.startswith("openGrid"):  # keep the brand spelling
        connector = connector[0].upper() + connector[1:]
    lines = [
        (f"Depth {_float_text(job.inner_depth)} mm, height {_float_text(job.inner_height)} mm", 72, True),
        (f"Inner widths {min_w} to {max_w} mm, one size per plate", 46, False),
        (f"{connector} for {cfg['board']}, {printer}", 40, False),
    ]
    if job.size_name:
        size = " x ".join(_float_text(v) for v in (width, job.inner_depth, job.inner_height))
        lines[0] = (f"{job.size_name} bin", 72, True)
        lines[1] = (f"{size} mm inside (width x depth x height)", 46, False)
    draw = ImageDraw.Draw(canvas)
    panel_top = 860
    draw.rectangle([(0, panel_top), canvas.size], fill=(34, 34, 34))
    y = panel_top + 50
    for text, size, bold in lines:
        font = _load_social_font(size, bold=bold)
        draw.text((70, y), text, font=font, fill=(255, 255, 255) if bold else (215, 215, 215))
        y += int(size * 1.45)
    canvas.save(output_png)


def _write_job_html(job: Job, render_scad: Path | None = None) -> Path:
    """Write <3mf>.html with the title and description, and the profile image when a SCAD is given."""
    html_path = _html_output_path(job)
    title, description = _title_and_description(job)
    html_path.parent.mkdir(parents=True, exist_ok=True)
    html_doc = (
        "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"utf-8\">\n"
        f"  <title>{html.escape(title)}</title>\n</head>\n<body>\n"
        f"  <h1>{html.escape(title)}</h1>\n"
        f"  <p>{html.escape(description).replace(chr(10), '<br>')}</p>\n"
    )
    if render_scad is not None:
        social_image_path = _social_image_output_path(html_path)
        render_png = html_path.with_name(f"{html_path.stem}__render.png")
        _render_profile_image(render_scad, job, render_png)
        with Image.open(render_png) as im:
            im.convert("RGB").save(social_image_path, format="JPEG", quality=92, optimize=True)
        render_png.unlink()
        html_doc += f"  <img src=\"{social_image_path.name}\" alt=\"{html.escape(title)}\">\n"
    html_doc += "</body>\n</html>\n"
    html_path.write_text(html_doc, encoding="utf-8")
    return html_path


def plate_columns(plate_count: int) -> int:
    if not 1 <= plate_count <= 36:
        raise ValueError("plate_count must be between 1 and 36")
    return math.ceil(math.sqrt(plate_count))


def _render_variant_3mf(scad_path: Path, output_3mf: Path, plate: Plate) -> None:
    cmd = ["openscad", "--backend=manifold", "-o", str(output_3mf), *[a for d in plate.defines for a in ("-D", d)], str(scad_path)]
    result = subprocess.run(cmd, capture_output=True, text=True)
    log = result.stdout + result.stderr
    if result.returncode != 0 or "WARNING" in log or "ERROR" in log:
        raise RuntimeError(f"OpenSCAD failed for {plate.name}:\n{log}")


def _render_variant_png(
    scad_path: Path, output_png: Path, plate: Plate, img_width: int, img_height: int, camera_distance: float
) -> None:
    cmd = [
        "openscad", "--backend=manifold", "-o", str(output_png), "--render", "--autocenter",
        "--camera", f"0,0,0,55,0,115,{_float_text(camera_distance)}",
        "--imgsize", f"{img_width},{img_height}",
        *[a for d in plate.defines for a in ("-D", d)],
        str(scad_path),
    ]
    _run_png_render(cmd)


def _extract_single_object(three_mf_path: Path) -> RenderedObject:
    """Read the mesh of an OpenSCAD 3MF, centre it on x/y (bounding box) and return it with its bbox."""
    with zipfile.ZipFile(three_mf_path, "r") as zf:
        model_xml = zf.read("3D/3dmodel.model")

    root = ET.fromstring(model_xml)
    resources = root.find(f"{{{CORE_NS}}}resources")
    if resources is None:
        raise ValueError(f"3MF is missing resources: {three_mf_path}")
    obj = resources.find(f"{{{CORE_NS}}}object")
    if obj is None:
        raise ValueError(f"3MF does not contain an object: {three_mf_path}")
    mesh = obj.find(f"{{{CORE_NS}}}mesh")
    if mesh is None:
        raise ValueError(f"3MF object has no mesh: {three_mf_path}")
    triangles = mesh.find(f"{{{CORE_NS}}}triangles")
    face_count = len(list(triangles)) if triangles is not None else 0
    vertices = mesh.find(f"{{{CORE_NS}}}vertices")
    if vertices is None:
        raise ValueError(f"3MF object has no vertices: {three_mf_path}")

    points = [(float(v.get("x", "0")), float(v.get("y", "0")), float(v.get("z", "0"))) for v in vertices.findall(f"{{{CORE_NS}}}vertex")]
    if not points:
        raise ValueError(f"3MF object has no vertex data: {three_mf_path}")
    xs, ys, zs = zip(*points)
    bbox = (min(xs), min(ys), min(zs), max(xs), max(ys), max(zs))
    centre_x, centre_y = (bbox[0] + bbox[3]) / 2, (bbox[1] + bbox[4]) / 2

    # The bin is not centred on x (the connectors stick out behind it), so centre the
    # bounding box on the plate. The z shift of -17.5 matches the item transform below (+17.5),
    # as Bambu Studio writes it when it re-saves the file.
    z_offset = -17.5
    for vert, (x_val, y_val, z_val) in zip(vertices.findall(f"{{{CORE_NS}}}vertex"), points):
        vert.set("x", _float_text(x_val - centre_x))
        vert.set("y", _float_text(y_val - centre_y))
        vert.set("z", _float_text(z_val + z_offset))
    return RenderedObject(copy.deepcopy(obj), face_count, bbox)


def _build_root_model_xml(object_ids: list[int], part_ids: list[int], x_offsets: list[float], y_offsets: list[float]) -> bytes:
    ns_bambu = "{http://schemas.bambulab.com/package/2021}"
    ns_p = "{http://schemas.microsoft.com/3dmanufacturing/production/2015/06}"

    model = ET.Element(
        f"{{{CORE_NS}}}model",
        {
            "unit": "millimeter",
            "{http://www.w3.org/XML/1998/namespace}lang": "en-US",
            "xmlns:BambuStudio": "http://schemas.bambulab.com/package/2021",
            "xmlns:p": "http://schemas.microsoft.com/3dmanufacturing/production/2015/06",
            "requiredextensions": "p",
        },
    )

    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "Application"}).text = "BambuStudio-02.06.00.51"
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "BambuStudio:3mfVersion"}).text = "1"
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "Copyright"}).text = ""
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "CreationDate"}).text = datetime.now().strftime("%Y-%m-%d")
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "Description"}).text = ""
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "Designer"}).text = ""
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "DesignerCover"}).text = ""
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "DesignerUserId"}).text = "2084519564"
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "License"}).text = ""
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "ModificationDate"}).text = datetime.now().strftime("%Y-%m-%d")
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "Origin"}).text = ""
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "ProfileCover"}).text = ""
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "ProfileDescription"}).text = ""
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "ProfileTitle"}).text = ""
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "Thumbnail_Middle"}).text = "/Metadata/plate_1.png"
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "Thumbnail_Small"}).text = "/Metadata/plate_1_small.png"
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "Title"}).text = "bin multi plate"

    resources = ET.SubElement(model, f"{{{CORE_NS}}}resources")
    build = ET.SubElement(model, f"{{{CORE_NS}}}build", {"p:UUID": "2c7c17d8-22b5-4d84-8835-1976022ea369"})

    for obj_idx, (obj_id, part_id) in enumerate(zip(object_ids, part_ids), start=1):
        obj_uuid = f"{obj_idx:08d}"
        obj = ET.SubElement(
            resources,
            f"{{{CORE_NS}}}object",
            {
                "id": str(obj_id),
                "p:UUID": f"{obj_uuid}-61cb-4c03-9d28-80fed5dfa1dc",
                "type": "model",
            },
        )
        components = ET.SubElement(obj, f"{{{CORE_NS}}}components")
        ET.SubElement(
            components,
            f"{{{CORE_NS}}}component",
            {
                "p:path": f"/3D/Objects/object_{obj_idx}.model",
                "objectid": str(part_id),
                "p:UUID": f"{obj_idx:04d}0000-b206-40ff-9872-83e8017abed1",
                "transform": "1 0 0 0 1 0 0 0 1 0 0 0",
            },
        )

        x_off = _float_text(x_offsets[obj_idx - 1])
        y_off = _float_text(y_offsets[obj_idx - 1])
        ET.SubElement(
            build,
            f"{{{CORE_NS}}}item",
            {
                "objectid": str(obj_id),
                "p:UUID": f"{obj_id:08d}-b1ec-4553-aec9-835e5b724bb4",
                "transform": f"1 0 0 0 1 0 0 0 1 {x_off} {y_off} 17.5",
                "printable": "1",
            },
        )

    return ET.tostring(model, encoding="utf-8", xml_declaration=True)



def _build_model_settings_config(
    job: Job,
    rendered_objects: list[RenderedObject],
    object_ids: list[int],
    part_ids: list[int],
    x_offsets: list[float],
    y_offsets: list[float],
) -> bytes:
    lines: list[str] = []
    lines.append('<?xml version="1.0" encoding="UTF-8"?>')
    lines.append("<config>")

    for idx, (plate, rendered, obj_id, part_id) in enumerate(zip(_job_plates(job), rendered_objects, object_ids, part_ids), start=1):
        model_name = plate.model_name + ".stl"
        lines.extend(
            [
                f'  <object id="{obj_id}">',
                f'    <metadata key="name" value="{model_name}"/>',
                '    <metadata key="extruder" value="1"/>',
                f'    <metadata face_count="{rendered.face_count}"/>',
                f'    <part id="{part_id}" subtype="normal_part">',
                f'      <metadata key="name" value="{model_name}"/>',
                '      <metadata key="matrix" value="1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1"/>',
                f'      <metadata key="source_file" value="{model_name}"/>',
                '      <metadata key="source_object_id" value="0"/>',
                '      <metadata key="source_volume_id" value="0"/>',
                f'      <metadata key="source_offset_x" value="{_float_text(x_offsets[idx - 1])}"/>',
                '      <metadata key="source_offset_y" value="0"/>',
                '      <metadata key="source_offset_z" value="0"/>',
                f'      <mesh_stat face_count="{rendered.face_count}" edges_fixed="0" degenerate_facets="0" facets_removed="0" facets_reversed="0" backwards_edges="0"/>',
                "    </part>",
                "  </object>",
            ]
        )

    for idx, (plate, obj_id) in enumerate(zip(_job_plates(job), object_ids), start=1):
        identify_id = 80 + idx + idx
        plate_name = plate.name
        lines.extend(
            [
                "  <plate>",
                f'    <metadata key="plater_id" value="{idx}"/>',
                f'    <metadata key="plater_name" value="{plate_name}"/>',
                '    <metadata key="locked" value="false"/>',
                '    <metadata key="filament_map_mode" value="Auto For Flush"/>',
                f'    <metadata key="thumbnail_file" value="Metadata/plate_{idx}.png"/>',
                f'    <metadata key="thumbnail_no_light_file" value="Metadata/plate_no_light_{idx}.png"/>',
                f'    <metadata key="top_file" value="Metadata/top_{idx}.png"/>',
                f'    <metadata key="pick_file" value="Metadata/pick_{idx}.png"/>',
                "    <model_instance>",
                f'      <metadata key="object_id" value="{obj_id}"/>',
                '      <metadata key="instance_id" value="0"/>',
                f'      <metadata key="identify_id" value="{identify_id}"/>',
                "    </model_instance>",
                "  </plate>",
            ]
        )

    lines.append("  <assemble>")
    for obj_id, x_off, y_off in zip(object_ids, x_offsets, y_offsets):
        lines.append(
            f'   <assemble_item object_id="{obj_id}" instance_id="0" transform="1 0 0 0 1 0 0 0 1 {_float_text(x_off)} {_float_text(y_off)} 0" offset="0 0 0" />'
        )
    lines.append("  </assemble>")
    lines.append("</config>")
    lines.append("")
    return "\n".join(lines).encode("utf-8")


def _content_types_xml() -> bytes:
    return (
        "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n"
        "<Types xmlns=\"http://schemas.openxmlformats.org/package/2006/content-types\">\n"
        " <Default Extension=\"rels\" ContentType=\"application/vnd.openxmlformats-package.relationships+xml\"/>\n"
        " <Default Extension=\"model\" ContentType=\"application/vnd.ms-package.3dmanufacturing-3dmodel+xml\"/>\n"
        " <Default Extension=\"png\" ContentType=\"image/png\"/>\n"
        " <Default Extension=\"gcode\" ContentType=\"text/x.gcode\"/>\n"
        "</Types>\n"
    ).encode("utf-8")


def _rels_xml() -> bytes:
    return (
        '<?xml version="1.0" encoding="UTF-8"?>\n'
        '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">\n'
        ' <Relationship Target="/3D/3dmodel.model" Id="rel-1" '
        'Type="http://schemas.microsoft.com/3dmanufacturing/2013/01/3dmodel"/>\n'
        ' <Relationship Target="/Metadata/plate_1.png" Id="rel-2" '
        'Type="http://schemas.openxmlformats.org/package/2006/relationships/metadata/thumbnail"/>\n'
        ' <Relationship Target="/Metadata/plate_1.png" Id="rel-4" '
        'Type="http://schemas.bambulab.com/package/2021/cover-thumbnail-middle"/>\n'
        ' <Relationship Target="/Metadata/plate_1_small.png" Id="rel-5" '
        'Type="http://schemas.bambulab.com/package/2021/cover-thumbnail-small"/>\n'
        "</Relationships>\n"
    ).encode("utf-8")


def _slice_info_config() -> bytes:
    return (
        '<?xml version="1.0" encoding="UTF-8"?>\n'
        "<config>\n"
        "  <header>\n"
        '    <header_item key="X-BBL-Client-Type" value="slicer"/>\n'
        '    <header_item key="X-BBL-Client-Version" value="02.06.00.51"/>\n'
        "  </header>\n"
        "</config>\n"
    ).encode("utf-8")


def _project_settings_config(template_path: Path | None) -> bytes:
    if template_path is not None and template_path.exists():
        try:
            with zipfile.ZipFile(template_path, "r") as zf:
                return zf.read("Metadata/project_settings.config")
        except Exception:
            raise ValueError(f"Failed to read Metadata/project_settings.config from template: {template_path}")

    # Fallback when no local template is available.
    payload = {
        "print_settings_id": "",
        "filament_settings_id": [""],
        "printer_settings_id": "",
        "from": "User",
    }
    return json.dumps(payload, separators=(",", ":")).encode("utf-8")


# The snaps start in the air, so these mounting methods print with support. openGrid uses the slicer's default
# type; MultiBoard snaps use normal support like the test print that fitted (2026-12-31). Support everywhere, not from
# the build plate only: with two rows the lower snap would keep the support away from the upper one.
SUPPORT_SETTINGS = {
    "opengrid_snap": {"support_type": "tree(auto)", "support_on_build_plate_only": "0"},
    "snaps_multiboard": {"support_type": "normal(auto)", "support_on_build_plate_only": "0"},
}


def _with_support(config: bytes, mounting_method: str) -> bytes:
    """Turn on support in the project settings, for the mounting methods that need it."""
    if mounting_method not in SUPPORT_SETTINGS:
        return config
    settings = json.loads(config.decode("utf-8"))
    chosen = {"enable_support": "1", "support_style": "default", **SUPPORT_SETTINGS[mounting_method]}
    different = {key for key, value in chosen.items() if settings.get(key) != value}
    settings.update(chosen)
    changed = settings.get("different_settings_to_system")
    if changed:  # the slicer lists every setting that differs from its preset here
        changed[0] = ";".join(sorted({*filter(None, changed[0].split(";")), "enable_support", *different}))
    return json.dumps(settings, indent=4, ensure_ascii=False).encode("utf-8")


def _plate_layout_from_template(template_path: Path | None) -> tuple[float, float, float, float]:
    # Fallback values matching the previous behaviour (A1 mini-like bed).
    fallback = (90.0, 90.0, 216.0, 216.0)
    if template_path is None or not template_path.exists():
        return fallback

    try:
        with zipfile.ZipFile(template_path, "r") as zf:
            raw_config = zf.read("Metadata/project_settings.config")
        settings = json.loads(raw_config.decode("utf-8"))

        printable_area = settings.get("printable_area")
        if not isinstance(printable_area, list) or len(printable_area) < 4:
            return fallback

        x_vals: list[float] = []
        y_vals: list[float] = []
        for point in printable_area:
            if not isinstance(point, str) or "x" not in point:
                return fallback
            x_text, y_text = point.split("x", 1)
            x_vals.append(float(x_text))
            y_vals.append(float(y_text))

        width = max(x_vals) - min(x_vals)
        depth = max(y_vals) - min(y_vals)
        if width <= 0 or depth <= 0:
            return fallback

        # Bambu's multi-plate gallery uses ~120% bed-size spacing between plate centres.
        return (width / 2.0, depth / 2.0, width * 1.2, depth * 1.2)
    except Exception:
        return fallback


def _cut_information_xml(object_count: int) -> bytes:
    lines = ['<?xml version="1.0" encoding="utf-8"?>', "<objects>"]
    for obj_id in range(1, object_count + 1):
        lines.extend(
            [
                f' <object id="{obj_id}">',
                '  <cut_id id="0" check_sum="1" connectors_cnt="0"/>',
                " </object>",
            ]
        )
    lines.append("</objects>")
    return "\n".join(lines).encode("utf-8")


def _filament_sequence_json(plate_count: int) -> bytes:
    payload = {}
    for idx in range(1, plate_count + 1):
        payload[f"plate_{idx}"] = {
            "nozzle_sequence": [],
            "optimal_assignment": [],
            "sequence": [],
        }
    return json.dumps(payload, separators=(",", ":")).encode("utf-8")


def _object_rels_xml(object_count: int) -> bytes:
    lines = [
        '<?xml version="1.0" encoding="UTF-8"?>',
        '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">',
    ]
    for idx in range(1, object_count + 1):
        lines.append(
            f' <Relationship Target="/3D/Objects/object_{idx}.model" Id="rel-{idx}" '
            f'Type="http://schemas.microsoft.com/3dmanufacturing/2013/01/3dmodel"/>'
        )
    lines.append("</Relationships>")
    lines.append("")
    return "\n".join(lines).encode("utf-8")


def _object_model_xml(rendered: RenderedObject, part_id: int, object_index: int) -> bytes:
    ns_bambu = "{http://schemas.bambulab.com/package/2021}"
    ns_p = "{http://schemas.microsoft.com/3dmanufacturing/production/2015/06}"

    model = ET.Element(
        f"{{{CORE_NS}}}model",
        {
            "unit": "millimeter",
            "{http://www.w3.org/XML/1998/namespace}lang": "en-US",
            "xmlns:BambuStudio": "http://schemas.bambulab.com/package/2021",
            "xmlns:p": "http://schemas.microsoft.com/3dmanufacturing/production/2015/06",
            "requiredextensions": "p",
        },
    )

    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "BambuStudio:3mfVersion"}).text = "1"

    resources = ET.SubElement(model, f"{{{CORE_NS}}}resources")

    obj = ET.SubElement(
        resources,
        f"{{{CORE_NS}}}object",
        {
            "id": str(part_id),
            "p:UUID": f"{object_index:04d}0000-81cb-4c03-9d28-80fed5dfa1dc",
            "type": "model",
        },
    )

    mesh_elem = ET.SubElement(obj, f"{{{CORE_NS}}}mesh")
    source_mesh = rendered.element.find(f"{{{CORE_NS}}}mesh")
    if source_mesh is not None:
        for child in source_mesh:
            mesh_elem.append(copy.deepcopy(child))

    return ET.tostring(model, encoding="utf-8", xml_declaration=True)


def _write_combined_3mf(
    job: Job,
    rendered_objects: list[RenderedObject],
    project_template: Path | None,
    rendered_previews: list[RenderedPreview] | None = None,
) -> None:
    job.output.parent.mkdir(parents=True, exist_ok=True)

    num_objects = len(_job_plates(job))
    object_ids = [2 * (i + 1) for i in range(num_objects)]
    part_ids = [2 * i + 1 for i in range(num_objects)]

    # Grid layout: square-ish layout based on number of plates.
    cols_per_row = plate_columns(num_objects)
    centre_x, centre_y, spacing_x, spacing_y = _plate_layout_from_template(project_template)
    
    # Object offsets: rows go from high to low (top to bottom)
    obj_x_offsets: list[float] = []
    obj_y_offsets: list[float] = []
    
    # Plate offsets: rows go from low to high (bottom to top)
    plate_x_offsets: list[float] = []
    plate_y_offsets: list[float] = []
    
    total_rows = (num_objects - 1) // cols_per_row + 1
    object_y_shift = -(total_rows - 1) * spacing_y

    for idx in range(num_objects):
        col = idx % cols_per_row
        obj_row = (num_objects - 1) // cols_per_row - (idx // cols_per_row)
        plate_row = idx // cols_per_row
        
        obj_x_offsets.append(centre_x + col * spacing_x)
        # Keep object row order but translate the whole object grid downward
        # so row 1 starts at the same Y position as plate row 1.
        obj_y_offsets.append(centre_y + obj_row * spacing_y + object_y_shift)
        
        plate_x_offsets.append(centre_x + col * spacing_x)
        plate_y_offsets.append(centre_y + plate_row * spacing_y)

    opengrid = any("opengrid_snap" in d for p in _job_plates(job) for d in p.defines) or job.mounting_method == "opengrid_snap"
    with zipfile.ZipFile(job.output, "w", compression=zipfile.ZIP_DEFLATED) as zf:
        zf.writestr("[Content_Types].xml", _content_types_xml())
        zf.writestr("_rels/.rels", _rels_xml())
        zf.writestr("3D/_rels/3dmodel.model.rels", _object_rels_xml(num_objects))
        zf.writestr("3D/3dmodel.model", _build_root_model_xml(object_ids, part_ids, obj_x_offsets, obj_y_offsets))
        zf.writestr("Metadata/model_settings.config", _build_model_settings_config(job, rendered_objects, object_ids, part_ids, plate_x_offsets, plate_y_offsets))
        project_settings = _project_settings_config(project_template)
        project_settings = _with_support(project_settings, job.mounting_method)
        zf.writestr("Metadata/project_settings.config", project_settings)
        zf.writestr("Metadata/cut_information.xml", _cut_information_xml(num_objects))
        zf.writestr("Metadata/slice_info.config", _slice_info_config())
        zf.writestr("Metadata/filament_sequence.json", _filament_sequence_json(num_objects))

        for idx, (rendered, part_id) in enumerate(zip(rendered_objects, part_ids), start=1):
            zf.writestr(f"3D/Objects/object_{idx}.model", _object_model_xml(rendered, part_id, idx))

        for idx in range(1, num_objects + 1):
            if rendered_previews is not None:
                preview = rendered_previews[idx - 1]
                zf.writestr(f"Metadata/plate_{idx}.png", preview.plate)
                zf.writestr(f"Metadata/plate_{idx}_small.png", preview.plate_small)
                zf.writestr(f"Metadata/plate_no_light_{idx}.png", preview.plate_no_light)
                zf.writestr(f"Metadata/top_{idx}.png", preview.top)
                zf.writestr(f"Metadata/pick_{idx}.png", preview.pick)
            else:
                zf.writestr(f"Metadata/plate_{idx}.png", ONE_BY_ONE_PNG)
                zf.writestr(f"Metadata/plate_{idx}_small.png", ONE_BY_ONE_PNG)
                zf.writestr(f"Metadata/plate_no_light_{idx}.png", ONE_BY_ONE_PNG)
                zf.writestr(f"Metadata/top_{idx}.png", ONE_BY_ONE_PNG)
                zf.writestr(f"Metadata/pick_{idx}.png", ONE_BY_ONE_PNG)

    if opengrid:
        add_support_blockers(job.output)




def _bed_size(template_path: Path | None) -> tuple[float, float, float]:
    """Printable x, y and z size of the printer in the project template (A1 mini fallback)."""
    fallback = (180.0, 180.0, 180.0)
    if template_path is None or not template_path.exists():
        return fallback
    try:
        with zipfile.ZipFile(template_path, "r") as zf:
            settings = json.loads(zf.read("Metadata/project_settings.config").decode("utf-8"))
        points = [tuple(float(v) for v in p.split("x", 1)) for p in settings["printable_area"]]
        xs, ys = zip(*points)
        return (max(xs) - min(xs), max(ys) - min(ys), float(settings.get("printable_height", fallback[2])))
    except Exception:
        return fallback


def _check_plate_fit(job: Job, rendered: RenderedObject, plate: Plate, bed: tuple[float, float, float]) -> list[str]:
    """Return warnings when a plate does not fit the bed or has an unexpected outer width."""
    size_x = rendered.bbox[3] - rendered.bbox[0]
    size_y = rendered.bbox[4] - rendered.bbox[1]
    size_z = rendered.bbox[5] - rendered.bbox[2]
    name = f"{job.output.name}: {plate.name}"
    warnings: list[str] = []
    if size_x > bed[0] - BED_MARGIN or size_y > bed[1] - BED_MARGIN or size_z > bed[2]:
        warnings.append(f"{name} does not fit the {bed[0]:g} mm bed: {size_x:.1f} x {size_y:.1f} x {size_z:.1f} mm")
    expected_outer = plate.outer_width
    if abs(size_y - expected_outer) > 0.5:
        warnings.append(f"{name}: outer width is {size_y:.2f} mm, expected {expected_outer:g} mm")
    return warnings


def _run_job(scad_path: Path, job: Job, project_template: Path | None, render_thumbnails: bool = False) -> list[str]:
    plates = _job_plates(job)
    if not plates:
        raise ValueError("Each job must include at least one inner width")
    if len(plates) > 36:
        raise ValueError("Each job supports a maximum of 36 plates")

    bed = _bed_size(project_template)
    warnings: list[str] = []
    # Use one shared camera so thumbnail scale varies with each plate geometry.
    camera_distance = max(220.0, max(plate.outer_width for plate in plates) * 2.4)

    with tempfile.TemporaryDirectory(prefix="bin_3mf_") as tmp:
        tmp_dir = Path(tmp)
        rendered_objects: list[RenderedObject] = []
        rendered_previews: list[RenderedPreview] | None = [] if render_thumbnails else None

        for idx, plate in enumerate(plates, start=1):
            rendered_3mf = tmp_dir / f"plate_{idx}.3mf"
            _render_variant_3mf(scad_path, rendered_3mf, plate)
            rendered = _extract_single_object(rendered_3mf)
            rendered_objects.append(rendered)
            warnings += _check_plate_fit(job, rendered, plate, bed)
            if render_thumbnails:
                preview_large = tmp_dir / f"plate_{idx}.png"
                preview_small = tmp_dir / f"plate_{idx}_small.png"
                _render_variant_png(scad_path, preview_large, plate, 1024, 1024, camera_distance)
                _render_variant_png(scad_path, preview_small, plate, 512, 512, camera_distance)
                large_png = preview_large.read_bytes()
                small_png = preview_small.read_bytes()
                rendered_previews.append(
                    RenderedPreview(plate=large_png, plate_small=small_png, plate_no_light=large_png, top=small_png, pick=small_png)
                )

    _write_combined_3mf(job, rendered_objects, project_template, rendered_previews)
    return warnings


def _resolve_project_template(selected_alias: str, template_file: str | None) -> Path | None:
    if template_file:
        template_path = Path(template_file)
        if not template_path.exists():
            raise FileNotFoundError(f"Project template file not found: {template_path}")
        return template_path

    if selected_alias == "none":
        return None

    template_name = PROJECT_TEMPLATE_ALIASES[selected_alias]
    template_path = PROJECT_ROOT / "templates" / template_name
    if not template_path.exists():
        raise FileNotFoundError(f"Project template not found for alias '{selected_alias}': {template_path}")
    return template_path




def _generate_batch_jobs(
    export_dir: Path, single_method: str | None = None, single_generation: str | None = None
) -> list[Job]:
    """All listings (or one) x depth x height x printer: 16 jobs per listing."""
    jobs: list[Job] = []
    for key, cfg in LISTINGS.items():
        if single_method and cfg["method"] != _norm_mounting_method(single_method):
            continue
        generation = cfg["generation"]
        if single_generation and (generation or "simplicity") != single_generation:
            continue
        small_ns, medium_ns = width_counts(cfg["pitch"])
        for height in HEIGHTS:
            for depth in DEPTHS:
                for printer, ns, alias in (("small", small_ns, "a1_mini"), ("medium", medium_ns, "a1")):
                    jobs.append(
                        Job(
                            output=export_dir / f"bin-{cfg['tag']}-d{depth}-h{height}_{printer}.3mf",
                            key=key,
                            mounting_method=cfg["method"],
                            multiboard_generation=generation or "simplicity",
                            inner_depth=float(depth),
                            inner_height=float(height),
                            inner_widths=[inner_width_for(n, cfg["pitch"], key) for n in ns],
                            pitch=cfg["pitch"],
                            project_template_alias=alias,
                        )
                    )
    return jobs


def _generate_starter_jobs(key: str) -> list[Job]:
    """The short profile set of a listing: Medium, Small, Large, and all widths in two sizes."""
    cfg = LISTINGS[key]
    pitch = cfg["pitch"]
    folder = PROJECT_ROOT / "export" / "listings" / key / "starter"
    common = {
        "key": key, "mounting_method": cfg["method"], "multiboard_generation": cfg["generation"] or "simplicity",
        "pitch": pitch, "project_template_alias": "a1_mini", "printer": "small",
    }
    jobs = []
    for idx, name in enumerate(STARTER_SIZES, start=1):
        width, depth, height = starter_size(name, pitch)
        jobs.append(Job(
            output=folder / f"{idx}-bin-{cfg['tag']}-{name.lower()}.3mf", inner_depth=float(depth),
            inner_height=float(height), inner_widths=[float(width)], size_name=name, **common,
        ))
    widths = [inner_width_for(n, pitch, key) for n in width_counts(pitch)[0]]
    for idx, (depth, height) in enumerate(((80, 70), (40, 40)), start=len(jobs) + 1):
        jobs.append(Job(
            output=folder / f"{idx}-bin-{cfg['tag']}-all-widths-d{depth}-h{height}.3mf", inner_depth=float(depth),
            inner_height=float(height), inner_widths=widths, **common,
        ))
    return jobs


def _write_starter_json(key: str, jobs: list[Job]) -> None:
    """Write starter/profiles.json: file, name and description of every profile, in upload order."""
    profiles = []
    for job in jobs:
        title, description = _title_and_description(job)
        if len(title) > 50:
            raise ValueError(f"Profile name longer than 50 characters: {title}")
        body = "".join(f"<p>{html.escape(line)}.</p>" for line in description.split("\n"))
        profiles.append({
            "file": job.output.name, "name": title, "plates": len(job.inner_widths),
            "description": body + "<p>0.2mm layer, 3 walls, 15% infill</p>",
        })
    path = jobs[0].output.parent / "profiles.json"
    path.write_text(json.dumps(profiles, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")


def _write_profiles_json(jobs: list[Job]) -> None:
    """Write export/listings/<key>/profiles.json: the profile names and the cfg for makerworld_profiles.js."""
    for key in dict.fromkeys(job.key for job in jobs):
        cfg = LISTINGS[key]
        profiles = []
        for job in (j for j in jobs if j.key == key):
            title, _ = _title_and_description(job)
            profiles.append({"file": job.output.name, "name": title, "plates": len(job.inner_widths), "printer": _job_printer(job)})
        data = {
            "cfg": {"board": cfg["board"], "connector": cfg["connector"], "tag": cfg["tag"], "pitch": cfg["pitch"]},
            "profiles": profiles,
        }
        path = PROJECT_ROOT / "export" / "listings" / key / "profiles.json"
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(json.dumps(data, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")


def _build_arg_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--scad", default=str(PROJECT_ROOT / "bin.scad"), help="Path to bin.scad")
    parser.add_argument("--batch", action="store_true", help="Generate 16 3MF files per listing (all listings, or one with --single-method)")
    parser.add_argument("--starter", choices=STARTER_LISTINGS, help="Generate the short set of 5 3MF files for this listing in export/listings/<key>/starter/")
    parser.add_argument("--dryrun", action="store_true", help="Show what would be generated without rendering (requires --batch)")
    parser.add_argument("--single-method", help="Batch mode: only the listing(s) with this mounting_system (for example opengrid_snap)")
    parser.add_argument(
        "--single-generation",
        choices=list(MULTIBOARD_GENERATIONS),
        help="Batch mode: only the listing with this MultiBoard plate generation (for snaps and pegs)",
    )
    parser.add_argument(
        "--profile-renders",
        metavar="SCAD",
        help="Make each profile image (<3mf>__mw.jpeg) from renders of this listing SCAD: front and back view, with depth, height, widths and connector below",
    )
    parser.add_argument(
        "--project-template",
        choices=sorted(PROJECT_TEMPLATE_ALIASES.keys()),
        default="a1_mini",
        help="Project settings template for a custom job: default, a1, a1_mini, or none",
    )
    parser.add_argument("--project-template-file", help="Path to a 3MF file to use as project settings template (overrides --project-template)")
    parser.add_argument("--render-thumbnails", action="store_true", default=True, help="Render and embed custom preview thumbnails (default: enabled)")
    parser.add_argument("--no-render-thumbnails", dest="render_thumbnails", action="store_false", help="Write placeholder thumbnails (MakerWorld may reject these)")

    # Single-job mode
    parser.add_argument("--output", help="Output 3MF path (single-job mode)")
    parser.add_argument("--mounting-method", help="Mounting method value (single-job mode)")
    parser.add_argument("--multiboard-generation", choices=list(MULTIBOARD_GENERATIONS), default="simplicity", help="Plate generation (single-job mode)")
    parser.add_argument("--inner-depth", type=float, help="Inner depth in mm (single-job mode)")
    parser.add_argument("--inner-height", type=float, help="Inner height in mm (single-job mode)")
    parser.add_argument("--inner-width", action="append", default=[], help="Inner width in mm. Repeat for one bin per plate (single-job mode)")
    return parser


def main() -> int:
    parser = _build_arg_parser()
    args = parser.parse_args()

    scad_path = Path(args.scad)
    if not scad_path.exists():
        raise FileNotFoundError(f"SCAD file not found: {scad_path}")

    project_template = _resolve_project_template(args.project_template, args.project_template_file)
    profile_render_scad = Path(args.profile_renders) if args.profile_renders else None
    all_warnings: list[str] = []

    if args.starter:
        jobs = _generate_starter_jobs(args.starter)
        jobs[0].output.parent.mkdir(parents=True, exist_ok=True)
        for job in jobs:
            template = _resolve_project_template(job.project_template_alias, None)
            all_warnings += _run_job(scad_path, job, template, render_thumbnails=True)
            _write_job_html(job, profile_render_scad or scad_path)
            print(f"Generated {job.output.name} with {len(job.inner_widths)} plate(s)")
        _write_starter_json(args.starter, jobs)
    elif args.batch:
        export_dir = PROJECT_ROOT / "export" / "3mf"
        jobs = _generate_batch_jobs(export_dir, args.single_method, args.single_generation)
        if not jobs:
            parser.error("no listing matches --single-method / --single-generation")
        if not args.render_thumbnails:
            print("Warning: --no-render-thumbnails writes placeholder thumbnails. MakerWorld may reject these files.", file=sys.stderr)

        if args.dryrun:
            print(f"Dry-run: Would generate {len(jobs)} 3MF files:")
            for job in jobs:
                print(f"  {job.output.name} ({len(job.inner_widths)} plates, inner widths {_float_text(job.inner_widths[0])} to {_float_text(job.inner_widths[-1])} mm)")
            return 0

        export_dir.mkdir(parents=True, exist_ok=True)
        print(f"Generating {len(jobs)} 3MF files...")
        for idx, job in enumerate(jobs, start=1):
            template = _resolve_project_template(job.project_template_alias, None) if job.project_template_alias else project_template
            all_warnings += _run_job(scad_path, job, template, render_thumbnails=args.render_thumbnails)
            html_path = _write_job_html(job, profile_render_scad)
            print(f"[{idx}/{len(jobs)}] Generated {job.output.name} with {len(job.inner_widths)} plate(s), wrote {html_path.name}")
        _write_profiles_json(jobs)
    else:
        missing = [name for name, value in (
            ("--output", args.output), ("--mounting-method", args.mounting_method),
            ("--inner-depth", args.inner_depth), ("--inner-height", args.inner_height), ("--inner-width", args.inner_width),
        ) if not value and value != 0]
        if missing:
            parser.error("Single-job mode requires " + " ".join(missing))
        method = _norm_mounting_method(args.mounting_method)
        generation = args.multiboard_generation
        key = next(
            (k for k, c in LISTINGS.items() if c["method"] == method and (c["generation"] or generation) == generation),
            None,
        )
        if key is None:
            parser.error(f"no listing for {method} / {generation}")
        job = Job(
            output=Path(args.output), key=key, mounting_method=method, multiboard_generation=generation,
            inner_depth=args.inner_depth, inner_height=args.inner_height,
            inner_widths=[float(v) for v in args.inner_width], pitch=LISTINGS[key]["pitch"],
        )
        all_warnings += _run_job(scad_path, job, project_template, render_thumbnails=args.render_thumbnails)
        html_path = _write_job_html(job, profile_render_scad)
        print(f"Generated {job.output} with {len(job.inner_widths)} plate(s)")
        print(f"Wrote {html_path}")

    for warning in all_warnings:
        print(f"WARNING: {warning}", file=sys.stderr)
    return 1 if all_warnings else 0


if __name__ == "__main__":
    raise SystemExit(main())
