#!/usr/bin/env python3
"""Make the listing infographics (notch, bottom types, magnets, corners, wall types).

Renders the variants of bin.scad with the openscad CLI (Cornfield color scheme), crops each
render to its content, and composes images/bin-<topic>.jpg (1890x1417): a big title on top
and a grid of labelled renders. Raw renders are kept in tmp/infographics/.

    .venv/bin/python tools/make_infographics.py              # all topics
    .venv/bin/python tools/make_infographics.py --only notch
"""

from __future__ import annotations

import argparse
import re
import subprocess
import sys
from pathlib import Path

from PIL import Image, ImageChops, ImageDraw, ImageFont

PROJECT_ROOT = Path(__file__).resolve().parents[1]
BIN_SCAD = PROJECT_ROOT / "bin.scad"
RAW_DIR = PROJECT_ROOT / "tmp" / "infographics"
OUT_DIR = PROJECT_ROOT / "images"

CANVAS = (1890, 1417)
RENDER_SIZE = "1400,1050"
MARGIN = 60
TITLE_SIZE = 150
LABEL_SIZE = 72
TITLE_BOX = 230  # vertical space reserved for the title
LABEL_BOX = 110  # vertical space reserved for a label under each tile

FONT_CANDIDATES = [  # (path, index of the regular weight); first one that loads wins
    ("/System/Library/Fonts/Avenir Next.ttc", 7),
    ("/System/Library/Fonts/HelveticaNeue.ttc", 0),
    ("/System/Library/Fonts/Helvetica.ttc", 0),
    ("/Library/Fonts/Arial.ttf", 0),
    ("/System/Library/Fonts/Supplemental/Arial.ttf", 0),
    ("DejaVuSans.ttf", 0),
]

# A neutral bin of 94 x 80 x 40 mm; each tile only changes what the infographic is about.
BASE = {"inner_width": "94", "inner_depth": "80", "inner_height": "40"}
# Camera (rotation x, rotation z): looking into the bin from the front-top, 90 = back, -90 = front.
VIEW_INTO = (55, -90)
VIEW_NOTCH = (40, -70)  # steep, so the floor slot of an extended notch shows
VIEW_FRONT_LEFT = (58, -62)
VIEW_BELOW = (135, -90)

# topic: (title, columns, tiles); tile = (label, camera, overrides, extra) with extra an optional dict
# (only "cut_z": cut away everything above this height before rendering).
TOPICS: dict[str, tuple] = {
    "notch": ("Notch", 2, [
        ("No notch", VIEW_NOTCH, {}, {}),
        ("Notch", VIEW_NOTCH, {"notch_enabled": "true", "extend_notch": "false"}, {}),
        ("Notch + extension", VIEW_NOTCH, {"notch_enabled": "true", "extend_notch": "true", "extended_notch_depth": "50"}, {}),
        ("Wide notch, long extension", VIEW_NOTCH, {"notch_enabled": "true", "extend_notch": "true", "notch_width": "60", "extended_notch_depth": "70"}, {}),
    ]),
    "bottom-types": ("Bottom types", 3, [
        (label, (40, -90), {"inner_height": "12", "bottom_type": f'"{kind}"'}, {})
        for label, kind in [("Solid", "solid"), ("Holes", "perforated"), ("MultiBoard", "multiboard"),
                            ("Honeycomb", "honeycomb"), ("No bottom", "none")]
    ]),
    "magnets": ("Magnets", 3, [
        ("No magnet", VIEW_INTO, {"inner_height": "20"}, {}),
        ("One magnet", VIEW_INTO, {"inner_height": "20", "magnets": "1", "magnet_mounting": '"top"'}, {}),
        ("Many magnets", VIEW_INTO, {"inner_height": "20", "magnets": "20", "magnet_mounting": '"top"'}, {}),
        ("Big magnet", VIEW_INTO, {"inner_height": "20", "magnets": "1", "magnet_width": "30", "magnet_mounting": '"top"'}, {}),
        ("Bottom mounted", VIEW_BELOW, {"inner_height": "20", "magnets": "1", "magnet_width": "30", "magnet_mounting": '"bottom"'}, {}),
        # Cutaway through the middle of the pockets: they are hidden inside the bottom plate otherwise.
        ("Enclosed (cutaway)", (45, -90), {"inner_height": "20", "magnets": "6", "magnet_width": "10", "magnet_mounting": '"enclosed"'}, {"cut_z": 1.7}),
    ]),
    "corners": ("Corners", 2, [
        ("Square", (50, -90), {"inner_height": "20", "corner_type": '"square"'}, {}),
        ("Rounded", (50, -90), {"inner_height": "20", "corner_type": '"rounded"', "corner_radius": "4"}, {}),
        ("Rounded, larger radius", (50, -90), {"inner_height": "20", "corner_type": '"rounded"', "corner_radius": "12"}, {}),
        ("Chamfered", (50, -90), {"inner_height": "20", "corner_type": '"chamfered"', "corner_radius": "8"}, {}),
    ]),
    "walls": ("Wall types", 3, [
        (label, VIEW_FRONT_LEFT,
         # Wall magnets sit enclosed in the wall (invisible), so screws take that tile; the walls
         # are tall enough for the honeycomb pattern to fit.
         {"inner_height": "60",
          "left_wall_type": f'"{kind}"', "right_wall_type": f'"{kind}"', "front_wall_type": f'"{kind}"'}, {})
        for label, kind in [("Solid", "solid"), ("Honeycomb", "honeycomb"), ("Perforated", "perforated"),
                            ("MultiBoard", "multiboard"), ("Multiconnect slots", "multiconnect"), ("Screws", "screws")]
    ]),
}


