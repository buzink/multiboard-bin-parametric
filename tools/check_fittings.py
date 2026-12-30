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
- the narrowest ready-made bin of every listing has a fitting;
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

Part 5 checks the Gridfinity size system with reference Gridfinity bins, drawn here from the
community specification and not with the modules of bin.scad:

- whole, half and joined bins fit in the cavity, for every corner type and both floors, while
  bins that are 0.6 mm too big collide (so the test can fail, and the fit is not too loose);
- the tray fits on the stacking lips of any mix of full-height bins, and over bins one unit lower;
- in an empty bin the tray rests on the rim: free at its seat height, colliding 0.2 mm lower;
- Gridfinity bins fit on the grid of the tray;
- every mounting system renders without warnings with the grid floor and the tray;
- the grid, the tray and the openGrid snap have no layers thinner than 0.01 mm: such slivers made the older OpenSCAD of
  the web customizer close grid pockets with stray faces (not visible with a desktop OpenSCAD).

Part 6 exports 3MF files and checks that they hold one color: with a second color a slicer
assigns some faces to a second filament.

Part 7 pushes a bin with openGrid snaps into a reference board (standard, or Lite for the thin
snaps) and measures how much the two overlap on the way in: only the snap tabs may touch. This
fails when the snaps are mounted back to front, are too wide, or have their tabs at the wrong height.

Exits with status 1 when a check fails.
"""
import argparse
import math
import os
import re
import subprocess
import sys
import tempfile
import zipfile
from concurrent.futures import ThreadPoolExecutor
from itertools import product
from pathlib import Path

from generate_bin_multi_plate_3mf import LISTINGS, inner_width_for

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

# Reference Gridfinity bins, included after bin.scad.
# x is the depth and y the width; a cell list gives [x, y, depth, width] in units.
GF_SCAD = """
module ref_rect(sx, sy, inset, z) {
    r = 3.75 - inset;
    translate([0, 0, z]) linear_extrude(height = 0.0001) hull()
        for (x = [-1, 1], y = [-1, 1])
            translate([x * (sx / 2 - inset - r), y * (sy / 2 - inset - r)]) circle(r = r, $fn = 96);
}
module ref_solid(sx, sy, profile)
    for (i = [0:len(profile) - 2]) hull() {
        ref_rect(sx, sy, profile[i][0], profile[i][1]);
        ref_rect(sx, sy, profile[i + 1][0], profile[i + 1][1]);
    }
// Feet of one unit; a half unit gets a half foot, at the side given by the grid of bin.scad.
module ref_feet(c, g)
    for (cx = ref_split(c[0], c[2], gf_units_x, true), cy = ref_split(c[1], c[3], gf_units_y, false))
        translate([(cx[0] + cx[1] / 2) * 42, (cy[0] + cy[1] / 2) * 42, 0])
            ref_solid(cx[1] * 42 - g, cy[1] * 42 - g, [[2.95, 0], [2.15, 0.8], [2.15, 2.6], [0, 4.75], [0, 5]]);
function ref_split(start, size, total, half_first) =
    let(offset = (half_first && total != floor(total)) ? 0.5 : 0,
        cuts = concat([start], [for (k = [0:20]) if (k + offset > start && k + offset < start + size) k + offset], [start + size]))
    [for (i = [0:len(cuts) - 2]) [cuts[i], cuts[i + 1] - cuts[i]]];
// Complete bins with a height of h units and a stacking lip; g is the gap to the 42 mm grid.
module ref_bins(cells, h, g = 0.5)
    translate([inner_cavity_front_x, -bin_inner_width / 2, 0])
        for (c = cells) {
            ref_feet(c, g);
            translate([(c[0] + c[2] / 2) * 42, (c[1] + c[3] / 2) * 42, 0]) difference() {
                ref_solid(c[2] * 42 - g, c[3] * 42 - g, [[0, 4.75], [0, h * 7 + 4.4]]);
                ref_solid(c[2] * 42 - g, c[3] * 42 - g, [[2.6, h * 7], [1.9, h * 7 + 0.7], [1.9, h * 7 + 2.5], [0, h * 7 + 4.4], [0, h * 7 + 5]]);
            }
        }
