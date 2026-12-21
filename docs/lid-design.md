# Lid for the bin: design

`bin.scad` gets an optional lid in a new **Lid** section of the Customizer, off by default. When it is on, the lid renders next to the bin in the same model, upside down so it prints without supports. The lid has a flat **top plate** that follows the bin's outer outline and a thin hollow **skirt** underneath it. The skirt fits inside the cavity with a small **lid clearance** and holds the lid by friction. On low bins, where the back wall rises above the rest of the shell, the top plate stops against that **raised back** instead of covering it. A small flat tab on the front edge gives a thumb something to push against when lifting the lid off. The top plate and the skirt follow every corner type (square, rounded, chamfered, rounded front only) because they reuse the shell's own outline modules.

## Terms

- **lid**: the optional separate part that closes the bin from above. *Avoid:* cover, cap, "deksel" in code.
- **top plate**: the flat part of the lid that rests on the rim and follows the bin's outer outline. *Avoid:* lid top, panel.
- **skirt**: the part under the top plate that goes into the bin's cavity and holds the lid in place. *Avoid:* plug, lip, rim.
- **raised back**: the back wall where it rises above the rest of the shell (`cube_height > height`) on low bins. *Avoid:* back pad, mounting pad.
- **lid clearance**: the gap per side between the skirt and the bin's inner wall, and between the top plate and the raised back. *Avoid:* tolerance, play.

## Why

The user asked to add an option, in its own section and off by default, to make a lid together with the bin. It has to be easy to print and simple at first. The top of the lid should be as wide as the outside of the bin, and the part below it slightly narrower than the inside, so the lid fits without being loose. Low bins have a higher back wall, so the lid cannot go over the rim there: it must butt against that higher wall. The lid must also follow the corner shape (rounded or square).

## Locked decisions

### How the lid stays on: friction fit

**Decision:** the skirt fits the cavity with a small lid clearance, which is a Customizer parameter. Nothing else holds the lid.

| Option | User experience | Technical correctness | Risk | Recurring cost |
|---|---|---|---|---|
| **A. Friction fit with a lid clearance parameter** | **good** | **good** | **mixed** | **good** |
| B. Friction fit plus snap bumps under the rim | good | mixed | poor | good |
| C. Loose drop-in lid with generous clearance | mixed | good | good | good |

A friction fit is the simplest design that matches "fits but not too loose", and the clearance parameter lets each user tune it to their printer. The weakest axis is risk: printers differ, so the default may be too tight or too loose for some users, and the parameter is the fix for that.

- **B lost** because snap bumps need a groove or ledge in every wall type. Honeycomb, perforated and multiboard walls have holes exactly there, and small bumps break off.
- **C lost** because a loose lid rattles and falls off when the bin is moved, which is the opposite of what the user asked for.

### How the lid comes out of the Customizer: next to the bin, upside down

**Decision:** when the lid is on, it renders next to the bin in the same model, upside down (top plate on the bed, skirt pointing up), ready to print in one go.

| Option | User experience | Technical correctness | Risk | Recurring cost |
|---|---|---|---|---|
| **A. Next to the bin, upside down** | **good** | **good** | **mixed** | **good** |
| B. A "part to render" choice (bin, lid, both) | mixed | good | good | good |
| C. Assembled preview, user splits it | poor | poor | poor | good |

The user asked for the lid "together with the bin", and one plate with both parts is what most people want to print. Bambu Studio can still split the two objects. The weakest axis is risk: a large bin plus its lid may not fit a small bed. That is handled by placing the lid along the bin's shorter side (see Routine choices).

- **B lost** because it adds a setting and a second export run for the common case, and the user asked for the lid together with the bin.
- **C lost** because the assembled lid would have to be rotated and split before printing, and it overlaps the bin in the preview.

## Routine choices

