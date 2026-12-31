---
title: "Give the smallest bin of a listing a bigger width when its fitting does not fit, no exception to the 3 mm rule"
author: RobertB
date: 2026-12-30
branch: main
id: l-9dd258f0
scope: repo
status: active
replaces: l-8523021c
src: agent
touches:
  - doc/listing-multiconnect-description.html
  - doc/listing-snaps-description.html
  - doc/listing-snaps-original-description.html
  - doc/plan-listings.md
  - doc/update-opengrid-snaps.md
  - tools/check_fittings.py
  - tools/generate_bin_multi_plate_3mf.py
---

## Decided
A ready-made bin of one grid unit that is too narrow for its fitting plus 3 mm on both sides gets a bigger outer width: openGrid 31 mm, MultiBoard Simplicity snaps 27 mm, original MultiBoard snaps 29 mm, Multiconnect 27 mm. The user chose a bigger bin over an exception to the 3 mm rule.

In the code: `MIN_OUTER_WIDTH` in tools/generate_bin_multi_plate_3mf.py. tools/check_fittings.py fails when the smallest ready-made bin of a listing has no fitting.
The test print has support under the snaps, plus one identical tray without support, to find out whether the print profiles need it. Until that print is judged, the MakerWorld profiles stay without support.

In the code: normal(auto) support with `support_on_build_plate_only=1`; the open items are in doc/update-opengrid-snaps.md.
Every openGrid print file has a support blocker on the 12 mm bridge above each 0.6 mm slot behind a spring. The user got "Unsupported overhangs were detected" in the app. The bridge rests on both sides and prints without support, and support inside the slot could never be removed. With the blockers the warning is gone and the support below the snaps is the same.

In the code: `add_support_blockers()` in tools/opengrid_support.py, the same file in the round tray repo; the generators call it.

## Tried and ruled out
Allowing one snap with 1.6 mm beside it on a bin of one cell: the user does not want exceptions to the 3 mm rule.
- Printing the test plate without support: Bambu Studio warns about floating regions. The lower snap tab starts about 7 mm above the bed with nothing below it (9 mm2), then 85 mm2 of the snap sticks out over air. The published snaps had about the same (10 and 92 mm2).
- Automatic arranging with support on: the support of one tray ran into the next one and slicing failed with a G-code conflict. Place the trays further apart by hand.
- "Don't support bridges": no difference, the roof of the slot slopes.
- "Support critical regions only": no warning, but the outer end of the snap gets no support.
- Normal support from the part: no warning, because it fills the slots.

## Watch out
- The published profiles were exported on 2026-12-19, before the 3 mm rule (2026-12-20). Rebuilding a listing can change the number of fittings; compare with the published files.
- Thin helper layers (0.001 mm) in the snap can give stray faces in the MakerWorld customizer; the sliver check covers the openGrid snap.
Support from the bed only keeps the 0.6 mm slots behind the springs free; support inside them could not be removed. The slicer command line does not report the floating regions, only the app does, so slice in the app before calling a plate ready.
- The slicer command line does show this warning with `--debug 5`: search the log for `warn_uncovered_overhangs`, it gives height and area.