up = 0.01;  // lifts parts that touch, so contact does not count as a collision
rim = height;
floor_z = bottom_thickness_safe;
units = gridfinity_height_units;
module test_inside() { intersection() { rectangular_bin(); translate([0, 0, floor_z + up]) ref_bins(cells, units); } }
module test_too_big() { intersection() { rectangular_bin(); translate([0, 0, floor_z + up]) ref_bins(cells, units, -0.1); } }
module test_tray_on_bins() { intersection() {
    translate([0, 0, rim + 2 * up]) gridfinity_tray();
    union() { rectangular_bin(); translate([0, 0, floor_z + up]) ref_bins(cells, units); } } }
module test_tray_over_lower_bins() { intersection() {
    translate([0, 0, rim - gf_tray_seat_z + up]) gridfinity_tray();
    union() { rectangular_bin(); translate([0, 0, floor_z + up]) ref_bins(cells, units - 1); } } }
module test_tray_below_seat() { intersection() {
    translate([0, 0, rim - gf_tray_seat_z - 0.2]) gridfinity_tray(); rectangular_bin(); } }
module test_bins_on_tray() { intersection() {
    gridfinity_tray(); translate([0, 0, gf_tray_floor_z + up]) ref_bins(cells, 3); } }
"""
GF_LAYOUTS = {  # name: (width units, depth units, [bins that fill it, in several mixes])
    "2x1": (2, 1, ["[[0,0,1,1],[0,1,1,1]]", "[[0,0,1,2]]", "[[0,0,1,.5],[0,.5,.5,.5],[.5,.5,.5,.5],[0,1,1,1]]"]),
    "2.5x1.5": (2.5, 1.5, ["[[0,0,.5,1],[0,1,.5,1],[0,2,.5,.5],[.5,0,1,1],[.5,1,1,1],[.5,2,1,.5]]", "[[0,0,1.5,2.5]]"]),
    "0.5x0.5": (0.5, 0.5, ["[[0,0,.5,.5]]"]),
}
# test: must the intersection be empty
GF_TESTS = {"test_inside": True, "test_too_big": False, "test_tray_on_bins": True,
            "test_tray_over_lower_bins": True, "test_tray_below_seat": False, "test_bins_on_tray": True}
GF_SETTINGS = ["-D", 'size_system="gridfinity"', "-D", "lid_enabled=true", "-D", 'lid_type="gridfinity"']


def openscad(args):
    return subprocess.run(["openscad", *args], capture_output=True, text=True)


def smallest_bin(echo_file, out_dir, key):
    """Fittings on the narrowest ready-made bin of a listing."""
    cfg = LISTINGS[key]
    out = Path(out_dir) / f"smallest-{key}.echo"
    openscad(["-o", str(out), "-D", f'mounting_system="{cfg["method"]}"',
              "-D", f'multiboard_generation="{cfg["generation"] or "simplicity"}"',
              "-D", f"inner_width={inner_width_for(1, cfg['pitch'], key)}", str(echo_file)])
    match = re.search(r"LAYOUT ([^\"]+)", out.read_text()) if out.exists() else None
    return float(match.group(1).split()[2]) if match else 0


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


def check_gridfinity(out_dir, case):
    test, corner, floor, layout_name, cells, units = case
    width, depth, _ = GF_LAYOUTS[layout_name]
    name = f"gf-{abs(hash(case))}"
    source = Path(out_dir) / f"{name}.scad"
    source.write_text(f"include <{SCAD}>\n{GF_SCAD}\ncells = {cells};\n!{test}();\n")
    result = openscad(["-o", str(Path(out_dir) / f"{name}.stl"), *GF_SETTINGS,
                       "-D", f'corner_type="{corner}"', "-D", "corner_radius=20",
                       "-D", f'gridfinity_floor="{floor}"', "-D", f"gridfinity_width_units={width}",
                       "-D", f"gridfinity_depth_units={depth}", "-D", f"gridfinity_height_units={units}",
                       str(source)])
    errors = [line for line in result.stderr.splitlines()
              if re.search(r"WARNING|ERROR", line) and "NoError" not in line and "object is empty" not in line]
    if errors:
        return errors
    empty = "top level object is empty" in result.stderr
    if not empty and result.returncode != 0:
        return [f"openscad exited with {result.returncode}"]
    if empty != GF_TESTS[test]:
        return ["parts collide" if GF_TESTS[test] else "no collision, although there should be one"]
    return []


def render_gridfinity(out_dir, system, width):
    result = openscad(["-o", str(Path(out_dir) / f"gf-{system}-{width}.stl"), *GF_SETTINGS,
                       "-D", 'gridfinity_floor="grid"', "-D", f"gridfinity_width_units={width}",
                       "-D", f'mounting_system="{system}"', str(SCAD)])
    problems = [line for line in result.stderr.splitlines()
                if re.search(r"WARNING|ERROR", line) and "NoError" not in line]
    return problems or ([] if result.returncode == 0 else [f"openscad exited with {result.returncode}"])


def check_slivers(out_dir, call):
    source = Path(out_dir) / f"slivers-{re.sub(r'[^a-zA-Z0-9]+', '-', call)}.scad"
    source.write_text(f"include <{SCAD}>\n!{call};\n")
    out = source.with_suffix(".stl")
    result = openscad(["-o", str(out), "--export-format", "asciistl", *GF_SETTINGS,
                       "-D", "gridfinity_width_units=2.5", str(source)])
    if result.returncode != 0 or not out.exists():
        return [f"openscad exited with {result.returncode}"]
    levels = sorted({round(p[2], 5) for p in stl_vertices(out)})
    return [f"layer of {b - a:.4f} mm at z = {a:g}" for a, b in zip(levels, levels[1:]) if b - a < 0.01]


# Settings per 3MF color case; every mounting system is a case as well.
COLOR_CASES = [[f'mounting_system="{system}"'] for system in SYSTEMS] + [
    ["lid_enabled=true", "notch_enabled=true", 'bottom_type="multiboard"', 'front_wall_type="multiconnect"'],
    ['size_system="gridfinity"', 'gridfinity_floor="grid"', "lid_enabled=true", 'lid_type="gridfinity"',
     "magnets=2", 'left_wall_type="screws"', 'right_wall_type="rails_lite_multibin"'],
]


def check_color(out_dir, number):
    out = Path(out_dir) / f"color-{number}.3mf"
    result = openscad(["-o", str(out), *[arg for s in COLOR_CASES[number] for arg in ("-D", s)], str(SCAD)])
    if result.returncode != 0 or not out.exists():
        return [f"openscad exited with {result.returncode}"]
    model = zipfile.ZipFile(out).read("3D/3dmodel.model").decode()
    colors = set(re.findall(r'displaycolor="([^"]+)"', model))
    return [] if len(colors) <= 1 else [f"{len(colors)} colors: {', '.join(sorted(colors))}"]


# openGrid fit: bins pushed into a reference board, drawn here from the openGrid board profile
# and not with the modules of the model.
OG_CASES = [(body, thickness) for body in ("Symmetric", "Directional") for thickness in (6.8, 4, 3.4)]
OG_LITE_BOARD = 4  # mm; a Lite board is the front of a standard board, for the 4 and 3.4 mm snaps
OG_DEPTHS = [0, 0.5, 1, 1.5, 2, 3, 4, 5, 6]  # mm between the bin and the front of the board
OG_SCAD = """include <{scad}>
echo(str("OPENGRID ", cube_x + cube_depth, " ", opengrid_snap_cols, " ", opengrid_snap_spacing_x, " ",
    opengrid_snap_rows, " ", opengrid_snap_spacing_z, " ", opengrid_snap_row_start_z + 0.3));
