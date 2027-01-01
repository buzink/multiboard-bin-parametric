# Update of the openGrid listings: snaps that fit

**Done on 2026-12-31**, after the user's test prints of the openGrid and MultiBoard snaps held and the user's yes.
All live listings with these snaps have the new SCAD, print profiles and description:

| Listing | Replaced | State on 2026-12-31 |
|---|---|---|
| 3890012, round, openGrid | SCAD, 16 profiles and their images, 4 gallery images, description | live, SCAD checked |
| 3889985, bins, openGrid | SCAD, 16 profiles and their images, 2 gallery images, description | live, SCAD checked |
| 2726352, round, all sizes | SCAD v8 -> v9 (defaults: MultiBoard snaps, original), 7 original snap profiles, 1 openGrid profile, description | live, SCAD checked |
| 3865510, round, original snaps | SCAD, 16 profiles, support line in the description | live, SCAD checked |
| 3851979, round, Simplicity snaps | SCAD, 16 profiles, support line in the description | live, SCAD checked |
| 3876306, bins, Simplicity snaps | SCAD, 16 profiles with names and images (smallest bin 27 mm), description | live, SCAD checked |
| draft 11417966, bins, original snaps | nothing yet: the slice limit was reached | **to do**, then the user decides about publishing |

**Open since 2027-01-01: support for the upper snap row.** The MultiBoard snap profiles went live with support from the
build plate only, and then the lower snap keeps the support away from the snap above it. The files are rebuilt with support
everywhere; these live profiles must be replaced (the slice limit held on 2027-01-01 at 13:00):

- [ ] 3865510: 4 profiles of 100 mm high
- [ ] 3851979: 4 profiles of 100 mm high
- [ ] 2726352: 2 profiles of 100 mm high with original snaps
- [ ] 3876306: 8 profiles of 70 and 100 mm high
- [ ] draft 11417966: all 16 files (do not publish)

The original MultiBoard snaps have no test print of their own that we know of. The comment on 3890012 has a reply.
The text below is the preparation; its open boxes are settled by the table above.

Reason: a user reported on listing 3890012 (2026-12-29) that the snaps are too big. They were
mounted back to front, too wide, and too high for Lite boards. They now follow the Bare
Directional Snap v2.1 and the Bare Snap of David D.

First test print (2026-12-31): only H, the Directional snap for a standard board, held. The Symmetric and Lite
snaps came out of the board at once. All undersides were bad, with support too; that file was sliced for a Cool
Plate (bed at 35 °C instead of the 55 °C of a Textured PEI Plate), which may be part of the cause. So:

- only snaps for 6.8 mm boards are left; there is no choice of thickness or body in the Customizer;
- the top row has Directional snaps and the rows below have Symmetric snaps, as the user asked and like the
  MultiBoard snaps: a Directional snap in a lower row does not go in when the bin tilts into the board;
- the openGrid profiles have support on, with the default type tree(auto). Support blockers mark the bridges above the
  slots behind the springs (`tools/opengrid_support.py`); without them Bambu Studio warns about unsupported overhangs.

`export/` is not in git; the published files are kept in `tmp/opengrid-before-snap-fix/` of each repo.

| Listing | SCAD | Print profiles | Images that show the snap | Description |
|---|---|---|---|---|
| 3890012, round trays | round tray repo: `export/listings/round_tray-v9-opengrid.scad` | 16: `export/3mf/round_tray-v9-opengrid_snap-*.3mf` with `__mw.jpeg` | `export/listings/opengrid/renders/render-round-2`, `-3`; `images/render-hero`, `render-back` | `doc/listing-opengrid-description.html` |
| 3889985, bins | this repo: `export/listings/bin-opengrid.scad` | 16: `export/3mf/bin-opengrid_snap-*.3mf` with `__mw.jpeg` | `export/listings/opengrid/renders/render-bin-2`, `-3`; the back views in `images/` | `doc/listing-opengrid-description.html` |
| Gridfinity holder (not published) | `export/listings/gridfinity/bin-gridfinity.scad` | 2: `2-holder-opengrid-2x1x6.3mf`, `5-holders-opengrid-all-sizes.3mf` | `renders/render-holder-4` | `export/listings/gridfinity/listing-gridfinity-description.html` |

