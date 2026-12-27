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

Part 3 renders a chamfered bin with every mounting system, and with every fitting type on the
front and side walls, and measures in the mesh that neighboring fittings are exactly one pitch apart.

Part 4 renders the bin with the lid on for every corner type, for a low bin (with a raised
back, with and without the grip tab), a tall bin and a deep bin, and checks the lid's size:

- the top plate is as wide as the bin's outside;
- the top plate covers the whole depth on tall bins, and on low bins stops lid_clearance in
  front of the raised back (plus the grip tab at the front, when lid_tab is on);
- the skirt is lid_clearance smaller per side than the cavity; on low bins it is open at the
  back and its side strips stop lid_skirt_depth before the raised back;
- the lid lies upside down on the bed, along the bin's shorter side, without touching the bin.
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
CORNERS = ["square", "rounded", "chamfered"]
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
    fitting_edge_clearance, " ", max_fitting_distance));
"""

WALL_FITTINGS = ["rails_lite_multibin", "multiconnect", "screws"]
MESH_SIZE = (220, 150)  # inner width and depth: at least two fittings on every wall
MESH_TOL = 0.01  # mm; rounding of the STL coordinates
MESH_SCAD = """f = front_wall_type == "screws" ? [front_screw_cols, front_screw_spacing_x, side_screw_cols, side_screw_spacing_x] :
    front_wall_type == "multiconnect" ? [front_peg_cols, front_peg_spacing_x, side_peg_cols, side_peg_spacing_x] :
    [front_rail_cols, front_rail_spacing_x, side_rail_cols, side_rail_spacing_x];
echo(str("MESH ", c[1], " ", c[2], " ", f[0], " ", f[1], " ", f[2], " ", f[3], " ", outer_front_x, " ",
    outer_back_x, " ", outer_width, " ", side_rail_mid_x, " ", chamfer_outer_leg));
