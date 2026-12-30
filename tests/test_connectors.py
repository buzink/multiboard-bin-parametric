#!/usr/bin/env python3
"""Regression tests for every connector: the finished bin must match the official models.

Run after every change to the model:

    python3 -m unittest discover tests

Each test renders a complete bin and measures its connector where it sits on the bin, so it also fails when
a connector is mounted back to front, upside down or at the wrong depth. The shape is compared with the
signature of the official model in official_connectors.json (see tools/connector_signature.py).
MATCHES lists the official file behind every signature; tools/measure_official_connectors.py measures those
files again. Connectors without an official model (SKADIS, round pegs) are checked against the board.

This file is the same in the round and the rectangular bin repository.
"""
import json
import os
import re
import subprocess
import sys
import tempfile
import unittest
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(REPO / "tools"))
import connector_signature as cs  # noqa: E402

ROUND = (REPO / "round_tray-v9.scad").exists()
SCAD = REPO / ("round_tray-v9.scad" if ROUND else "bin.scad")
SIBLING = REPO.parent / ("multiboard-bin-parametric/bin.scad" if ROUND else
                         "multiboard-round-tray-parametric/round_tray-v9.scad")
OFFICIAL = Path(__file__).resolve().parent / "official_connectors.json"

MAX_ON_ONE_RAY = 0.05  # mm
MAX_AVERAGE = 0.005
THREAD_ON_ONE_RAY = 0.2  # mm; the threads in a MultiBoard bottom are drawn with 32 facets per turn
THREAD_AVERAGE = 0.04

ECHO = """include <{scad}>
c = mounting_system == "snaps_multiboard" ? [multiboard_snap_cols, multiboard_snap_spacing_x,
        multiboard_snap_row_start_z + (multiboard_snap_rows - 1) * multiboard_snap_spacing_z, multiboard_snap_spacing_z] :
    mounting_system == "push_fit_multiboard" ? [push_fit_cols, push_fit_spacing_x,
        push_fit_row_start_z + (push_fit_rows - 1) * push_fit_spacing_z, push_fit_spacing_z] :
    mounting_system == "hooks_skadis" ? [skadis_cols, skadis_spacing_x, skadis_top_row_start_z, skadis_spacing_z] :
    mounting_system == "rails_lite_multibin" ? [rail_cols, rail_spacing_x, rail_mount_z, 0] :
    mounting_system == "opengrid_snap" ? [opengrid_snap_cols, opengrid_snap_spacing_x,
        opengrid_snap_row_start_z + (opengrid_snap_rows - 1) * opengrid_snap_spacing_z + 0.3, opengrid_snap_spacing_z] :
    [peg_cols, peg_spacing_x, cube_height, 0];
echo(str("PLACE ", cube_x + cube_depth, " ", c[0], " ", c[1], " ", c[2], " ", c[3], " ", cube_height{extra}));
"""
# The rectangular bin can also have slots in its other walls.
ECHO_WALLS = """, " ", outer_front_x, " ", outer_width, " ", side_rail_mid_x, " ", rail_mount_z, " ", front_rail_cols, " ",
    front_rail_spacing_x, " ", side_rail_cols, " ", side_rail_spacing_x, " ", front_peg_cols, " ", front_peg_spacing_x, " ",
    side_peg_cols, " ", side_peg_spacing_x"""

# Rows of [x, y, z, shift] that move an official model to the mount frame: x = out of the bin, z = up.
def outward(z=0):
    return [[0, 0, 1, z], [1, 0, 0, 0], [0, 1, 0, 0]]  # the +z of the model points away from the bin


def inward(z=0):
    return [[0, 0, -1, z], [-1, 0, 0, 0], [0, 1, 0, 0]]  # the +z of the model points to the bin


