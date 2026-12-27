# SKÅDIS listing renders

Blender scenes for the 10 SKÅDIS listing images: 5 rectangular bins (yellow), 5 round bins (orange).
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
