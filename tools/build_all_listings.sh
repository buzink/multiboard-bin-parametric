#!/usr/bin/env bash
# Build every file for the 11 MakerWorld listings: the infographics (images/bin-*.jpg, in git),
# listing SCADs, 16 3MF files per listing with profile images (<3mf>__mw.jpeg), and the listing
# renders with contact sheets. The infographics come first: the listing renders copy them.
# export/ and tmp/ are not in git, so rerun this after a model change. Takes about 25 minutes.
#
#   tools/build_all_listings.sh            # all listings
#   tools/build_all_listings.sh opengrid   # one listing (key from tools/make_listing_scad.py)
set -euo pipefail
cd "$(dirname "$0")/.."

PY=.venv/bin/python
if [ ! -x "$PY" ]; then
  python3 -m venv .venv
  .venv/bin/pip install pillow
fi

# key:mounting_system:generation ("-" = no generation)
LISTINGS="
snaps:snaps_multiboard:simplicity
pegclicks:pegs_multiboard:simplicity
opengrid:opengrid_snap:-
skadis:hooks_skadis:-
pegboard:pegs_round:-
multibin:rails_lite_multibin:-
multiconnect:multiconnect:-
screws:screws:-
snaps-original:snaps_multiboard:original
pegs-original:pegs_multiboard:original
pushfit:push_fit_multiboard:original
"

"$PY" tools/make_infographics.py
python3 tools/make_listing_scad.py --all

for line in $LISTINGS; do
  IFS=: read -r key method generation <<< "$line"
  if [ $# -gt 0 ] && [ "$1" != "$key" ]; then continue; fi
  echo "=== $key ($method${generation:+, $generation}) ==="
  args=(--batch --single-method "$method" --profile-renders "export/listings/bin-$key.scad")
  if [ "$generation" != "-" ]; then args+=(--single-generation "$generation"); fi
  "$PY" tools/generate_bin_multi_plate_3mf.py "${args[@]}"
  "$PY" tools/render_listing_images.py "$key"
done
