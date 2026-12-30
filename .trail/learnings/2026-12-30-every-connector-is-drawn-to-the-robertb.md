---
title: "Every connector is drawn to the maker's own model, and tests compare the finished bin with it"
author: RobertB
date: 2026-12-30
branch: main
cost: { minutes: 25, tokens: 177133 }
id: l-d3044c51
scope: repo
status: active
src: agent
touches:
  - bin.scad
---

## Decided
The user wants every connector to be exactly the same as the official model, so the shapes are drawn to the makers' own files and tests compare the finished bin with them. A deviation is only allowed when its reason is written down (README, "Connectors and their tests").

- The original MultiBoard snaps follow the *Raised* version of the official blank snaps: that one is made for a part on the front of the board, like a bin.
- The Multiconnect slot locks with the two side ridges of the official v2 "Snap-in" back. The old 1.5 mm dimple came from v1 and did not fit the 1.0 mm recess of a v2 connector.
- The official 25 mm PegClick hook lies upside down in its file. The product photo shows the arm at the bottom, so our orientation is right.

In the code: `tests/test_connectors.py` (MATCHES lists the official file of every connector), `tools/connector_signature.py`, `tools/measure_official_connectors.py`, `mb_original_snap()`, `slotTool()`, `og_stack()`.

## Tried and ruled out
- Community drawings as the reference (snapBackerGenerator, multiboard_base, QuackWorks bins): each one was off somewhere. The original snap was 0.19 mm too deep, the plate thread had pitch 3 instead of 3.125, and a copied offset made the Multiconnect slot 0.12 mm too deep.
- Comparing only volumes: a mirrored or shifted connector can have the same volume. Rays through the mounted connector notice both.
- Joining connector parts from `linear_extrude` and `polyhedron` with shared faces: OpenSCAD rounds 2D outlines, so the mesh is not watertight. Use exact points (`og_hull`, `og_stack`) or let the parts overlap.

## Watch out
- The openGrid 3MF files hold several bodies (core and corners); read all of them, not only the first.
- MultiBuild has the old parts in a separate "Original" library, with a Remixing Files category. Downloads there stopped after about six files, probably a Chrome prompt for multiple downloads.
- Nothing of this has been printed yet.