def load_font(size: int) -> ImageFont.FreeTypeFont:
    for path, index in FONT_CANDIDATES:
        try:
            return ImageFont.truetype(path, size, index=index)
        except OSError:
            continue
    print("Note: no TrueType font found, using the built-in font", file=sys.stderr)
    return ImageFont.load_default(size)


def scad_source(cut_z: float | None) -> Path:
    """bin.scad itself, or a copy with the inside of the bin cut away above cut_z (walls stay)."""
    if cut_z is None:
        return BIN_SCAD
    text = BIN_SCAD.read_text()
    call = re.compile(r"^ *rectangular_bin\(\);\s*$", re.M)
    if not call.search(text):
        raise SystemExit("Could not find the final rectangular_bin(); call in bin.scad")
    cut = f"difference() {{ rectangular_bin(); translate([-inner_depth / 2, -inner_width / 2, {cut_z}]) cube([inner_depth, inner_width, 500]); }}\n"
    out = RAW_DIR / "bin_cutaway.scad"
    RAW_DIR.mkdir(parents=True, exist_ok=True)
    out.write_text(call.sub(lambda m: cut, text))
    return out


def run_openscad(cmd: list[str], name: str) -> None:
    result = None
    for _ in range(3):  # OpenSCAD segfaults now and then on PNG output; retry on a crash
        result = subprocess.run(cmd, capture_output=True, text=True)
        if result.returncode >= 0:
            break
    log = result.stdout + result.stderr
    if result.returncode != 0 or "WARNING" in log or "ERROR" in log:
        raise SystemExit(f"Render of {name} failed:\n{log}")


# Topics rendered straight from bin.scad. There the green back-face color shows through the wall
# holes on every tile alike, which makes the wall patterns easy to see.
DIRECT_TOPICS = {"walls"}


