# Listing renders

Blender scenes for the listing images: per mounting system 5 rectangular bins (yellow) and 5 round bins
(orange). `scenes.py` holds the SKÅDIS scenes, `boards.py` the same ten scenes for every other system.
The bins are the real print models, read from the 3MF files of both repos. The board, contents and
room are modeled. **These are 3D renders, not photos**: use them as model images, never as MakerWorld
real photos. `post.py` writes this in the image metadata.

```sh
B=/Applications/Blender.app/Contents/MacOS/Blender
$B -b --factory-startup -P run.py -- t_ 800 40 bin_1_cover        # preview: prefix, width, samples, scenes
$B -b --factory-startup -P run.py -- f_ 2400 160 bin_1_cover      # final, about 4 minutes per image
$B -b --factory-startup -P overlap.py -- bin_1_cover              # contents that pass through a wall
python3 post.py f_bin_1_cover.png render-bin-1-cover.jpg          # needs Pillow
```

- `hang()` stops with an error when a hook does not meet a slot.
- Board: 5 x 15 mm slots, 40 mm pitch both ways, second grid shifted by 20/20 mm. Checked against
  our own photo of a real board. Board thickness (5 mm) and edge distance are assumptions, so keep
  the board edges out of the picture.
- Raw output goes to `export/listings/skadis/renders-raw/` (not in git).

## Other mounting systems

```sh
PY=<python with numpy, trimesh, manifold3d, shapely, scipy, Pillow>
$PY make_boards.py                                                 # once: board cells and rails -> export/listings/boards/
$B -b --factory-startup -P overlap.py -- snaps/bin_1               # <system>/<bin|round>_<1..5>
$B -b --factory-startup -P run.py -- p_ 800 40 snaps/bin_1         # preview -> export/listings/<system>/renders-raw/
$B -b --factory-startup -P run.py -- f_ 2400 160 snaps/bin_1       # final
$PY finish.py f_ snaps/bin_1                                       # post.py + name + check -> export/listings/<system>/renders/
```

- `systems.py`: one line per system in `SYS` (print file tag, board cell, hole position, colors). `hang2()` measures the
  fittings on the real print model, finds the best position on the board cell and stops when a fitting misses a hole, slot
  or rail, or runs deeper into the board than allowed. Screws: stops when a hole has no seat for the screw head.
- `boards.py`: the scenes with the system as parameter, and `MIXES`: other contents per system.
- `props2.py`: more contents. Loose parts fall with physics once; the pile is kept in `export/listings/piles/`.
- Boards: original MultiBoard from the remixing SCAD, Simplicity from the official plate STL, openGrid from openGrid.scad.
- Assumptions: pegboard 5 mm thick with 6.35 mm holes at 25 mm; Lite rail 0.2 mm clearance and its length; Multiconnect rail
  = the slot without its tolerance; push-fit inserts (13.6 mm octagon hole) in the original board, as in
  `front-on-board.jpeg`; screws 4.5 mm with wall plugs; distance between board and wall. Board edges stay out of the picture.
- Round bins with inner diameters 41, 51, 61 and 71 cannot be shown with screws: the head recess goes through the back wall.

## Gridfinity holder

`gridfinity.py` holds the scenes `gridfinity/holder_1` to `holder_5`, rendered, checked and finished with the same commands.
Run `tools/make_gridfinity_listing.py` first: the holders and trays are read from its print files. The Gridfinity bins are
examples drawn by `gridfinity_bins.scad`; they are not part of the listing.