"""
OG_BOARD = """
// [depth, half width of the opening, half diagonal of the opening] of a standard 6.8 mm board
profile = [[0, 12.9, 15.629], [0.4, 12.5, 15.229], [1.4, 12.5, 14.229], [2.4, 13.2, 14.229],
    [4.4, 13.2, 14.229], [5.4, 12.5, 14.229], [6.4, 12.5, 15.229], [6.8, 12.9, 15.629]];
module stack(i, turn) for (n = [0:len(profile) - 2]) hull() for (p = [profile[n], profile[n + 1]])
    translate([0, 0, p[0]]) rotate(turn) linear_extrude(0.0001, center = true) square(2 * p[i], center = true);
module cell(board) difference() {
    translate([-14, -14, 0]) cube([28, 28, board]);
    intersection() { stack(1, 0); stack(2, 45); }
}
"""


def check_opengrid(tmp, body, thickness):
    """Overlap in mm3 per snap while the bin goes into the board: the same as with the original snap."""
    source, stl = (Path(tmp) / f"opengrid-{body}-{thickness}.{ext}" for ext in ("scad", "stl"))
    source.write_text(OG_SCAD.format(scad=SCAD))
    result = openscad(["-o", str(stl), "-D", 'mounting_system="opengrid_snap"',
                       "-D", f'opengrid_snap_body="{body}"',
                       "-D", f"opengrid_snap_thickness={thickness}", str(source)])
    match = re.search(r"OPENGRID ([^\"]+)", result.stderr)
    if not match or not stl.exists():
        return ["no openGrid values echoed"]
    wall_x, cols, pitch_y, rows, pitch_z, z0 = map(float, match.group(1).split())
    centers = [((c - (cols - 1) / 2) * pitch_y, z0 + r * pitch_z)
               for c in range(int(cols)) for r in range(int(rows))]
    if not centers:
        return ["no snaps"]

    board = OG_LITE_BOARD if thickness < 6.8 else 6.8

    def overlap(depth):
        case, out = (Path(tmp) / f"og-{body}-{thickness}-{depth}.{ext}" for ext in ("scad", "stl"))
        cells = " ".join(f"translate([{wall_x + depth}, {y}, {z}]) rotate([0, 90, 0]) cell({board});" for y, z in centers)
        case.write_text(f'{OG_BOARD}intersection() {{ import("{stl}"); union() {{ {cells} }} }}\n')
        run = openscad(["-o", str(out), "--export-format", "asciistl", str(case)])
        if "object is empty" in run.stderr:
            return 0
        if run.returncode != 0 or not out.exists():
            raise RuntimeError(run.stderr[-300:])
        points = [tuple(map(float, line.split()[1:4])) for line in out.read_text().splitlines()
                  if line.lstrip().startswith("vertex")]
        return abs(sum(a[0] * (b[1] * c[2] - b[2] * c[1]) - a[1] * (b[0] * c[2] - b[2] * c[0])
                       + a[2] * (b[0] * c[1] - b[1] * c[0])
                       for a, b, c in zip(*[iter(points)] * 3))) / 6 / len(centers)

    volumes = [overlap(d) for d in OG_DEPTHS]
    if os.environ.get("OG_VERBOSE"):
        print(body, thickness, len(centers), "snaps", [round(v, 1) for v in volumes])
    original = OG_ORIGINAL[body, "Lite" if thickness < 6.8 else "Standard"]
    return [f"{depth} mm before the board the snap overlaps it by {got:.1f} mm3, the original by {want:g}"
            for depth, got, want in zip(OG_DEPTHS, volumes, original) if abs(got - want) > OG_TOL]


# Overlap in mm3 per snap at each of OG_DEPTHS, measured in this test with the bare snaps of David D
# (https://makerworld.com/models/1179191: Bare Snap, Bare Lite Snap, Bare Directional Snap v2.1 and
# Bare Directional Lite Snap v2). At depth 0 there is none: the bin sits flush against the board.
OG_ORIGINAL = {
    ("Symmetric", "Standard"): [0.0, 3.5, 8.4, 11.1, 7.8, 0, 0, 0, 0],
    ("Symmetric", "Lite"): [0.0, 3.5, 8.2, 9.8, 5.9, 0, 0, 0, 0],
    ("Directional", "Standard"): [0.0, 9.1, 20.6, 28.2, 28.8, 21.2, 13.3, 3.8, 0],
    ("Directional", "Lite"): [0.0, 6.2, 13.8, 17.1, 13.3, 1.4, 0, 0, 0],
}
OG_TOL = 0.2  # mm3; a snap that is 0.01 mm too wide already differs more


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--no-render", action="store_true", help="skip parts 2 to 7 (renders)")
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
        with ThreadPoolExecutor(jobs) as pool:
            smallest = dict(zip(LISTINGS, pool.map(lambda k: smallest_bin(echo_file, tmp, k), LISTINGS)))
        for key in (k for k, cols in smallest.items() if cols < 1):
            failed += 1
            print("FAIL smallest bin", key, "- no fitting, see MIN_OUTER_WIDTH")
        print(f"Smallest ready-made bin: {sum(c >= 1 for c in smallest.values())}/{len(smallest)} listings have a fitting")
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
            # Corners and floor only matter for what is inside the bin and for the rim the tray rests on;
            # height 2 has a raised back behind the tray, height 8 has not.
            gf_cases = []
            for test, name in product(GF_TESTS, GF_LAYOUTS):
                inside = test in ("test_inside", "test_too_big")
                rim = test in ("test_tray_over_lower_bins", "test_tray_below_seat")
                for corner, floor, units, cells in product(
                        CORNERS if inside or rim else ["rounded"], ["flat", "grid"] if inside else ["flat"],
                        [2] if inside or test == "test_bins_on_tray" else [2, 8],
                        GF_LAYOUTS[name][2][:1] if test in ("test_too_big", "test_tray_below_seat") else GF_LAYOUTS[name][2]):
                    gf_cases.append((test, corner, floor, name, cells, units))
            with ThreadPoolExecutor(jobs) as pool:
                gf_results = list(pool.map(lambda c: check_gridfinity(tmp, c), gf_cases))
            for case, problems in zip(gf_cases, gf_results):
                if problems:
                    failed += 1
                    print("FAIL gridfinity", *case, "-", "; ".join(problems[:3]))
            print(f"Gridfinity fit: {sum(1 for p in gf_results if not p)}/{len(gf_cases)} cases pass")
            gf_renders = list(product(SYSTEMS, [0.5, 2]))
            with ThreadPoolExecutor(jobs) as pool:
                gf_results = list(pool.map(lambda c: render_gridfinity(tmp, *c), gf_renders))
            for case, problems in zip(gf_renders, gf_results):
                if problems:
                    failed += 1
                    print("FAIL gridfinity render", *case, "-", "; ".join(problems[:3]))
            print(f"Gridfinity render: {sum(1 for p in gf_results if not p)}/{len(gf_renders)} cases clean")
            sliver_modules = ["gridfinity_floor_ribs()", "gridfinity_tray()"] + [
                f'opengrid_bare_snap("Symmetric", {thickness})' for thickness in (6.8, 4, 3.4)]
            sliver_results = [check_slivers(tmp, m) for m in sliver_modules]
            for module, problems in zip(sliver_modules, sliver_results):
                if problems:
                    failed += 1
                    print("FAIL slivers", module, "-", "; ".join(problems[:3]))
            print(f"Slivers: {sum(1 for p in sliver_results if not p)}/{len(sliver_modules)} parts clean")
            with ThreadPoolExecutor(jobs) as pool:
                color_results = list(pool.map(lambda n: check_color(tmp, n), range(len(COLOR_CASES))))
            for case, problems in zip(COLOR_CASES, color_results):
                if problems:
                    failed += 1
                    print("FAIL color", *case, "-", "; ".join(problems))
            print(f"3MF color: {sum(1 for p in color_results if not p)}/{len(COLOR_CASES)} cases pass")
        if not args.no_render:
            with ThreadPoolExecutor(len(OG_CASES)) as pool:
                og_results = list(pool.map(lambda c: check_opengrid(tmp, *c), OG_CASES))
            for case, problems in zip(OG_CASES, og_results):
                if problems:
                    failed += 1
                    print("FAIL openGrid fit", *case, "-", "; ".join(problems))
            print(f"openGrid fit: {sum(1 for p in og_results if not p)}/{len(OG_CASES)} snaps pass")
    sys.exit(1 if failed else 0)


if __name__ == "__main__":
    main()
