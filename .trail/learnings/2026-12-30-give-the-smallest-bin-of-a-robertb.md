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

## Tried and ruled out
Allowing one snap with 1.6 mm beside it on a bin of one cell: the user does not want exceptions to the 3 mm rule.

## Watch out
- The published profiles were exported on 2026-12-19, before the 3 mm rule (2026-12-20). Rebuilding a listing can change the number of fittings; compare with the published files.
- Thin helper layers (0.001 mm) in the snap can give stray faces in the MakerWorld customizer; the sliver check covers the openGrid snap.
