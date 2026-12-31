#!/usr/bin/env python3
"""Make the files for the Gridfinity holder listing on MakerWorld.

    .venv/bin/python tools/make_gridfinity_listing.py

Writes to export/listings/gridfinity/ (not in git): the listing SCAD, 7 print profiles (3MF) in upload
order with their images, profiles.json with the names and descriptions, and the listing description.
The model images come from Blender: see tools/skadis_renders/README.md.

Unlike the other listings this one is about a size system, not about one connector: the first three
profiles are one holder for each of the most used boards, then all sizes per board, then the trays.
"""

from __future__ import annotations

import html
import json
import shutil
import sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import generate_bin_multi_plate_3mf as gen  # noqa: E402
from make_listing_scad import make_listing  # noqa: E402
from PIL import Image, ImageDraw  # noqa: E402

FOLDER = gen.PROJECT_ROOT / "export" / "listings" / "gridfinity"
UNIT, WALLS = 42, 6
HEIGHT = 6  # Gridfinity height units of the ready-made holders
SIZES = [(1, 1), (2, 1), (3, 1), (4, 1), (2, 2), (3, 2), (4, 2)]  # width x depth; all fit the A1 mini
BOARDS = {  # key: (mounting_system, board, connector, short name)
    "multiboard": ("snaps_multiboard", "MultiBoard Simplicity", "MultiBoard snaps", "MultiBoard"),
    "opengrid": ("opengrid_snap", "openGrid", "openGrid snaps", "openGrid"),
    "skadis": ("hooks_skadis", "IKEA SKÅDIS", "SKÅDIS hooks", "SKÅDIS"),
}
PRINT_SETTINGS = "0.2 mm layer, 3 walls, 15% infill"


def settings(width: int, depth: int) -> list[str]:
    return [f"gridfinity_width_units={width}", f"gridfinity_depth_units={depth}", f"gridfinity_height_units={HEIGHT}"]


def holder(board: str, width: int, depth: int) -> gen.Plate:
    return gen.Plate(f"Holder {width} x {depth}", f"gridfinity_holder_{board}_{width}x{depth}x{HEIGHT}",
                     [f'mounting_system="{BOARDS[board][0]}"', *settings(width, depth)], width * UNIT + WALLS)


def tray(width: int, depth: int) -> gen.Plate:
    return gen.Plate(f"Tray {width} x {depth}", f"gridfinity_tray_{width}x{depth}",
                     ["lid_enabled=true", "lid_only=true", *settings(width, depth)], width * UNIT + WALLS)


def profiles() -> list[dict]:
    """File name, title, description lines, plates and the plate on the image, in upload order."""
    sizes = ", ".join(f"{w} x {d}" for w, d in SIZES)
    result = []
    for key, (_, board, connector, short) in BOARDS.items():
        result.append(dict(file=f"holder-{key}-2x1x{HEIGHT}", title=f"{short}: holder 2 x 1, {HEIGHT} units high", show=0,
                           plates=[holder(key, 2, 1)],
                           text=[f"Holder for Gridfinity bins, for {board}, with {connector}",
                                 f"Holds 2 x 1 units, bins up to {HEIGHT} units high",
                                 "For A1 mini and larger printers"]))
    for key, (_, board, connector, short) in BOARDS.items():
        result.append(dict(file=f"holders-{key}-all-sizes", title=f"{short}: all sizes, {HEIGHT} units high", show=5,
                           plates=[holder(key, w, d) for w, d in SIZES],
                           text=[f"Holders for Gridfinity bins, for {board}, with {connector}",
                                 f"One size per plate, so print only the plate you need: {sizes} units",
                                 "For A1 mini and larger printers"]))
    result.append(dict(file="trays-all-sizes", title="Trays: all sizes, for every holder", show=5,
                       plates=[tray(w, d) for w, d in SIZES],
                       text=["Tray with a Gridfinity grid on top, for a holder of the same size on any board",
                             f"One size per plate, so print only the plate you need: {sizes} units",
                             "For A1 mini and larger printers"]))
    for number, profile in enumerate(result, start=1):
        profile["file"] = f"{number}-{profile['file']}.3mf"
        assert len(profile["title"]) <= 50, profile["title"]
    return result