"""

LID_CORNERS = ["square", "rounded", "chamfered"]
LID_BINS = {  # name: (inner_width, inner_depth, inner_height, grip tab)
    "low": (200, 40, 15, True),
    "low-no-tab": (200, 40, 15, False),
    "tall": (120, 60, 60, True),
    "deep": (60, 150, 15, True),
}
LID_TOL = 0.02  # mm; rounding of the STL coordinates

LID_SCAD = """include <{scad}>
echo(str("LID ", outer_front_x, " ", outer_back_x, " ", outer_width, " ", inner_cavity_front_x, " ",
    inner_cavity_back_x, " ", inner_width, " ", lid_clearance, " ", lid_thickness, " ",
    lid_skirt_depth_safe, " ", lid_tab_length, " ", lid_gap, " ", lid_in_front ? 1 : 0, " ",
    lid_has_raised_back ? 1 : 0, " ", height, " ", cube_height));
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
    (base_pitch, base_cols, cols, pitch, fit_w, mount_w, cube_w, corner_r, extent,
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
        used = (cols - 1) * pitch + fit_w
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


def check_mesh(mesh_file, out_dir, where, system):
    """Measure the fitting positions of a chamfered bin; where is "back" or "walls"."""
    out = Path(out_dir) / f"mesh-{where}-{system}.stl"
    settings = [f'mounting_system="{system}"'] if where == "back" else [
        f'{wall}_wall_type="{system}"' for wall in ("front", "left", "right")]
    settings += ['corner_type="chamfered"', 'number_of_fittings="minimum"',
                 f"inner_width={MESH_SIZE[0]}", f"inner_depth={MESH_SIZE[1]}"]
    result = openscad(["-o", str(out), "--export-format", "asciistl",
                       *[arg for setting in settings for arg in ("-D", setting)], str(mesh_file)])
    errors = [line for line in result.stderr.splitlines()
              if re.search(r"WARNING|ERROR", line) and "NoError" not in line]
    match = re.search(r"MESH ([^\"]+)", result.stderr)
    if errors or not match or not out.exists():
        return errors or ["no mesh values echoed"]
    (back_cols, back_pitch, front_cols, front_pitch, side_cols, side_pitch, front_x, back_x,
     outer_w, side_mid_x, leg) = map(float, match.group(1).split())
    points = set(stl_vertices(out))
    # For each wall: (fittings, pitch, points as (along the wall, outward from its face, up), flat half).
    half_w, half_d = outer_w / 2 - leg, (back_x - front_x) / 2 - leg
    if where == "back":
        walls = {"back": (back_cols, back_pitch, [(y, x - back_x, z) for x, y, z in points], half_w)}
    else:
        walls = {
            "front": (front_cols, front_pitch, [(y, front_x - x, z) for x, y, z in points], half_w),
            "left": (side_cols, side_pitch, [(x - side_mid_x, -y - outer_w / 2, z) for x, y, z in points], half_d),
            "right": (side_cols, side_pitch, [(x - side_mid_x, y - outer_w / 2, z) for x, y, z in points], half_d),
        }
    for name, (cols, pitch, wall_points, half) in walls.items():
        # Points on or outside the wall face, without the corners of the wall itself.
        fitting = [p for p in wall_points if p[1] > -MESH_TOL and abs(p[0]) < half - 1]
        first = [p for p in fitting if p[0] < -(cols - 2) * pitch / 2 - MESH_TOL]
        if cols < 2 or not first:
            errors.append(f"{name}: no two fittings to measure")
            continue
        # The first fitting, moved one pitch, must fall on the next one.
        missing = [p for p in first if not any(
            abs(p[0] + pitch - q[0]) < MESH_TOL and abs(p[1] - q[1]) < MESH_TOL
            and abs(p[2] - q[2]) < MESH_TOL for q in fitting)]
        if missing:
            errors.append(f"{name}: {len(missing)}/{len(first)} points not repeated at pitch {pitch:g}")
    return errors


def stl_vertices(path):
    return [tuple(map(float, line.split()[1:4]))
            for line in Path(path).read_text().splitlines() if line.lstrip().startswith("vertex")]


def bbox(points):
    return [(min(p[i] for p in points), max(p[i] for p in points)) for i in range(3)]


def check_lid(lid_file, out_dir, corner, bin_name):
    width, depth, inner_height, tab_on = LID_BINS[bin_name]
    out = Path(out_dir) / f"lid-{corner}-{bin_name}.stl"
    result = openscad(["-o", str(out), "--export-format", "asciistl",
                       "-D", "lid_enabled=true", "-D", f'corner_type="{corner}"', "-D", "corner_radius=8",
                       "-D", f"inner_width={width}", "-D", f"inner_depth={depth}",
                       "-D", f"inner_height={inner_height}", "-D", f"lid_tab={str(tab_on).lower()}",
                       str(lid_file)])
    errors = [line for line in result.stderr.splitlines()
              if re.search(r"WARNING|ERROR", line) and "NoError" not in line]
    match = re.search(r"LID ([^\"]+)", result.stderr)
    if errors or not match or not out.exists():
        return errors or ["no lid values echoed"]
    (front_x, back_x, outer_w, cav_front_x, cav_back_x, inner_w, clearance, thickness, skirt,
     tab, gap, in_front, raised, height, cube_height) = map(float, match.group(1).split())
    if tab != (4 if tab_on else 0):
        errors.append(f"tab length {tab} with lid_tab={tab_on}")
    if bool(raised) != (bin_name != "tall"):
        errors.append(f"raised back is {bool(raised)} for a {bin_name} bin")
    if bool(in_front) != (bin_name != "deep"):
        errors.append(f"lid in front is {bool(in_front)} for a {bin_name} bin")
    points = stl_vertices(out)
    # The lid is everything in front of the bin, or beside it on the +y side.
    if in_front:
        lid = [p for p in points if p[0] < front_x - gap / 2]
    else:
        lid = [p for p in points if p[1] > outer_w / 2 + gap / 2]
    if not lid:
        return ["no lid found next to the bin"]
    plate = bbox([p for p in lid if p[2] <= thickness + LID_TOL])
    skirt_box = bbox([p for p in lid if p[2] > thickness + LID_TOL])
    plate_back = (cav_back_x - clearance) if raised else back_x
    checks = [
        ("plate width", plate[1][1] - plate[1][0], outer_w),
        ("plate depth", plate[0][1] - plate[0][0], plate_back - front_x + tab),
        ("skirt width", skirt_box[1][1] - skirt_box[1][0], inner_w - 2 * clearance),
        ("skirt depth", skirt_box[0][1] - skirt_box[0][0],
         cav_back_x - cav_front_x - 2 * clearance - (skirt if raised else 0)),
        ("lid bottom", plate[2][0], 0),
        ("lid top", skirt_box[2][1], thickness + skirt),
    ]
    for name, got, want in checks:
        if abs(got - want) > LID_TOL:
            errors.append(f"{name} {got:.3f} != {want:.3f}")
    # The skirt is open at the back on low bins: its side strips stop lid_skirt_depth before the
    # plate's back edge, which sits against the raised back.
    # Turning the lid over about the x axis keeps its back edge on the +x side.
    skirt_gap = plate[0][1] - skirt_box[0][1]
    want_gap = skirt if raised else back_x - cav_back_x + clearance
    if abs(skirt_gap - want_gap) > LID_TOL:
        errors.append(f"skirt back gap {skirt_gap:.3f} != {want_gap:.3f}")
    return errors


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--no-render", action="store_true", help="skip parts 2 to 4 (renders)")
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
            mesh_file = Path(tmp) / "mesh.scad"
            mesh_file.write_text(ECHO_SCAD.format(scad=SCAD) + MESH_SCAD)
            mesh_cases = [("back", s) for s in SYSTEMS] + [("walls", s) for s in WALL_FITTINGS]
            with ThreadPoolExecutor(jobs) as pool:
                mesh_results = list(pool.map(lambda c: check_mesh(mesh_file, tmp, *c), mesh_cases))
            for case, problems in zip(mesh_cases, mesh_results):
                if problems:
                    failed += 1
                    print("FAIL mesh", *case, "-", "; ".join(problems[:3]))
            print(f"Mesh: {sum(1 for p in mesh_results if not p)}/{len(mesh_cases)} chamfered cases pass")
            lid_file = Path(tmp) / "lid.scad"
            lid_file.write_text(LID_SCAD.format(scad=SCAD))
            lid_cases = list(product(LID_CORNERS, LID_BINS))
            with ThreadPoolExecutor(jobs) as pool:
                lid_results = list(pool.map(lambda c: check_lid(lid_file, tmp, *c), lid_cases))
            for case, problems in zip(lid_cases, lid_results):
                if problems:
                    failed += 1
                    print("FAIL lid", *case, "-", "; ".join(problems[:3]))
            print(f"Lid: {sum(1 for p in lid_results if not p)}/{len(lid_cases)} cases pass")
    sys.exit(1 if failed else 0)


if __name__ == "__main__":
    main()
