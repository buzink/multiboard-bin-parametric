#!/usr/bin/env python3
"""Make a per-connector SCAD file for a MakerWorld listing from bin.scad.

The model code stays the same. Per listing, the fixed parameters get a fixed value and
move into the Customizer's [Hidden] section, and Customizer tabs that do not apply to the
connector are hidden as a whole. The result is still one self-contained SCAD file.

    python3 tools/make_listing_scad.py opengrid      # writes export/listings/bin-opengrid.scad
    python3 tools/make_listing_scad.py --all

LISTINGS also holds the metadata the other tools need (grid pitch, 3MF tag, profile text).
"""

from __future__ import annotations

import argparse
import re
from pathlib import Path

PROJECT_ROOT = Path(__file__).resolve().parents[1]
SOURCE = PROJECT_ROOT / "bin.scad"
OUTPUT_DIR = PROJECT_ROOT / "export" / "listings"

TWEAK_TABS = [
    "Multiconnect slot tweaks",
    "openGrid snap tweaks",
    "MultiBoard Snap tweaks",
    "Screw tweaks",
]

# Parameters fixed in every MultiBoard snap listing: a debug switch.
SNAP_COMMON = {"debug_heavy_fases": "false"}


def _entry(title, method, generation, pitch, board, connector, fixed, keep_tabs, tag=None, peg_spacing_fixed=True):
    """One listing.

    method / generation: mounting_system value and MultiBoard generation (None = no generation).
    pitch: grid pitch of the board in mm (outer width of a bin = n x pitch).
    board / connector: text on the profile images and in the profile descriptions.
    fixed: parameters that get this value and leave the Customizer.
    keep_tabs: tweak tabs that stay visible; the other tweak tabs are hidden.
    """
    fixed = {"mounting_system": f'"{method}"', **({"multiboard_generation": f'"{generation}"'} if generation else {}), **fixed}
    if peg_spacing_fixed:
        fixed["peg_spacing"] = "0"
    tag = tag or method + ("-original" if generation == "original" else "")
    return {
        "title": title, "method": method, "generation": generation, "pitch": pitch, "tag": tag,
        "board": board, "connector": connector, "fixed": fixed, "keep_tabs": keep_tabs,
    }


# The MultiBoard generation stays visible in the listings without a generation (it also
# switches MultiBoard bottoms and walls between Simplicity and original plates).
LISTINGS = {
    "snaps": _entry(
        "MultiBoard Simplicity Bins – Parametric, Snap-On", "snaps_multiboard", "simplicity", 25,
        "MultiBoard Simplicity", "MultiBoard snaps",
        # multiboard_snap_type is for original plates only.
        {"multiboard_snap_type": '"normal"', **SNAP_COMMON}, ["MultiBoard Snap tweaks"],
    ),
    "pegclicks": _entry(
        "Bins for new MultiBoard Simplicity (PegClicks)", "pegs_multiboard", "simplicity", 25,
        "MultiBoard Simplicity", "PegClicks", {}, [],
    ),
    "opengrid": _entry(
        "Bins for openGrid (snaps)", "opengrid_snap", None, 28,
        "openGrid boards", "openGrid snaps", {}, ["openGrid snap tweaks"],
    ),
    "skadis": _entry(
        "IKEA SKÅDIS Bins – Parametric, Custom Size", "hooks_skadis", None, 40,
        "IKEA SKÅDIS pegboards", "SKÅDIS hooks", {}, [],
    ),
    "pegboard": _entry(
        "Bins for regular pegboards (round pegs)", "pegs_round", None, 25,
        "regular pegboards", "round pegs", {}, [], peg_spacing_fixed=False,
    ),
    "multibin": _entry(
        "Bins for MultiBoard (Multibin Lite rails)", "rails_lite_multibin", None, 25,
        "MultiBoard", "Multibin Lite rails", {}, [],
    ),
    "multiconnect": _entry(
        "Bins for Multiconnect (slots)", "multiconnect", None, 25,
        "Multiconnect rails and boards", "Multiconnect slots", {}, ["Multiconnect slot tweaks"],
    ),
    "screws": _entry(
        "Bins for screw mounting", "screws", None, 25,
        "any wall or board", "screw holes", {}, ["Screw tweaks"], peg_spacing_fixed=False,
    ),
    "snaps-original": _entry(
        "Bins for original MultiBoard (snaps)", "snaps_multiboard", "original", 25,
        "original MultiBoard plates", "MultiBoard snaps",
        # multiboard_simplicity_top_snap has no effect on original plates.
        {"multiboard_simplicity_top_snap": '"hooked"', **SNAP_COMMON}, ["MultiBoard Snap tweaks"],
    ),
    "pegs-original": _entry(
        "Bins for original MultiBoard (pegs)", "pegs_multiboard", "original", 25,
        "original MultiBoard plates", "MultiBoard pegs", {}, [],
    ),
    "pushfit": _entry(
        "Bins for original MultiBoard (push-fit)", "push_fit_multiboard", "original", 25,
        "original MultiBoard plates", "push-fit connectors", {}, [],
    ),
}

