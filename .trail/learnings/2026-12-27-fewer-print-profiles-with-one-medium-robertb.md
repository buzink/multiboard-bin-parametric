---
title: "Fewer print profiles with one medium bin first, and test files need real thumbnails to slice"
author: RobertB
date: 2026-12-27
branch: main
id: l-62c9dccb
scope: repo
status: active
src: agent
touches:
  - doc/listing-improvements.md
  - tools/generate_bin_multi_plate_3mf.py
---

## Decided
- Proposed, not yet approved by the user: 5 profiles per listing instead of 16, starting with one single-plate Medium bin. Top listings mostly start with one usable bin; ours started with a 20 mm high bin spread over several plates.
- Pilot on two listings (Simplicity snaps and SKÅDIS hooks) and compare after two weeks. That photos and profiles cause the low downloads is inferred from comparing listings, not proven.
- Keep 3 mm walls until a 2 mm bin has been printed and loaded. 2 mm saves about 30% filament, but its strength is untested.

## Tried and ruled out
- More connector variants of the round bins: they already compete with each other in the same search results.

## Watch out
- Placeholder thumbnails crash Bambu Studio's command line after slicing (libpng CRC error, exit 134). The G-code is still written, so time and weight can be read from it; the sliced 3MF is missing.
- The local listing files were generated before the optional lid was added. Regenerate before uploading. The live files were not checked.
- The live descriptions start with a boost block that is not in the repo; pasting a repo description drops it.

In the code: `doc/listing-improvements.md`; `tools/generate_bin_multi_plate_3mf.py --no-render-thumbnails` causes the crash; `BambuStudio --slice 0 --outputdir <dir> --export-3mf out.3mf <file>`; `export/listings/*.scad` lack `lid_enabled`.