ORIGINAL = "multiboard-original/"
SNAPS = ORIGINAL + "Snaps/Snaps - STL MultiBoard Remixing Files - Blank Snap {} - Raised - 994667_0.1.0.stl"
SNAP = [[0.02, 9], [-12.4, 12.4], [-12.4, 13.4]]
# The bore replaces the thread of the official snaps, and the face against the bin has marks.
SIMPLICITY_SNAP = {"window": [[0.45, 9], [-12.4, 12.4], [-12.4, 12.4]], "bore": 8.3}
SLOT = [[-4.6, -0.01], [-12.3, 12.3], [-12.3, 11]]
PLATE_SNAP_HOLE = {"window": [[-6.8, 6.8], [-11.4, 11.4], [0.02, 6.18]]}
PLATE_THREAD_HOLE = {"window": [[-4, 4], [-3.2, 3.2], [0.02, 6.18]]}

snaps = {"mounting_system": "snaps_multiboard"}
simplicity = {"multiboard_generation": "simplicity"}
original = {"multiboard_generation": "original"}
opengrid = {"mounting_system": "opengrid_snap"}

# name: (settings of the model, row counted from the top, official file, its transform, how to measure it)
MATCHES = {
    "MultiBoard original snap, standard": (
        {**snaps, **original, "multiboard_snap_type": "normal"}, 0, SNAPS.format("Standard"), inward(6.2), {"window": SNAP}),
    "MultiBoard original snap, directional": (
        {**snaps, **original, "multiboard_snap_type": "moderate_weight"}, 0, SNAPS.format("Directional"), inward(6.2),
        {"window": SNAP}),
    "MultiBoard original snap, hook": (
        {**snaps, **original, "multiboard_snap_type": "heavy_weight"}, 0, SNAPS.format("Hook"), inward(6.2), {"window": SNAP}),
    "MultiBoard Simplicity snap, click": (
        {**snaps, **simplicity, "multiboard_simplicity_top_snap": "click"}, 0, "simplicity/medium_snap_click_thread.stl",
        outward(), SIMPLICITY_SNAP),
    "MultiBoard Simplicity snap, hooked": (
        {**snaps, **simplicity, "multiboard_simplicity_top_snap": "hooked"}, 0, "simplicity/medium_snap_hooked_thread.stl",
        outward(), SIMPLICITY_SNAP),
    "MultiBoard original peg": (
        {"mounting_system": "pegs_multiboard", **original}, 0,
        ORIGINAL + "Pegboard Click - STL MultiBoard Remixing Files - 994661_0.1.0.stl",
        [[0, 0, -1, 6.2], [1, 0, 0, 0], [0, 1, 0, -6]], {"window": [[0.02, 11], [-4, 4], [-36, 1]]}),
    # The arm of the official hook points down in the file; on the wall it is the other way up.
    "MultiBoard Simplicity PegClick": (
        {"mounting_system": "pegs_multiboard", **simplicity}, 0, "simplicity/pegclick_hook_25mm.stl",
        [[-1, 0, 0, 6.2], [0, 0, 1, 2.9], [0, -1, 0, -36.8]], {"window": [[0.02, 8], [-4, 4], [-37, 1]]}),
    "MultiBoard push-fit": (
        {"mounting_system": "push_fit_multiboard", **original}, 0,
        ORIGINAL + "Push-Fits/Push-Fits - STL MultiBoard Remixing Files - Push-Fit - Horizontal, Positive - 994668_0.1.0.stl",
        outward(), {"window": [[0.02, 10], [-8, 8], [-8, 8]]}),
    "Multibin Lite rail": (
        {"mounting_system": "rails_lite_multibin"}, 0,
        ORIGINAL + "Rails/Rails - STL Remixing Files - Lite Multipoint Rail - Negative - 1142254_0.1.0.stl",
        [[0, 0, -1, 0], [1, 0, 0, 0], [0, 1, 0, 0]],
        {"window": [[-2.6, -0.01], [-10.4, 10.4], [-28, 10]], "negative": True}),
    "Multiconnect slot": (
        {"mounting_system": "multiconnect"}, 0, "multiconnect-david-d/STL/multiconnect-v2_snap-in-top-back.stl",
        [[0, 0, 1, -6.4], [1, 0, 0, -200], [0, 1, 0, 0]], {"window": SLOT}),
    "Multiconnect slot, quick release": (
        {"mounting_system": "multiconnect", "slot_quick_release": True}, 0, "multiconnect-david-d/STL/multiconnect-v2_top-back.stl",
        [[0, 0, 1, -6.4], [1, 0, 0, -150], [0, 1, 0, 0]], {"window": SLOT}),
    **{f"openGrid snap, {body} {name}": (
        {**opengrid, "opengrid_snap_body": body, "opengrid_snap_thickness": thickness}, 0,
        f"opengrid-david-d/openGrid Bare {file}.3mf", inward(thickness), {"window": [[0.02, 9], [-13.4, 13.4], [-13.4, 13.6]]})
       for body, name, thickness, file in (
           ("Symmetric", "Standard", 6.8, "Snap"), ("Symmetric", "Lite", 3.4, "Lite Snap"),
           ("Directional", "Standard", 6.8, "Directional Snap v2.1"), ("Directional", "Lite", 3.4, "Directional Lite Snap v2"))},
}
# Same shape as another case, somewhere else on the bin: name: (settings, row, official model, options)
SAME_AS = {
    "lower rows of original directional snaps": (
        {**snaps, **original, "multiboard_snap_type": "moderate_weight"}, 1, "MultiBoard original snap, standard"),
    "lower rows of Simplicity hooked snaps": (
        {**snaps, **simplicity, "multiboard_simplicity_top_snap": "hooked"}, 1, "MultiBoard Simplicity snap, click"),
    "lower rows of Directional openGrid snaps": (
        {**opengrid, "opengrid_snap_body": "Directional", "opengrid_snap_thickness": 6.8}, 1, "openGrid snap, Symmetric Standard"),
    "lower rows of push-fits": (
        {"mounting_system": "push_fit_multiboard", **original}, 1, "MultiBoard push-fit"),
}
# Slots in the other walls of the rectangular bin: name: (settings, wall, official model)
WALLS = {} if ROUND else {
    f"{model} in the {wall} wall": ({f"{wall}_wall_type": system}, wall, model)
    for wall in ("front", "left", "right")
    for system, model in (("rails_lite_multibin", "Multibin Lite rail"), ("multiconnect", "Multiconnect slot"))}