# Listings that are not about one connector. They are not in LISTINGS, because the other tools make
# connector profiles from that. renames: Customizer tabs with another name in this listing;
# first_tab: the tab that comes first.
OTHER_LISTINGS = {
    # Files and profiles: tools/make_gridfinity_listing.py
    "gridfinity": {
        "title": "Gridfinity Holder: MultiBoard, openGrid, SKÅDIS",
        "fixed": {"size_system": '"gridfinity"', "inner_width": "200", "inner_depth": "40", "inner_height": "35", **SNAP_COMMON},
        "defaults": {"gridfinity_floor": '"grid"', "lid_type": '"gridfinity"'},
        "renames": {"Bin": "Walls and bottom thickness", "Gridfinity size (when size system is Gridfinity)": "Gridfinity size"},
        "first_tab": "Gridfinity size",
        "keep_tabs": TWEAK_TABS,
    },
}

# Listings with the short profile set (see doc/listing-improvements.md): three single bins and two
# files with all widths, instead of 16 files. Customize opens on the Medium size.
STARTER_LISTINGS = ("snaps", "skadis")
# name: (outer width in grid cells per pitch, inner depth, inner height), in profile order
STARTER_SIZES = {
    "Medium": ({25: 4, 28: 4, 40: 3}, 80, 70),
    "Small": ({25: 3, 28: 3, 40: 2}, 40, 40),
    "Large": ({25: 6, 28: 5, 40: 4}, 80, 100),
}
WALLS = 6  # two default side walls of 3 mm


def starter_size(name: str, pitch: int) -> tuple[int, int, int]:
    """Inner width, depth and height of a starter bin."""
    cells, depth, height = STARTER_SIZES[name]
    return cells[pitch] * pitch - WALLS, depth, height


SECTION_RE = re.compile(r"^/\*\s*\[(?P<name>[^\]]+)\]\s*\*/\s*$")
ASSIGN_RE = re.compile(r"^(?P<name>[A-Za-z_][A-Za-z0-9_]*)\s*=")


def make_listing(key: str) -> Path:
    cfg = LISTINGS.get(key) or OTHER_LISTINGS[key]
    lines = SOURCE.read_text(encoding="utf-8").splitlines()

    hidden_index = next(i for i, line in enumerate(lines) if SECTION_RE.match(line) and "Hidden" in line)
    head, tail = lines[:hidden_index], lines[hidden_index:]

    defaults: dict[str, int | str] = dict(cfg.get("defaults", {}))
    if key in STARTER_LISTINGS:
        defaults = dict(zip(("inner_width", "inner_depth", "inner_height"), starter_size("Medium", cfg["pitch"])))

    out: list[str] = []
    moved: list[str] = []
    pending_comments: list[str] = []
    in_hidden_tab = False
    for line in head:
        section = SECTION_RE.match(line)
        if section:
            out += pending_comments
            pending_comments = []
            name = section.group("name").strip()
            in_hidden_tab = name in TWEAK_TABS and name not in cfg["keep_tabs"]
            title = cfg.get("renames", {}).get(name)
            out.append("/* [Hidden] */" if in_hidden_tab else f"/* [{title}] */" if title else line)
            continue
        if line.lstrip().startswith("//") and not in_hidden_tab:
            pending_comments.append(line)
            continue
        assign = ASSIGN_RE.match(line)
        if assign and assign.group("name") in cfg["fixed"]:
            name = assign.group("name")
            moved.append(f"{name} = {cfg['fixed'][name]};")
            pending_comments = []
            continue
        out += pending_comments
        pending_comments = []
        if assign and assign.group("name") in defaults:
            options = line.split("//", 1)[1:]  # keep the options of a dropdown
            line = f"{assign.group('name')} = {defaults[assign.group('name')]};" + "".join(f" //{o}" for o in options)
        out.append(line)
    out += pending_comments

    missing = set(cfg["fixed"]) - {m.split(" ")[0] for m in moved}
    if missing:
        raise SystemExit(f"Parameters not found in {SOURCE.name}: {', '.join(sorted(missing))}")
    unknown = set(cfg["keep_tabs"]) - set(TWEAK_TABS)
    if unknown:
        raise SystemExit(f"Unknown tweak tabs: {', '.join(sorted(unknown))}")

    if cfg.get("first_tab"):
        tabs = [i for i, line in enumerate(out) if SECTION_RE.match(line)]
        start = out.index(f"/* [{cfg['first_tab']}] */")
        end = tabs[tabs.index(start) + 1]
        out = out[:tabs[0]] + out[start:end] + out[tabs[0]:start] + out[end:]

    # Replace the "// Rectangular Bin - Parametric" title line with the listing's own title.
    if out and out[0].startswith("//"):
        out[0] = f"// Rectangular Bin - Parametric - {cfg['title']}"

    fixed_block = ["/* [Hidden] */", "", f"// Fixed for this listing (generated by tools/make_listing_scad.py {key})"]
    fixed_block += moved + [""]
    head_text = re.sub(r"\n{3,}", "\n\n", "\n".join(out + fixed_block))  # tidy the Customizer part only
    result = head_text + "\n" + "\n".join(tail) + "\n"

    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
    path = OUTPUT_DIR / f"bin-{key}.scad"
    path.write_text(result, encoding="utf-8")
    return path


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("listing", nargs="?", choices=sorted([*LISTINGS, *OTHER_LISTINGS]))
    parser.add_argument("--all", action="store_true", help="Write every listing")
    args = parser.parse_args()
    if not args.all and not args.listing:
        parser.error("give a listing or --all")
    for key in sorted([*LISTINGS, *OTHER_LISTINGS]) if args.all else [args.listing]:
        print(make_listing(key))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