def render(scad: Path, png: Path, camera: tuple[float, float], overrides: dict[str, str], via_stl: bool = True) -> None:
    """Export the variant to STL first and render that: a direct render of bin.scad shows some
    inner faces in Cornfield's green back-face color, which made the tiles differ in color."""
    if not via_stl:
        cmd = ["openscad", "--backend=manifold", "-o", str(png), "--render", "--autocenter", "--viewall",
               "--colorscheme=Cornfield", f"--camera=0,0,0,{camera[0]},0,{camera[1]},0", f"--imgsize={RENDER_SIZE}"]
        for name, value in overrides.items():
            cmd += ["-D", f"{name}={value}"]
        run_openscad(cmd + [str(scad)], png.name)
        return
    stl = png.with_suffix(".stl")
    cmd = ["openscad", "--backend=manifold", "-o", str(stl)]
    for name, value in overrides.items():
        cmd += ["-D", f"{name}={value}"]
    run_openscad(cmd + [str(scad)], stl.name)
    wrapper = png.with_suffix(".scad")
    wrapper.write_text(f'import("{stl}");\n')
    run_openscad([
        "openscad", "--backend=manifold", "-o", str(png), "--render", "--autocenter", "--viewall",
        "--colorscheme=Cornfield", f"--camera=0,0,0,{camera[0]},0,{camera[1]},0", f"--imgsize={RENDER_SIZE}",
        str(wrapper),
    ], png.name)


def crop_to_content(image: Image.Image) -> Image.Image:
    image = image.convert("RGB")
    background = Image.new("RGB", image.size, image.getpixel((0, 0)))
    diff = ImageChops.difference(image, background).convert("L").point(lambda v: 255 if v > 6 else 0)
    box = diff.getbbox()
    return image.crop(box) if box else image


def compose(title: str, columns: int, tiles: list[tuple[str, Image.Image]], background: tuple[int, int, int]) -> Image.Image:
    rows = (len(tiles) + columns - 1) // columns
    canvas = Image.new("RGB", CANVAS, background)
    draw = ImageDraw.Draw(canvas)
    title_font, label_font = load_font(TITLE_SIZE), load_font(LABEL_SIZE)
    cell_width = (CANVAS[0] - 2 * MARGIN) / columns
    while label_font.size > 30 and any(draw.textlength(label, font=label_font) > cell_width - 20 for label, _ in tiles):
        label_font = load_font(label_font.size - 4)  # one size for all labels, small enough for the longest
    draw.text((CANVAS[0] / 2, MARGIN + TITLE_BOX / 2 - 20), title, font=title_font, fill="black", anchor="mm")

    grid_top = MARGIN + TITLE_BOX
    cell_w = (CANVAS[0] - 2 * MARGIN) / columns
    cell_h = (CANVAS[1] - MARGIN - grid_top) / rows
    image_h = cell_h - LABEL_BOX
    # One scale for all tiles keeps the bin the same size everywhere.
    scale = min(min((cell_w - 40) / img.width, (image_h - 20) / img.height) for _, img in tiles)
    for index, (label, img) in enumerate(tiles):
        col, row = index % columns, index // columns
        x0, y0 = MARGIN + col * cell_w, grid_top + row * cell_h
        size = (round(img.width * scale), round(img.height * scale))
        scaled = img.resize(size, Image.LANCZOS)
        canvas.paste(scaled, (round(x0 + (cell_w - size[0]) / 2), round(y0 + (image_h - size[1]) / 2)))
        draw.text((x0 + cell_w / 2, y0 + image_h + LABEL_BOX / 2 - 5), label, font=label_font, fill="black", anchor="mm")
    return canvas


def make_topic(topic: str) -> Path:
    title, columns, tiles = TOPICS[topic]
    RAW_DIR.mkdir(parents=True, exist_ok=True)
    cropped: list[tuple[str, Image.Image]] = []
    background = (255, 255, 229)
    for index, (label, camera, overrides, extra) in enumerate(tiles):
        png = RAW_DIR / f"{topic}_{index + 1}.png"
        render(scad_source(extra.get("cut_z")), png, camera, {**BASE, **overrides}, via_stl=topic not in DIRECT_TOPICS)
        with Image.open(png) as raw:
            raw = raw.convert("RGB")
            background = raw.getpixel((0, 0))
            cropped.append((label, crop_to_content(raw)))
        print(f"  rendered {label}")
    out = OUT_DIR / f"bin-{topic}.jpg"
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    compose(title, columns, cropped, background).save(out, quality=92)
    return out


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--only", choices=sorted(TOPICS), help="make only this infographic")
    args = parser.parse_args()
    for topic in [args.only] if args.only else TOPICS:
        print(topic)
        print(make_topic(topic))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