# Holes of the MultiBoard bottom, measured in the frame of the plate: name: (settings, middle of the hole, official file,
# its transform, how to measure it). A bottom shows its holes centered on the middle of the bin.
FLAT = [[1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 1, 0]]
BOTTOMS = {
    "Simplicity Medium plate, snap hole": (
        {**simplicity, "multiboard_plate_grid": "medium"}, (0, 0), "simplicity/medium_plate_8x8.stl",
        [[1, 0, 0, -12.5], [0, 1, 0, -12.5], [0, 0, 1, 0]], PLATE_SNAP_HOLE),
    "Simplicity Medium plate, thread hole": (
        {**simplicity, "multiboard_plate_grid": "medium"}, (12.5, 12.5), "simplicity/medium_plate_8x8.stl", FLAT, PLATE_THREAD_HOLE),
    "Simplicity Large plate, thread hole": (
        {**simplicity, "multiboard_plate_grid": "large"}, (25, 25), "simplicity/medium_plate_8x8.stl", FLAT, PLATE_THREAD_HOLE),
    "original plate, snap hole": (
        {**original, "bottom_thickness": 6.2}, (0, 0),
        ORIGINAL + "Tile Components/Tile Components - STL MultiBoard Remixing Files - MultiHole (Negative) - 994663_0.1.0.stl",
        FLAT, {"window": [[-10.6, 10.6], [-6, 6], [0.02, 6.18]], "negative": True}),
    "original plate, thread hole": (
        {**original, "bottom_thickness": 6.2}, (12.5, 12.5),
        ORIGINAL + "Tile Components/Tile Components - STL MultiBoard Remixing Files - Small Thread Hole (Positive) - 994663_0.1.0.stl",
        [[1, 0, 0, -12.5], [0, 1, 0, -12.5], [0, 0, 1, 0]], PLATE_THREAD_HOLE),
}
# Connectors without an official model.
SPECS = {
    "SKADIS": {"mounting_system": "hooks_skadis"},
    "round pegs": {"mounting_system": "pegs_round"},
    "round pegs, 1 inch": {"mounting_system": "pegs_round", "peg_spacing": 25.4},
}


