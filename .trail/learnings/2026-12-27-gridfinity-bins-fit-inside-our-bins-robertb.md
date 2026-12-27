---
title: "Gridfinity bins fit inside our bins, so a second layer stands on their lips instead of on a lip of our own"
author: RobertB
date: 2026-12-27
branch: main
cost: { minutes: 1, tokens: 3326 }
id: l-84e3b48a
scope: repo
status: active
src: agent
touches:
  - bin.scad
  - tools/check_fittings.py
---

## Decided
- Gridfinity is a second size system next to millimeters; millimeters stay the default and gave identical print files in four compared settings.
- The inside is exactly 42 mm per unit and 7 mm per height unit. Full-height bins then end level with the rim and their stacking lips stick out, so more bins stack on top without an extra part.
- The user chose the full version: flat or grid floor, plus a tray lid with a grid on top.
- The tray has half-unit feet: they stand on any mix of whole and half bins, rest on the rim of an empty bin, and are drawn to print without supports.

## Tried and ruled out
- A stacking lip on our own rim: it reaches 2.6 mm inward and would stop bins from going in.
- A grid on top of the existing flat lid: it prints upside down, and its skirt has no room next to full bins.

## Watch out
- Fit was tested with drawn bins from the community specification, not with a print yet.
- A half unit wide bin has no room for an openGrid snap.
- Wide corner radii and chamfers are limited in this mode, because they would cut into the bins.

In the code: size_system, gridfinity_floor, lid_type and gridfinity_tray in bin.scad; part 5 of tools/check_fittings.py.
