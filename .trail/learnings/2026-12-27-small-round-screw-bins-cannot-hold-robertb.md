---
title: "Small round screw bins cannot hold a screw, so listing images leave them out"
author: RobertB
date: 2026-12-27
branch: main
id: l-8add7234
scope: repo
status: active
src: agent
touches:
  - tools/skadis_renders/systems.py
  - doc/render-progress.md
---

## Decided
Listing images for the round screw bins use only sizes whose back wall has a seat for the screw head. Push-fit bins are shown in octagonal inserts in the original MultiBoard, as in the user's own photo.

## Tried and ruled out
Showing round screw bins with inner diameter 41, 51, 61 or 71 mm: the screw head recess goes right through the back wall (hole about 15 mm instead of 6.2 mm), at every height. Rectangular bins and the other round sizes are fine.

## Watch out
The print files with this fault are in the live listing and are not repaired yet. The push-fit listing text says to push into the holes of the board and does not mention inserts.
A running render keeps the scene code it started with: after a scene change, render again what an older job made.

In the code: tools/skadis_renders/systems.py (screw seat check), boards.py (sizes per system), doc/render-progress.md.