- **Skirt shape:** a hollow skirt, a thin ring along the inner walls, not a solid plug or tabs. It touches the walls all round, so it centers the lid and holds it evenly, and the thin ring flexes a little, which makes the friction fit forgiving. The skirt follows the cavity outline minus the lid clearance, including the cavity's own corner radius or chamfer.
- **Skirt open at the back on low bins** (decided after the first build): with a raised back, the skirt is U-shaped, along the front and the sides only, and the side strips stop `lid_skirt_depth` before the raised back. The raised back already keeps the lid from sliding backward, so a back strip added only friction and stiffness, while it kept the lid from tilting: lifting the front by the tab made it pivot at the back, where the strip jammed against the raised back. With the open back the lid hinges: back edge against the raised back first, then press the front down; lift it off by the front. Tall bins keep the closed ring, because nothing else holds the lid there at the back.
- **Lid clearance default:** 0.25 mm per side (`lid_clearance`). 0.15 mm jams on many printers, and the faceted rounded cavity already places the wall up to 0.19 mm off its nominal position, as the notch comment in `bin.scad` notes. 0.4 mm feels loose.
- **Getting the lid off:** a small flat tab on the front edge of the top plate (optional through `lid_tab`, on by default), about 15 x 4 mm, centered, as thick as the top plate. It is part of the first layer, so it needs no support. At that one spot the lid is a few mm deeper than the bin, a deliberate exception to "as wide as the outside".
- **Placement:** the lid goes along the bin's **shorter side** automatically, with a 5 mm gap: in front of the bin when the bin is wider than it is deep, beside it otherwise. It never goes behind the bin, where the mounting hardware sticks out.
- **Lid section settings:** `lid_enabled` (default `false`), `lid_clearance` (default 0.25 mm), top plate thickness (default 2 mm) and skirt depth (default 5 mm). Skirt thickness stays hidden, fixed at 1.6 mm (four 0.4 mm lines). The skirt depth is clamped so it never reaches the bin's floor (at most the inner height minus a small margin).
- **Testing:** add lid cases to `tools/check_fittings.py`: render with the lid on for each corner type, and for one low bin (raised back) and one tall bin (no raised back). Check the lid's bounding box against the bin's sizes: the top plate matches the outer width; its depth matches the outer depth on tall bins and stops at the raised back minus the clearance on low bins; the skirt is smaller than the cavity by the clearance. As AGENTS.md requires, every mounting system must still render without errors or warnings.
- **Documentation:** describe the Lid section in the README now. Mention the lid in the MakerWorld listing descriptions later, as a separate step in `doc/plan-listings.md`, once a lid has been printed and the clearance confirmed.

## Verified facts

Found by reading `bin.scad`, not asked:

- The shell is built in `rectangular_bin()` (`bin.scad:1331`). The main shell is `height` tall (`inner_height + bottom_thickness_safe`). The rear part is `cube_depth = back_wall_thickness` deep, `cube_width` wide (the outer width minus `chamfer_back_inset`) and `cube_height` tall, starting at `cube_x = outer_back_x - cube_depth`.
- `cube_height = max(35, height)`. The minimum is 50 for screws and 37 for Simplicity PegClicks, plus the extra peg spacing for two-peg mounts (`bin.scad:237`). So a raised back exists only when `height < cube_height`. On taller bins the rim is level all round, and the top plate covers the back wall too.
- On low bins the raised back's front face is the cavity's back plane, `inner_cavity_back_x`. The top plate's outline is therefore the shell's outer outline clipped at `inner_cavity_back_x - lid_clearance`. When the back corner radius is larger than the back wall is thick, the clip still follows the shell's corner curve along the side walls.
- The outline modules exist and can be reused: `rounded_box_front_back(size_x, size_y, height, r_front, r_back)` (`bin.scad:2076`) with `corner_radius` and `back_corner_r`, `chamfered_box(...)` (`bin.scad:2059`) with `chamfer_outer_leg`, and a plain `cube` for square corners. The cavity uses `inner_corner_r`, `inner_back_corner_r` and `inner_c`, computed inline in `rectangular_bin()`. The skirt should use the same formulas, so it may be worth pulling them out into top-level values.
- A multiconnect back wall is thicker (`wall_thickness + 2.5`). That is already included in `outer_back_x`, so the top plate outline follows from the same variables.
- The front notch (`notch_enabled`) cuts the front wall down to the floor. The skirt simply spans the gap, so no special case is needed.
- The model renders through a single top-level call, `rectangular_bin();` (`bin.scad:1736`). The mounting hardware is added in top-level `if (mounting_system == ...)` blocks after it. The lid is a separate top-level module call, guarded by `lid_enabled`.

## Risks

- **Fit varies by printer and material.** The 0.25 mm default may jam on over-extruding printers or feel loose on others. The parameter is the fix; confirm with a test print before mentioning the lid in the listings.
- **Faceted rounded outlines.** The cavity is a polygon (`$fn = 48`), so its real wall can sit up to 0.19 mm inside the nominal outline. The skirt must use the same `$fn` and outline modules, so both polygons line up and the clearance stays even.
- **Bed size.** Very large bins plus their lid can exceed the bed even along the shorter side. The user can then split the objects in the slicer.
- **Less grip on low bins.** With the skirt open at the back, only the front and side strips clamp. If lids on low bins turn out too loose, lower `lid_clearance`.
- **check_fittings runtime.** Extra lid renders make the standard check slower than its current minute.

## Deferred

None.

## Open threads

None. Possible later additions, not part of this version: snap bumps, labels or embossing on the top plate, stackable lids, and lids that cover the raised back.
