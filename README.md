# MultiBoard Bin - Parametric

Rectangular bin for MultiBoard, openGrid, IKEA SKÅDIS and regular pegboards, written in OpenSCAD with BOSL2. It is the rectangular sibling of [multiboard-round-tray-parametric](https://github.com/buzink/multiboard-round-tray-parametric) and shares its mounting systems.

![Bin with openGrid snaps](images/bin-opengrid-snap.png)

## Features

- **Size:** inner width, depth and height, wall and bottom thickness
- **Gridfinity size (optional):** set `size_system` to `gridfinity` to size the bin in Gridfinity units instead of millimeters, so Gridfinity bins fit inside. Width and depth go in steps of half a unit (42 mm per unit), height in units of 7 mm. Bins as high as the holder end level with the rim and their stacking lips stick out, so more bins stack on top. `gridfinity_floor` is flat (any mix of whole and half bins) or a grid that holds each bin in place; half cells are at the front and on one side. Corner radius and chamfer are limited so they clear the bins. A width of 0.5 is too narrow for an openGrid snap.
- **MultiBoard generation:** `multiboard_generation` picks Simplicity plates (Dec 2026+, default) or original plates for snaps, pegs and MultiBoard bottoms and walls. On Simplicity plates the top row gets a Hooked snap (insert at an angle, top first) and the lower rows get Click snaps; pegs are PegClicks that end flush with the back of the plate; MultiBoard bottoms and walls are 6.2 mm thick with a Medium (25 mm) or Large (50 mm) hole grid (`multiboard_plate_grid`).
- **Mounting systems:** round pegs, MultiBoard pegs, MultiBoard push-fit (legacy), MultiBoard snaps (Simplicity Click/Hooked, or original normal, moderate and heavy weight), SKÅDIS hooks, openGrid snaps (Directional in the top row, Symmetric below, for standard 6.8 mm boards), Multibin Lite rails, Multiconnect slots and screws
- **Fitting spacing:** a base distance (default per mounting system, or custom with `peg_spacing`) that the number of fittings setting builds on (`number_of_fittings`: minimum, which uses the fewest fittings (at least 2) with no spacing wider than `max_fitting_distance`, 180 mm; normal; or maximum). Every fitting keeps at least `fitting_edge_clearance` (3 mm) free to the edge of its wall on both sides
- **Front notch:** straight opening in the front wall down to the bottom, optionally extended as a slot into the bottom
- **Corners:** square, rounded or chamfered
- **Bottom:** solid, honeycomb, perforated, MultiBoard or no bottom (`none`: open floor, for hanging tools such as pliers)
- **Walls:** left, right and front each solid, honeycomb, perforated, MultiBoard, Multibin Lite rails, Multiconnect slots, screws or magnets
- **Magnets:** in the bottom, with the pocket open at the bottom or top, or enclosed
- **Lid (optional, off by default):** `lid_enabled` adds a friction-fit lid, placed next to the bin upside down so it prints without supports (in front of a wide bin, beside a deep one). The top plate follows the bin's outer outline and corner shape and has a small grip tab on the front edge (`lid_tab`, on by default); on low bins, where the back wall rises above the rest, it stops against that raised back. A thin skirt underneath fits inside the bin with `lid_clearance` per side. On low bins the skirt is open at the back, so the lid hinges against the raised back: put the back edge in first, press the front down, and lift it off by the front (default 0.25 mm; raise it if the lid is too tight, lower it if it is loose). `lid_thickness` sets the top plate (2 mm) and `lid_skirt_depth` how far the skirt reaches into the bin (5 mm). `lid_only` makes just the lid, for when bin and lid do not fit on one print bed together.
- **Gridfinity tray (optional):** with the Gridfinity size system, `lid_type` can be `gridfinity`: a tray with a Gridfinity grid on top. Its half-unit feet stand on the stacking lips of the bins inside; on an empty holder the tray rests on the rim. It prints on its feet, without supports. The flat lid does not close over bins that reach the rim.

  ![Holder with Gridfinity bins, the tray and bins on top](images/bin-gridfinity.png)

## Usage

`bin.scad` is self-contained: it only needs BOSL2, so it can be uploaded to the MakerWorld Parametric Model Maker as-is.

1. Install [OpenSCAD](https://openscad.org/) and [BOSL2](https://github.com/BelfrySCAD/BOSL2).
2. Open `bin.scad` and set the parameters in the Customizer.
3. Render (F6) and export to STL or 3MF.

From the command line:

```sh
openscad -o bin.stl -D inner_width=100 -D inner_depth=40 -D 'mounting_system="opengrid_snap"' bin.scad
```

For a 3MF, add `-O export-3mf/color-mode=none`. OpenSCAD otherwise stores its preview color in the file, and Bambu Studio then opens a "Simplify Colors" dialog on import.

## Connectors and their tests

Every connector is drawn to the official model, and the tests keep it that way:

```sh
python3 -m unittest discover tests                    # about 5 seconds, needs OpenSCAD and BOSL2
CONNECTORS_VERBOSE=1 python3 -m unittest discover tests   # also prints the measured differences
```

The tests render complete bins and shoot a grid of rays through each connector, where it sits on the bin. The stretches inside the plastic must match those of the official model within 0.05 mm on every ray and 0.005 mm on average (threads in a MultiBoard bottom: 0.2 and 0.04 mm). So a connector that has the wrong size, is mounted back to front or sits at the wrong depth makes a test fail. They also check that every mesh is watertight, that the lower rows and (on the rectangular bin) the other walls are right, and that both bin repositories have the same connectors.

| Connector | Official model (put it in `reference/`, which is not in git) |
|---|---|
| Original MultiBoard snaps, pegs, push-fit and plate holes, Multibin Lite rail | MultiBuild, Original library, Remixing Files: parts 994667, 994661, 994668, 994663 and 1142254 |
| MultiBoard Simplicity snaps, PegClick and plate | MultiBuild: parts 3017308, 3015469, 3012897 and 3012255 |
| Multiconnect v2 slot | David D, [Printables 1008622](https://www.printables.com/model/1008622) (CC BY) |
| openGrid snaps | David D, [MakerWorld 1179191](https://makerworld.com/models/1179191) (CC BY) |
| SKÅDIS hooks, round pegs | No official drawing; checked against the measured size of the board: slots of 5 x 15 mm, 40 mm apart, in a 5 mm board; round holes of 1/4 inch |

Known differences, on purpose: the Simplicity snaps have a plain bore instead of the thread, without the marks on the front.

The hooked Simplicity snap follows the solid official snap (3015469), not the springy version that MultiBuild made for vertical printing (3017367), although our bins do print upright. Both were test printed (2026-12-31): the solid snap worked best. The springy one was harder to push in; it did go in with the board flat on a table, but may not on a board that hangs on offsets, away from the wall (not tested).

The print files with MultiBoard snaps have support on (normal, everywhere): the bottom of a snap starts in the air. Not from the build plate only: a lower snap then keeps the support away from the snap above it.

openGrid bins are for standard 6.8 mm boards. The top row has Directional snaps, the rows below have Symmetric snaps. In a test print (2026-12-31) only the Directional snap held on its own, so a bin always has it; Lite snaps came out at once and are gone. The bin tilts into the board, top first, so Directional snaps in the lower rows would not go in. The openGrid print files have automatic support, with support blockers (`tools/opengrid_support.py`) on the bridges above the slots behind the springs: support in there could not be removed.

`tests/official_connectors.json` holds only measurements. `python3 tools/measure_official_connectors.py` makes it again from the files in `reference/`, for a new version of an official model. The official files are in `reference/` of the round bin repository, so run it there and copy the result.

## Web customizer

The bin is also published in the web customizer at [buzink.github.io/parametric-3d-models](https://buzink.github.io/parametric-3d-models/), which runs OpenSCAD in the browser. The site lives in [parametric-3d-models](https://github.com/buzink/parametric-3d-models) and includes this repository as a git submodule; Dependabot there opens a pull request when `main` here has new commits.

`customizer.json` tells the site how to show the bin:

- `presets` points to `bin.json`. Each preset only sets the size, bottom and magnets, so it keeps the mounting system and wall types the user picked. The same file works in the OpenSCAD desktop Customizer.
- `libraries` pins BOSL2 to v2.0.717, the version the bin is tested with.
- `visibility` hides settings that do not apply to the current choices (for example the screw tweaks unless the mounting system or a wall uses screws). See the site's README for the rule format.

## Per-connector MakerWorld listings

Each connector type gets its own MakerWorld listing, the same way as the round tray. The plan, size matrix and checklist are in `doc/plan-listings.md`; the descriptions are `doc/listing-<key>-description.html`.

```sh
python3 -m venv .venv && .venv/bin/pip install pillow
tools/build_all_listings.sh            # all 11 listings (or: tools/build_all_listings.sh opengrid)
```

`build_all_listings.sh` first renders the infographics (see below; they change with the model and are copied into every listing), then runs, per listing key:

| Tool | Output |
|---|---|
| `tools/make_gridfinity_listing.py` | The Gridfinity holder listing, separate from the 11 connector listings: listing SCAD, 7 print profiles with images, `profiles.json` and description in `export/listings/gridfinity/` |
| `python3 tools/make_listing_scad.py <key>` (or `--all`) | `export/listings/bin-<key>.scad`: self-contained SCAD with the connector fixed and the other tweak tabs hidden, for *Customize* |
| `.venv/bin/python tools/generate_bin_multi_plate_3mf.py --batch --single-method <method> [--single-generation <g>] --profile-renders export/listings/bin-<key>.scad` | 16 multi-plate 3MF files in `export/3mf/` (depth 40/80 x height 20/40/70/100 x A1 mini/A1, one width per plate on the board grid), each with a rendered `__mw.jpeg` profile image |
| `.venv/bin/python tools/render_listing_images.py <key>` | 7 listing renders (including `render-back_angle.jpg`, the second listing image) in `export/listings/<key>/images/`, plus copies of the photos and infographics, and a contact sheet in listing order in `tmp/listing_<key>/contact.jpg` |

`.venv/bin/python tools/make_infographics.py [--only notch|bottom-types|magnets|corners|walls]` renders variants of `bin.scad` and composes the 1890x1417 listing infographics `images/bin-<topic>.jpg` (title plus a grid of labelled renders; raw renders in `tmp/infographics/`).

Keys: `snaps`, `pegclicks`, `opengrid`, `skadis`, `pegboard`, `multibin`, `multiconnect`, `screws`, `snaps-original`, `pegs-original`, `pushfit`. Use `--batch --dryrun` to list the jobs and `tools/inspect_3mf.py <file>` to check a 3MF. `tools/makerworld_profiles.js` fills in the profile names and descriptions on the MakerWorld draft (see the procedure in the plan). `templates/` holds the Bambu Studio A1 and A1 mini project templates.

## Credits

The mounting geometry is based on Multiboard by Jonathan at Keep Making, Multiconnect by David D, the openGrid snap generator and Andy Levesque's (BlackjackDuck) snap backer generator. See the [Multiboard license](https://www.multiboard.io/license).
