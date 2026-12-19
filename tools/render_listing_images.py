#!/usr/bin/env python3
"""Render the listing images for one per-connector MakerWorld listing.

Writes seven 1600x1200 JPEG renders (OpenSCAD Cornfield color scheme) of the listing SCAD
to export/listings/<key>/images/, copies the real photos from images/photos/ and the
infographics images/bin-*.jpg next to them (skipped with a note when a file does not exist
yet), and writes tmp/listing_<key>/contact.jpg with all images in listing order: first photo,
the back-angle render (second image on MakerWorld, so the connector is easy to see), the
other photos, the renders and the infographics.

    .venv/bin/python tools/render_listing_images.py opengrid
"""

from __future__ import annotations

import argparse
import shutil
import subprocess
import sys
from pathlib import Path

from PIL import Image

PROJECT_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(Path(__file__).resolve().parent))
from make_listing_scad import LISTINGS, make_listing  # noqa: E402

PHOTOS = ["front-on-board.jpeg", "front.jpeg", "front-filled.jpeg"]
INFOGRAPHICS = ["bin-notch.jpg", "bin-bottom-types.jpg", "bin-magnets.jpg", "bin-corners.jpg", "bin-walls.jpg"]
MULTIBOARD_KEYS = {"snaps", "pegclicks", "snaps-original", "pegs-original", "pushfit"}
SIDE_WALL_THICKNESS = 3  # outer width = inner width + 2 x 3 mm for the default walls


def inner_width(n: int, pitch: float) -> str:
    """Inner width of a bin that is n grid cells wide on the outside."""
    return f"{n * pitch - 2 * SIDE_WALL_THICKNESS:g}"


# name: (camera rotation x, camera rotation z, SCAD overrides as a function of the grid pitch)
# Camera z-rotation 90 looks straight at the back (connectors), -90 at the front (notch side).
RENDERS = {
    # Seen from behind and a little to the side: shows the connector; the second listing image.
    "back_angle": (72, 125, lambda p: {"inner_width": inner_width(4, p), "inner_depth": "80", "inner_height": "70"}),
    "hero": (62, 135, lambda p: {"inner_width": inner_width(4, p), "inner_depth": "80", "inner_height": "70"}),
    "back": (78, 90, lambda p: {"inner_width": inner_width(4, p), "inner_depth": "80", "inner_height": "70"}),
    "tall_front": (62, -70, lambda p: {"inner_width": inner_width(2, p), "inner_depth": "80", "inner_height": "100"}),
    "notch_front": (55, -90, lambda p: {"inner_width": inner_width(4, p), "inner_depth": "80", "inner_height": "40", "notch_enabled": "true"}),
    "bottom": (30, -90, lambda p: {"inner_width": inner_width(4, p), "inner_depth": "80", "inner_height": "20"}),
    "walls": (55, -50, lambda p: {
        "inner_width": inner_width(4, p), "inner_depth": "80", "inner_height": "70",
        "left_wall_type": '"honeycomb"', "right_wall_type": '"honeycomb"', "front_wall_type": '"honeycomb"',
        "bottom_type": '"honeycomb"',
    }),
}


def render(scad: Path, out_jpg: Path, rot_x: float, rot_z: float, overrides: dict[str, str]) -> None:
    png = out_jpg.with_suffix(".png")
    cmd = [
        "openscad", "--backend=manifold", "-o", str(png), "--render", "--autocenter", "--viewall",
        "--colorscheme=Cornfield", f"--camera=0,0,0,{rot_x},0,{rot_z},0", "--imgsize=1600,1200",
    ]
    for name, value in overrides.items():
        cmd += ["-D", f"{name}={value}"]
    for attempt in range(3):  # OpenSCAD segfaults now and then on PNG output; retry on a crash
        result = subprocess.run(cmd + [str(scad)], capture_output=True, text=True)
        if result.returncode >= 0:
            break
    log = result.stdout + result.stderr
    if result.returncode != 0 or "WARNING" in log or "ERROR" in log:
        raise SystemExit(f"Render of {out_jpg.name} failed:\n{log}")
    with Image.open(png) as image:
        image.convert("RGB").save(out_jpg, quality=92)
    png.unlink()


def contact_sheet(images: list[Path], out: Path, columns: int = 4, cell: tuple[int, int] = (400, 300)) -> None:
    rows = (len(images) + columns - 1) // columns
    sheet = Image.new("RGB", (columns * cell[0], rows * cell[1]), (40, 40, 40))
    for index, path in enumerate(images):
        with Image.open(path) as image:
            image = image.convert("RGB")
            image.thumbnail(cell)
            x = (index % columns) * cell[0] + (cell[0] - image.width) // 2
            y = (index // columns) * cell[1] + (cell[1] - image.height) // 2
            sheet.paste(image, (x, y))
    out.parent.mkdir(parents=True, exist_ok=True)
    sheet.save(out, quality=85)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("listing", choices=sorted(LISTINGS))
    args = parser.parse_args()
    key = args.listing
    pitch = LISTINGS[key]["pitch"]

    scad = make_listing(key)
    out_dir = PROJECT_ROOT / "export" / "listings" / key / "images"
    out_dir.mkdir(parents=True, exist_ok=True)
    bottom = "multiboard" if key in MULTIBOARD_KEYS else "honeycomb"

    renders: list[Path] = []
    for name, (rot_x, rot_z, make_overrides) in RENDERS.items():
        overrides = make_overrides(pitch)
        if name == "bottom":
            overrides["bottom_type"] = f'"{bottom}"'
        out = out_dir / f"render-{name}.jpg"
        render(scad, out, rot_x, rot_z, overrides)
        renders.append(out)
        print(out)

    def copy(source: Path, out: Path) -> list[Path]:
        if not source.exists():
            print(f"Note: {source.relative_to(PROJECT_ROOT)} does not exist yet, skipped")
            return []
        shutil.copyfile(source, out)
        return [out]

    photos = [copy(PROJECT_ROOT / "images" / "photos" / name, out_dir / f"photo-{name}") for name in PHOTOS]
    infographics: list[Path] = []
    for name in INFOGRAPHICS:
        infographics += copy(PROJECT_ROOT / "images" / name, out_dir / name)
    images = photos[0] + renders[:1] + photos[1] + photos[2] + renders[1:] + infographics

    sheet = PROJECT_ROOT / "tmp" / f"listing_{key}" / "contact.jpg"
    contact_sheet(images, sheet)
    print(sheet)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
