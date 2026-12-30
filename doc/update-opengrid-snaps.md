# Update of the openGrid listings: snaps that fit

Prepared on 2026-12-30. **Nothing is uploaded yet.** Upload after the test print
(`tmp/opengrid-snap-fit-test/2026-12-31/opengrid-test-print-2026-12-31.3mf` in the round tray repo) clicks and
sits flush, and after the user's yes. Published listings are updated through an edit draft: see
"Replace" in `doc/plan-listings.md` of the round tray repo.

Reason: a user reported on listing 3890012 (2026-12-29) that the snaps are too big. They were
mounted back to front, too wide, and too high for Lite boards. They now follow the bare snaps of
David D.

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
- [ ] The Customizer shows the snaps complete, for Symmetric and Directional, and for 6.8, 4 and 3.4 mm.
- [ ] Support: the profiles have none, and Bambu Studio warns about floating regions. The lower snap tab starts in
      the air about 7 mm above the bed, as in the published files. Compare G (support) and U (no support) of the
      test print. If U is worse, build the openGrid profiles with support (normal, on build plate only) and change
      "without supports" in the Gridfinity description.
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
