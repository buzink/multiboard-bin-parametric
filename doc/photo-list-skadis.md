# Photo list: SKÅDIS bin listing

Goal: a real cover photo of filled bins that hang on a SKÅDIS board, plus 4 supporting photos.
The current photos show a MultiBoard wall, which is wrong for this listing.

## Print (one color)

Color: yellow PLA Basic. It stands out on the black board and differs from the orange round bins
(`doc/photo-list-skadis.md` in the round bin repo). The five bins use about 550 g.

Files are in `export/listings/skadis/starter/`, the same files as the planned print profiles.

| Bin (inside W x D x H) | File | Plate | Time | Weight | Fill with |
|---|---|---|---|---|---|
| Large, 154 x 80 x 100 mm | `3-bin-hooks_skadis-large.3mf` | 1 | 3h31 | 209 g | spray cans, glue, larger tools |
| 74 x 80 x 70 mm | `4-bin-hooks_skadis-all-widths-d80-h70.3mf` | 2 | 1h54 | 99 g | pens and markers |
| Medium, 114 x 80 x 70 mm | `1-bin-hooks_skadis-medium.3mf` | 1 | 2h19 | 128 g | pliers and screwdrivers |
| 34 x 80 x 70 mm | `4-bin-hooks_skadis-all-widths-d80-h70.3mf` | 1 | 1h25 | 70 g | hex keys, a ruler |
| Small, 74 x 40 x 40 mm | `2-bin-hooks_skadis-small.3mf` | 1 | 0h59 | 44 g | screws or paper clips |

Total 10h08, sliced on 2026-12-27 with the settings in the files. In a hurry: print only the
bottom row (Medium, 34 mm and Small: 4h43, 242 g).

Print the Small bin first and check that the hooks fit before printing the rest.

## Hang

- Top row: Large, then 74 mm, with a gap of 20 mm. At that gap both use the same slot columns.
  The bottom of the 74 mm bin then hangs 10 mm lower than the Large bin.
- Bottom row: Medium, 34 mm, Small, without gaps. Together they are 240 mm wide and their
  bottoms line up. This shows that the bins follow the 40 mm grid. If they bind, move one bin
  40 mm to the side.
- Leave room above the bottom row, so its contents stay visible.
- Wipe the board and the bins. Remove cables, other hooks and other brands from the frame.

## Photos

Landscape 4:3, 2x zoom, daylight from the side, no flash.

1. **Cover:** the whole group, filled, slightly from above so the contents are visible. Fill
   about 80% of the frame. It must still be readable at thumbnail size.
2. **Hooks:** the back of the empty Medium bin in the hand, with the board behind it.
3. **Mounting:** a bin just above the slots, about to drop in.
4. **Grid fit:** the bottom row straight from the front, edge to edge.
5. **Sizes:** Small, Medium and Large next to each other, empty. These are the first 3 profiles.

Take 3 shots of each. Yellow burns out easily: lower the exposure a little if the walls lose
detail. Do not use Apple Clean Up or other AI edits; cropping and light are fine.

## Check before use

- [ ] Board slots are visible, so it is clearly SKÅDIS.
- [ ] All bins are level and sharp, and no contents hide a bin.
- [ ] No faces, addresses or labels with personal details in view.
- [ ] Location data removed on export.

## Renders

Until real photos exist, `export/listings/skadis/renders/` has a 3D render of each shot (made with
`tools/skadis_renders/`). Renders are model images, not real photos.