def profile_image(scad: Path, profile: dict, out: Path) -> None:
    """Front and back view of one plate, with the title and sizes below; same layout as the other listings."""
    plate = profile["plates"][min(profile["show"], len(profile["plates"]) - 1)]
    views = ((62, -70), (110, -70)) if plate.name.startswith("Tray") else ((38, -70), (62, 110))
    view_w, view_h = 800, 900
    canvas = Image.new("RGB", (2 * view_w, 1200), gen.PROFILE_RENDER_BACKGROUND)
    for index, (rot_x, rot_z) in enumerate(views):
        png = out.with_name(f"{out.stem}_{index}.png")
        gen._run_png_render([
            "openscad", "--backend=manifold", "-o", str(png), "--render", "--autocenter", "--viewall",
            "--colorscheme=Cornfield", f"--camera=0,0,0,{rot_x},0,{rot_z},0", f"--imgsize={view_w + 200},{view_h}",
            *[a for d in plate.defines for a in ("-D", d)], str(scad)])
        with Image.open(png) as view:
            fitted = view.convert("RGB")  # wider than its half of the image: --viewall can cut off the sides
            fitted.thumbnail((view_w - 20, 800), Image.LANCZOS)
            canvas.paste(fitted, (index * view_w + (view_w - fitted.width) // 2, 20 + (800 - fitted.height) // 2))
        png.unlink()
    draw = ImageDraw.Draw(canvas)
    draw.rectangle([(0, 860), canvas.size], fill=(34, 34, 34))
    y = 905
    for text, size, bold in ((profile["title"], 72, True), (profile["text"][0], 42, False),
                             ("One size per plate" if len(profile["plates"]) > 1 else profile["text"][1], 42, False)):
        font = gen._load_social_font(size, bold=bold)
        assert draw.textlength(text, font=font) < 1480, f"Text too long for the image: {text}"
        draw.text((70, y), text, font=font, fill=(255, 255, 255) if bold else (215, 215, 215))
        y += int(size * 1.45)
    canvas.save(out, quality=92)


def main() -> int:
    FOLDER.mkdir(parents=True, exist_ok=True)
    scad = make_listing("gridfinity")
    shutil.copyfile(scad, FOLDER / scad.name)
    shutil.copyfile(gen.PROJECT_ROOT / "doc" / "listing-gridfinity-description.html", FOLDER / "listing-gridfinity-description.html")
    template = gen._resolve_project_template("a1_mini", None)

    def build(profile: dict) -> list[str]:
        job = gen.Job(output=FOLDER / profile["file"], key="gridfinity", mounting_method="", multiboard_generation="simplicity",
                      inner_depth=0, inner_height=0, inner_widths=[], pitch=UNIT, plates=profile["plates"])
        warnings = gen._run_job(scad, job, template, render_thumbnails=True)
        profile_image(scad, profile, FOLDER / f"{profile['file']}__mw.jpeg")
        print(f"Generated {profile['file']} with {len(profile['plates'])} plate(s)", flush=True)
        return warnings

    result = profiles()
    with ThreadPoolExecutor(4) as pool:
        warnings = [w for found in pool.map(build, result) for w in found]
    (FOLDER / "profiles.json").write_text(json.dumps([{
        "file": p["file"], "image": f"{p['file']}__mw.jpeg", "name": p["title"], "plates": len(p["plates"]),
        "description": "".join(f"<p>{html.escape(t)}.</p>" for t in [*p["text"], PRINT_SETTINGS + (", automatic supports" if "opengrid" in p["file"] else ", no supports")]),
    } for p in result], indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    for warning in warnings:
        print(f"WARNING: {warning}", file=sys.stderr)
    return 1 if warnings else 0


if __name__ == "__main__":
    raise SystemExit(main())