## Changes a buyer sees

- The smallest bin is 31 mm wide instead of 28 mm (inner width 25 instead of 22), so the 24.8 mm snap keeps
  3 mm on both sides. **The names of the 8 small bin profiles change to "widths 25-162 mm".**
- The round trays with an inner diameter of 101 and 111 mm have one snap per row instead of two, also because of
  the 3 mm rule.
- The other renders show bins that hang on the board, with the snaps out of sight. They did not change.

## Check when uploading

- [ ] The live description of 3890012 says "tray" and has the older *Maximize mounting fittings* text; the
      description in the repo says "bin" and *Number of fittings*. Keep the wording the user wants.
- [ ] Every profile is sliced, also after a reload. MakerWorld has a daily slice limit of about 42.
- [ ] The Customizer shows the snaps complete, and has no openGrid tab any more.
- [ ] The second test print has clean snaps with the automatic support, and the lower row clicks in. Judge the support in the profiles by it.
- [ ] Hang a loaded 100 mm high bin on a board before the upload: Directional snaps on top, Symmetric below.
- [ ] openGrid Lite boards are not supported any more: say so in the reply when someone asks.
- [ ] Render the five images that show the snap again (last column of the table): they show the old Symmetric snap
      in the top row.
- [ ] Reply to the comment on 3890012, after the user has approved the text.

# Old round listing 2726352: replace the OpenSCAD file

Asked by the user on 2026-12-30. [Round trays and bins for MultiBoard (all sizes)](https://makerworld.com/en/models/2726352)
offers `round_tray-v8.scad` (2026-05-22) in the Customizer, with the same openGrid snap that does not fit.

- [ ] Replace `round_tray-v8.scad` by `round_tray-v9.scad` of the round tray repo, after the test print. The listing
      is for original MultiBoard plates: set the defaults of the uploaded file to what the listing shows
      (`mounting_system`, and `multiboard_generation` = original), and check every mounting system in the Customizer.
- [ ] Replace the print profile "OpenGrid Snaps, no notch, height 40mm, 11-141" by
      `export/3mf/round_tray-v9-opengrid_snap-h40_small.3mf`: it has the old snap too.
- [ ] The description links to the Customizer with the file name `round_tray-v8.scad`; update that link.
- [ ] Keep the title: it ranks first for "multiboard round bin".

# Wider smallest bins for MultiBoard snaps and Multiconnect

Prepared on 2026-12-30, **not uploaded**. A bin of one grid unit (25 mm) is too narrow for these fittings with
3 mm on both sides, and came out without a fitting when a listing was built again.

| Listing | Smallest bin | Print profiles | Description |
|---|---|---|---|
| 3876306, Simplicity snaps | 27 mm (was 25) | `export/3mf/bin-snaps_multiboard-d*_small.3mf`; `export/listings/snaps/starter/4-*`, `5-*` | `doc/listing-snaps-description.html` |
| draft 11417966, original snaps | 30 mm (was 25) | `export/3mf/bin-snaps_multiboard-original-d*_small.3mf` | `doc/listing-snaps-original-description.html` |
| draft 11379140, Multiconnect | 27 mm (was 25) | `export/3mf/bin-multiconnect-d*_small.3mf` | `doc/listing-multiconnect-description.html` |

The names of the small profiles change with the inner width: 21-144 mm (27 mm bins) and 24-144 mm (30 mm bin).
The files from before are in `tmp/before-wider-smallest-bin/`.

Multiconnect bins of 50 and 200 mm wide have fewer slots than in the draft, also because of the 3 mm rule.
The published profiles of 3876306 (made on 2026-12-19, before that rule) do have a snap on the 25 mm bin, so that
listing is not broken; this update is not urgent.
