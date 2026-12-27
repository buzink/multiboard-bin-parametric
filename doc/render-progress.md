# Render progress

Progress of the new listing images (Dec 2026), to continue after an interruption without double work or double uploads.
Scenes and commands: [tools/skadis_renders/README.md](../tools/skadis_renders/README.md). Images: `export/listings/<key>/renders/` in the repo of the shape (not in git).

Steps per listing: `checked` (hang and overlap checks pass) → `rendered` (five final images viewed) → `uploaded` (saved in the edit draft) → `published` → `verified` (public page or reloaded draft).
Before = title, print profiles, gallery images and photos on the public page before the change (27 Dec 2026). The gallery count includes the cover entry.

| Shape | Key | Listing | Title before | Profiles | Gallery | Photos | Step |
|---|---|---|---|---|---|---|---|
| round | snaps | 3851979 | Round bins for new MultiBoard Simplicity (snaps) | 16 | 12 | 3 | - |
| rect | snaps | 3876306 | Bins for new MultiBoard Simplicity (snaps) | 16 | 16 | 3 | - |
| round | pegclicks | 3852154 | Round bins, new MultiBoard Simplicity (PegClicks) | 16 | 12 | 3 | - |
| rect | pegclicks | 3876318 | Bins for new MultiBoard Simplicity (PegClicks) | 16 | 16 | 3 | - |
| round | opengrid | 3890012 | Round trays and bins for openGrid (snaps) | 16 | 12 | 3 | - |
| rect | opengrid | 3889985 | Bins for openGrid (snaps) | 16 | 16 | 3 | - |
| round | pegboard | 3865039 | Round bins for regular pegboards (round pegs) | 16 | 12 | 3 | - |
| rect | pegboard | draft 11355334 | Bins for regular pegboards (round pegs) | draft | draft | 3 | - |
| round | multibin | 3864989 | Round bins for MultiBoard (Multibin Lite rails) | 16 | 12 | 3 | - |
| rect | multibin | draft 11355410 | Bins for MultiBoard (Multibin Lite rails) | draft | draft | 3 | - |
| round | multiconnect | 3865349 | Round bins for Multiconnect (slots) | 16 | 12 | 3 | - |
| rect | multiconnect | draft 11379140 | Bins for Multiconnect (slots) | draft | draft | 3 | - |
| round | screws | 3865354 | Round bins for screw mounting | 16 | 12 | 3 | - |
| rect | screws | draft 11379218 | Bins for screw mounting | draft | draft | 3 | - |
| round | snaps-original | 3865510 | Round bins for original MultiBoard (snaps) | 16 | 12 | 3 | - |
| rect | snaps-original | draft 11417966 | Bins for original MultiBoard (snaps) | draft | draft | 3 | - |
| round | pegs-original | 3874830 | Round bins for original MultiBoard (pegs) | 16 | 12 | 3 | - |
| rect | pegs-original | draft 11418041 | Bins for original MultiBoard (pegs) | draft | draft | 3 | - |
| round | pushfit | 3874827 | Round bins for original MultiBoard (push-fit) | 16 | 12 | 3 | - |
| rect | pushfit | draft 11444480 | Bins for original MultiBoard (push-fit) | draft | draft | 3 | - |
| round | all sizes | 2726352 (draft 11302826) | Round trays and bins for MultiBoard (all sizes) | 20 | 17 | 3 | - |

The draft of 2726352 (20 Dec) has the same title, category, description, images and 20 print profiles as the public page, so publishing it changes nothing but the images. Its gallery is full (16 of 16) and holds no bare renders, so only the cover can change.

## State on 27 Dec 2026, 17:55

- Nothing changed on MakerWorld yet: no upload, save or publish.
- Hang check and overlap check pass for all covers and all `bin_4` scenes. `round_4` and `round_5` have no overlap run yet (only the previews of some were viewed).
- Of the SKÅDIS scenes, `bin_4_grid_fit`, `round_3_mounting`, `round_4_notch` and `round_5_side` were checked. `bin_4_grid_fit` gave 13 false BOARD reports; `overlap.py` was fixed after that and must be run again.
- Final renders (prefix `f_`) run in three background series; finished files are in `export/listings/<key>/renders-raw/`. Check which `f_*.png` exist and render only what is missing.
- Render again: `multibin/bin_4` (its series started before the row alignment was fixed).
- Viewed and finished with `finish.py`: snaps `bin_2`, `bin_3`, `bin_5`, `round_1`, `round_2`, `round_3`; pegclicks `bin_2`, `bin_3`, `bin_5`, `round_2`.
- Next: finish and view the rest, update `listing-improvements.md`, then upload round `snaps` (3851979) completely and verify it live before the others.
- Live round listings hold 11 images, so 5 fit without removals. Live rect listings: remove hero, back_angle, back and tall_front first (local copies exist in `images/`).
- Cover for 2726352: `snaps-original/round_6`.
