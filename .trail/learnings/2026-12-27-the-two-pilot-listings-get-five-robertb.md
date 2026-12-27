---
title: "The two pilot listings get five print profiles, starting with one medium bin"
author: RobertB
date: 2026-12-27
branch: main
cost: { minutes: 11, tokens: 111585 }
id: l-6a5f6240
scope: repo
status: active
replaces: l-62c9dccb
src: agent
touches:
  - bin.scad
  - tools/check_fittings.py
  - tools/make_listing_scad.py
  - tools/generate_bin_multi_plate_3mf.py
  - tools/makerworld_profiles.js
---

## Decided
- The user approved preparing files for two pilot listings (Simplicity snaps and SKÅDIS hooks) with 5 profiles instead of 16. Uploading and replacing the live profiles is not approved yet. The other listings stay on 16.
- Top listings mostly start with one usable bin; ours started with a 20 mm high bin spread over several plates. That this causes the low downloads is inferred, not proven: compare after two weeks.
- Keep 3 mm walls until a 2 mm bin has been printed and loaded. 2 mm saves about 30% filament.

## Tried and ruled out
- More connector variants of the round bins: they already compete with each other in the same search results.

## Watch out
- Placeholder thumbnails crash Bambu Studio's command line after slicing. The G-code is still written; the sliced 3MF is missing.
- The browser helper for filling in profiles assumes the old set of 16.
- The repo's Python environment points to a removed miniconda. Its packages still work with Homebrew Python 3.14.
- Listing files generated before 2026-12-21 lack the optional lid. The live files were not checked.

In the code: `STARTER_LISTINGS` and `STARTER_SIZES` in `tools/make_listing_scad.py`; `tools/generate_bin_multi_plate_3mf.py --starter <key>`; `--no-render-thumbnails` causes the crash; `tools/makerworld_profiles.js`; `PYTHONPATH=.venv/lib/python3.14/site-packages /opt/homebrew/bin/python3.14`.
