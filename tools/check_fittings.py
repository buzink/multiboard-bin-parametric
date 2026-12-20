#!/usr/bin/env python3
"""Check the fitting layout of bin.scad and render every mounting system.

Run after every change to bin.scad:

    python3 tools/check_fittings.py

Part 1 asks OpenSCAD for the computed layout of each mounting system, number of fittings
setting, width, corner type and fitting spacing, and checks these rules:

- the pitch is a multiple of the base pitch (peg_spacing, or the default of the system);
- maximum uses the base pitch, normal doubles it from 3 fittings on, minimum uses the fewest
  fittings (at least 2) with no pitch wider than max_fitting_distance;
- every fitting keeps fitting_edge_clearance free to the edge of its wall, and with rounded
  corners also to the start of the rounding;
- a bin only gets no fitting when not even one fits with that clearance.

Part 2 renders every mounting system once and fails on any OpenSCAD warning or error.
Exits with status 1 when a check fails.
"""
import argparse
import math
import os
import re
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor
from itertools import product
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
SCAD = REPO / "bin.scad"
SYSTEMS = ["pegs_round", "pegs_multiboard", "push_fit_multiboard", "snaps_multiboard",
           "hooks_skadis", "opengrid_snap", "rails_lite_multibin", "multiconnect", "screws"]
MODES = ["minimum", "normal", "maximum"]
WIDTHS = [25, 60, 100, 220, 400]
CORNERS = ["square", "rounded"]
SPACINGS = [0, 30]
EPS = 1e-6
MIN_EDGE = 3.0  # agreed minimum free space between a fitting and the wall edge, in mm

ECHO_SCAD = """include <{scad}>
c = mounting_system == "snaps_multiboard" ? [multiboard_snap_base_cols, multiboard_snap_cols, multiboard_snap_spacing_x, multiboard_snap_size] :
    mounting_system == "opengrid_snap" ? [opengrid_snap_base_cols, opengrid_snap_cols, opengrid_snap_spacing_x, og_snap_width] :
    mounting_system == "hooks_skadis" ? [skadis_base_cols, skadis_cols, skadis_spacing_x, skadis_hook_width] :
    mounting_system == "push_fit_multiboard" ? [push_fit_base_cols, push_fit_cols, push_fit_spacing_x, push_fit_diameter] :
    mounting_system == "rails_lite_multibin" ? [rail_base_cols, rail_cols, rail_spacing_x, rail_back_width] :
    mounting_system == "screws" ? [screw_base_cols, screw_cols, screw_spacing_x, screw_head_hole_width] :
    [peg_base_cols, peg_cols, peg_spacing_x, peg_like_mount_w];
echo(str("LAYOUT ", peg_spacing_effective, " ", c[0], " ", c[1], " ", c[2], " ", c[3], " ",
    back_mount_width, " ", cube_width, " ", back_corner_r, " ", back_mount_extent, " ",
    back_mount_span_scale, " ", fitting_edge_clearance, " ", max_fitting_distance));
"""


def openscad(args):
    return subprocess.run(["openscad", *args], capture_output=True, text=True)


def layout(echo_file, out_dir, system, mode, width, corner, spacing):
    out = Path(out_dir) / f"{system}-{mode}-{width}-{corner}-{spacing}.echo"
    result = openscad(["-o", str(out),
                       "-D", f'mounting_system="{system}"', "-D", f'number_of_fittings="{mode}"',
                       "-D", f"inner_width={width}", "-D", f'corner_type="{corner}"',
                       "-D", "corner_radius=8", "-D", f"peg_spacing={spacing}", str(echo_file)])
    text = out.read_text() if out.exists() else result.stderr
    match = re.search(r"LAYOUT ([^\"]+)", text)
    return match.group(1).split() if match else None


def check_layout(case, values):
    system, mode, width, corner, spacing = case
    if values is None:
        return ["no layout echoed"]
    (base_pitch, base_cols, cols, pitch, fit_w, mount_w, cube_w, corner_r, extent, scale,
     clearance, max_distance) = map(float, values)
    errors = []
    if cols >= 2:
        if abs(pitch / base_pitch - round(pitch / base_pitch)) > EPS:
            errors.append(f"pitch {pitch} is not a multiple of {base_pitch}")
        if mode == "maximum" and abs(pitch - base_pitch) > EPS:
            errors.append(f"maximum pitch {pitch} != {base_pitch}")
        expected = 2 * base_pitch if base_cols >= 3 else base_pitch
        if mode == "normal" and abs(pitch - expected) > EPS:
            errors.append(f"normal pitch {pitch} != {expected}")
        if mode == "minimum":
            span = mount_w - fit_w - 2 * clearance
            fewest = max(2, math.ceil(span / max_distance) + 1)
            if pitch > max_distance and base_pitch <= max_distance:
                errors.append(f"minimum pitch {pitch} > {max_distance}")
            if cols != fewest:
                errors.append(f"minimum has {cols:g} fittings, expected {fewest}")
    if cols >= 1:
        used = (cols - 1) * pitch * scale + fit_w
        edge = max((mount_w - used) / 2, (cube_w - used) / 2)
        if edge < MIN_EDGE - EPS:
            errors.append(f"edge clearance {edge:.2f} < {MIN_EDGE}")
        if corner == "rounded" and (cube_w - 2 * corner_r - extent) / 2 < MIN_EDGE - EPS:
            errors.append(f"clearance to the rounding {(cube_w - 2 * corner_r - extent) / 2:.2f}")
    elif cube_w - fit_w - 2 * MIN_EDGE >= 0:
        errors.append("no fitting, although one fits")
    return errors


def render(out_dir, system):
    out = Path(out_dir) / f"{system}.stl"
    result = openscad(["-o", str(out), "-D", f'mounting_system="{system}"',
                       "-D", 'number_of_fittings="minimum"', str(SCAD)])
    problems = [line for line in result.stderr.splitlines()
                if re.search(r"WARNING|ERROR", line) and "NoError" not in line]
    if result.returncode != 0 and not problems:
        problems.append(f"openscad exited with {result.returncode}")
    return problems


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--no-render", action="store_true", help="skip part 2 (renders)")
    args = parser.parse_args()
    jobs = os.cpu_count() or 4
    failed = 0
    with tempfile.TemporaryDirectory() as tmp:
        echo_file = Path(tmp) / "layout.scad"
        echo_file.write_text(ECHO_SCAD.format(scad=SCAD))
        cases = list(product(SYSTEMS, MODES, WIDTHS, CORNERS, SPACINGS))
        with ThreadPoolExecutor(jobs) as pool:
            values = list(pool.map(lambda c: layout(echo_file, tmp, *c), cases))
        for case, vals in zip(cases, values):
            errors = check_layout(case, vals)
            if errors:
                failed += 1
                print("FAIL layout", *case, "-", "; ".join(errors))
        print(f"Layout: {len(cases) - failed}/{len(cases)} cases pass")
        if not args.no_render:
            with ThreadPoolExecutor(jobs) as pool:
                results = list(pool.map(lambda s: render(tmp, s), SYSTEMS))
            for system, problems in zip(SYSTEMS, results):
                if problems:
                    failed += 1
                    print("FAIL render", system, "-", "; ".join(problems[:3]))
            print(f"Render: {sum(1 for p in results if not p)}/{len(SYSTEMS)} mounting systems clean")
    sys.exit(1 if failed else 0)


if __name__ == "__main__":
    main()
