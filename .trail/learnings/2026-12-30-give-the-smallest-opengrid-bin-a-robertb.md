---
title: "Give the smallest openGrid bin a bigger width, no exception to the 3 mm rule"
author: RobertB
date: 2026-12-30
branch: main
id: l-8523021c
scope: repo
status: active
src: agent
touches:
  - bin.scad
  - doc/listing-gridfinity-description.html
  - doc/listing-opengrid-description.html
  - doc/plan-listings.md
  - tools/check_fittings.py
  - tools/generate_bin_multi_plate_3mf.py
  - tools/skadis_renders/boards.py
  - tools/skadis_renders/systems.py
---

## Decided
The smallest ready-made openGrid bin is 31 mm wide instead of one grid cell (28 mm). A snap of 24.8 mm with 3 mm on both sides needs 30.8 mm; with 28 mm the bin came out without a snap. The user chose a bigger bin over an exception to the 3 mm rule.

In the code: `MIN_OUTER_WIDTH` in tools/generate_bin_multi_plate_3mf.py.

## Tried and ruled out
Allowing one snap with 1.6 mm beside it on a bin of one cell: the user does not want exceptions to the 3 mm rule.

## Watch out
- The published profiles were exported on 2026-12-19, before the 3 mm rule (2026-12-20). Rebuilding a listing can therefore change the number of fittings; compare with the published files. A MultiBoard snaps bin of 25 mm has the same problem and is not changed yet.
- Thin helper layers (0.001 mm) in the snap can give stray faces in the MakerWorld customizer; the sliver check covers the openGrid snap.