def render(settings, folder, name):
    """(triangles, echoed values, problems) of a bin of about 125 mm wide."""
    size = {"inner_diameter": 125.4, "inner_height": 60} if ROUND else {
        "inner_width": 125, "inner_depth": 125, "inner_height": 60}
    if "bottom_type" in settings:
        size["inner_height"] = 10
    source, stl = Path(folder) / f"{name}.scad", Path(folder) / f"{name}.stl"
    source.write_text(ECHO.format(scad=SCAD, extra="" if ROUND else ECHO_WALLS))
    options = [arg for key, value in {**size, **settings}.items() for arg in ("-D", f"{key}={json.dumps(value)}")]
    for _ in range(2):  # OpenSCAD crashes at random once in a while
        run = subprocess.run(["openscad", "-o", str(stl), "--export-format", "binstl", *options, str(source)],
                             capture_output=True, text=True)
        if run.returncode == 0:
            break
    problems = [line for line in run.stderr.splitlines() if re.search(r"WARNING|ERROR", line) and "NoError" not in line]
    place = re.search(r'PLACE ([^"]+)', run.stderr)
    if run.returncode or not place:
        return [], [], problems or [f"openscad exited with {run.returncode}: {run.stderr[-300:]}"]
    return cs.load_mesh(stl), [float(v) for v in place.group(1).split()], problems


def key(settings):
    return json.dumps(settings, sort_keys=True)


def open_edges(triangles):
    """Edges that are not shared by exactly two triangles: a mesh without them is watertight."""
    count = Counter(tuple(sorted((t[i], t[(i + 1) % 3]))) for t in triangles for i in range(3))
    return sum(1 for n in count.values() if n != 2)


class ConnectorTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.official = json.loads(OFFICIAL.read_text())
        jobs = {key(s): s for s in [c[0] for table in (MATCHES, SAME_AS, WALLS) for c in table.values()]
                + [{"mounting_system": "screws", "bottom_type": "multiboard", **c[0]} for c in BOTTOMS.values()]
                + list(SPECS.values())}
        with tempfile.TemporaryDirectory() as folder, ThreadPoolExecutor(min(8, os.cpu_count() or 4)) as pool:
            done = pool.map(lambda job: render(job[1][1], folder, job[0]), enumerate(jobs.items()))
            cls.bins = dict(zip(jobs, done))

    def bin(self, settings):
        triangles, place, problems = self.bins[key(settings)]
        self.assertEqual(problems, [], "OpenSCAD gave warnings or errors")
        return triangles, place

    def assert_matches(self, triangles, official, window, bore=0, thread=False):
        limit, limit_average = (THREAD_ON_ONE_RAY, THREAD_AVERAGE) if thread else (MAX_ON_ONE_RAY, MAX_AVERAGE)
        reference = self.official[official] if isinstance(official, str) else official
        largest, average = cs.compare(triangles, reference, window, bore, limit)
        if os.environ.get("CONNECTORS_VERBOSE"):
            print(f"\n    {official if isinstance(official, str) else ''}: largest {largest:.3f} mm, average {average:.4f} mm")
        self.assertLessEqual(largest, limit, f"differs from the official model (average {average:.4f} mm)")
        self.assertLessEqual(average, limit_average, f"differs from the official model (largest {largest:.3f} mm)")

    def fitting(self, settings, row):
        """The bin, moved so the first fitting of a row is at the origin of the mount frame."""
        triangles, (back, cols, pitch, top, row_pitch, *_) = self.bin(settings)
        self.assertGreaterEqual(cols, 1)
        z = top - row * row_pitch
        if settings["mounting_system"] == "multiconnect":
            z = top - 15.65  # middle of the round top of the slot
        return cs.transform(triangles, [[1, 0, 0, -back], [0, 1, 0, (cols - 1) / 2 * pitch], [0, 0, 1, -z]])

    def test_official_shape(self):
        for name, (settings, row, _, _, measure) in MATCHES.items():
            with self.subTest(name):
                self.assert_matches(self.fitting(settings, row), name, measure["window"], measure.get("bore", 0))

    def test_lower_rows(self):
        for name, (settings, row, model) in SAME_AS.items():
            with self.subTest(name):
                measure = MATCHES[model][4]
                window = [measure["window"][0], measure["window"][1], [measure["window"][2][0], min(12.4, measure["window"][2][1])]]
                reference = model
                if window != measure["window"]:  # the row above would show in the part of the window that is cut off
                    reference = cs.signature(self.fitting(MATCHES[model][0], 0), window, measure.get("bore", 0))
                self.assert_matches(self.fitting(settings, row), reference, window, measure.get("bore", 0))

    @unittest.skipIf(ROUND, "the round bin only has connectors on the back")
    def test_other_walls(self):
        for name, (settings, wall, model) in WALLS.items():
            with self.subTest(name):
                triangles, place = self.bin(settings)
                (front, width, middle, rail_z, *layout), height = place[6:], place[5]
                rail = "rail" in model
                cols, pitch = layout[(0 if wall == "front" else 2) + (0 if rail else 4):][:2]
                self.assertGreaterEqual(cols, 1)
                z, shift = rail_z if rail else height - 15.65, (cols - 1) / 2 * pitch
                matrix = {"front": [[-1, 0, 0, front], [0, -1, 0, -shift], [0, 0, 1, -z]],
                          "left": [[0, -1, 0, -width / 2], [1, 0, 0, shift - middle], [0, 0, 1, -z]],
                          "right": [[0, 1, 0, -width / 2], [-1, 0, 0, middle - shift], [0, 0, 1, -z]]}[wall]
                window = [list(w) for w in MATCHES[model][4]["window"]]
                self.assert_matches(cs.transform(triangles, matrix), model, window)

    def test_multiboard_bottom(self):
        for name, (settings, (x, y), _, _, measure) in BOTTOMS.items():
            with self.subTest(name):
                triangles, _ = self.bin({"mounting_system": "screws", "bottom_type": "multiboard", **settings})
                self.assert_matches(cs.transform(triangles, [[1, 0, 0, -x], [0, 1, 0, -y], [0, 0, 1, 0]]), name, measure["window"],
                                    thread=name != "Simplicity Medium plate, snap hole")

    def test_watertight(self):
        for name, (triangles, _, problems) in self.bins.items():
            with self.subTest(name):
                self.assertEqual(problems, [])
                self.assertEqual(open_edges(triangles), 0, "edges are not shared by two triangles")

    def test_skadis_hooks_fit_the_board(self):
        # IKEA has no drawing of the board: vertical slots of 5 x 15 mm with round ends, 40 mm apart, in a 5 mm board.
        triangles = self.fitting(SPECS["SKADIS"], 0)
        _, (_, cols, pitch, _, row_pitch, *_) = self.bin(SPECS["SKADIS"])
        self.assertEqual((pitch % 40, row_pitch % 40), (0, 0), "hooks are not on the 40 mm grid")
        points = [p for t in triangles for p in t if p[0] > 0.01 and abs(p[1]) < 10 and abs(p[2]) < 19]
        self.assertLessEqual(max(p[1] for p in points) - min(p[1] for p in points), 4.8 + 1e-3, "too wide for the slot")
        behind = [p[2] for p in points if p[0] > 5.5]
        self.assertLessEqual(max(behind) - min(behind), 14.6, "too tall for the slot")
        found, ys, zs = cs.rays(triangles, 0, [[-1, 14], [-0.4, 0.4], [-19, 19]])
        outside = {z: found[0, j] for j, z in enumerate(zs)}
        hooked = [spans[-1][0] - max(0, spans[0][1]) for spans in outside.values() if len(spans) == 2]
        self.assertTrue(hooked, "nothing hooks behind the board")
        self.assertTrue(all(5.2 <= gap <= 5.6 for gap in hooked), f"space for the board: {sorted(set(hooked))}")
        neck = [z for z, spans in outside.items() if len(spans) == 1 and spans[0][1] > 5.5]
        self.assertGreater(min(z for z, spans in outside.items() if len(spans) == 2), max(neck) - 15, "hook points up or down")

    def test_round_pegs_fit_the_board(self):
        # Pegboards have 1/4 inch holes (6.35 mm), 25 mm or 1 inch apart, and are up to 6 mm thick.
        for name, spacing in (("round pegs", 25), ("round pegs, 1 inch", 25.4)):
            with self.subTest(name):
                triangles, (_, cols, pitch, *_) = self.bin(SPECS[name])
                self.assertAlmostEqual(pitch / spacing, round(pitch / spacing), 6)
                triangles = self.fitting(SPECS[name], 0)
                # The middle of the top peg is 4 mm below the top of the bin; the lower peg is one spacing lower.
                for middle in (-4, -4 - spacing):
                    points = [p for t in triangles for p in t if 0.01 < p[0] and abs(p[1]) < 10 and abs(p[2] - middle) < 9]
                    self.assertGreater(max(p[0] for p in points), 6, "peg is too short to reach through the board")
                    for x, thickest in ((0.02, 6.35), (5, 6.35)):  # at the front of the board and in the hole
                        window = [[x, x + 0.1], [-9, 9], [middle - 0.02, middle + 0.02]]
                        width = max(cs.length(s) for s in cs.rays(triangles, 1, window)[0].values())
                        window = [[x, x + 0.1], [-0.02, 0.02], [middle - 6, middle + 6]]
                        spans = max(cs.rays(triangles, 2, window)[0].values(), key=cs.length)
                        self.assertLessEqual(max(width, cs.length(spans)), thickest, "peg is too thick for the hole")
                        self.assertGreaterEqual(min(width, cs.length(spans)), 5, "peg is too thin")
                        if x < 1:
                            self.assertAlmostEqual(sum(spans[0]) / 2, middle, 1, "peg is not on the grid")

    @unittest.skipUnless(SIBLING.exists(), "the other bin repository is not next to this one")
    def test_same_connectors_in_both_repositories(self):
        shared = ["mb_original_snap", "mb_original_hook", "mb_simplicity_click_snap", "mb_simplicity_hooked_snap",
                  "mb_simplicity_bore", "mb_simplicity_snap_hole", "mb_simplicity_thread_hole", "multiboard_multihole",
                  "multiboard_peg_hole", "multiboard_trapz_thread", "multiboard_peg_pair", "multiboard_peg_mounts",
                  "multiboard_pegclick_mount", "push_fit_object1", "lite_multipoint_rail_negative", "slotTool", "og_stack",
                  "skadis_hook", "j_hook", "opengrid_bare_snap", "og_hull", "og_tab"]
        def module(text, name):
            return re.search(rf"^module {name}\(.*?(?:^}}|\]\);}})", text, re.S | re.M).group(0)
        ours, theirs = SCAD.read_text(), SIBLING.read_text()
        for name in shared:
            with self.subTest(name):
                self.assertTrue(module(ours, name) == module(theirs, name), f"{name} differs from {SIBLING.name}")


if __name__ == "__main__":
    unittest.main()
