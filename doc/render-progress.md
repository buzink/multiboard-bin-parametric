# Render progress

Progress of the new listing images (Dec 2026), to continue after an interruption without double work or double uploads.
Scenes and commands: [tools/skadis_renders/README.md](../tools/skadis_renders/README.md). Images: `export/listings/<key>/renders/` in the repo of the shape (not in git).

Steps per listing: `checked` (hang and overlap checks pass) → `rendered` (five final images viewed) → `uploaded` (saved in the edit draft) → `published` → `verified` (public page or reloaded draft).
Before = title, print profiles, gallery images and photos on the public page before the change (27 Dec 2026). The gallery count includes the cover entry.

| Shape | Key | Listing | Title before | Profiles | Gallery | Photos | Step |
|---|---|---|---|---|---|---|---|
| round | snaps | 3851979 | Round bins for new MultiBoard Simplicity (snaps) | 16 | 12 | 3 | verified live 27 Dec 19:46 |
| rect | snaps | 3876306 | Bins for new MultiBoard Simplicity (snaps) | 16 | 16 | 3 | live and verified 27 Dec |
| round | pegclicks | 3852154 | Round bins, new MultiBoard Simplicity (PegClicks) | 16 | 12 | 3 | live and verified 27 Dec |
| rect | pegclicks | 3876318 | Bins for new MultiBoard Simplicity (PegClicks) | 16 | 16 | 3 | live and verified 27 Dec |
| round | opengrid | 3890012 | Round trays and bins for openGrid (snaps) | 16 | 12 | 3 | live and verified 27 Dec |
| rect | opengrid | 3889985 | Bins for openGrid (snaps) | 16 | 16 | 3 | live and verified 27 Dec |
| round | pegboard | 3865039 | Round bins for regular pegboards (round pegs) | 16 | 12 | 3 | live and verified 27 Dec |
| rect | pegboard | draft 11355334 | Bins for regular pegboards (round pegs) | draft | draft | 3 | draft saved and reloaded 27 Dec, not published |
| round | multibin | 3864989 | Round bins for MultiBoard (Multibin Lite rails) | 16 | 12 | 3 | live and verified 27 Dec |
| rect | multibin | draft 11355410 | Bins for MultiBoard (Multibin Lite rails) | draft | draft | 3 | draft saved and reloaded 27 Dec, not published |
| round | multiconnect | 3865349 | Round bins for Multiconnect (slots) | 16 | 12 | 3 | live and verified 27 Dec |
| rect | multiconnect | draft 11379140 | Bins for Multiconnect (slots) | draft | draft | 3 | draft saved and reloaded 27 Dec, not published |
| round | screws | 3865354 | Round bins for screw mounting | 16 | 12 | 3 | live and verified 27 Dec |
| rect | screws | draft 11379218 | Bins for screw mounting | draft | draft | 3 | draft saved and reloaded 27 Dec, not published |
| round | snaps-original | 3865510 | Round bins for original MultiBoard (snaps) | 16 | 12 | 3 | live and verified 27 Dec |
| rect | snaps-original | draft 11417966 | Bins for original MultiBoard (snaps) | draft | draft | 3 | draft saved and reloaded 27 Dec, not published |
| round | pegs-original | 3874830 | Round bins for original MultiBoard (pegs) | 16 | 12 | 3 | live and verified 27 Dec |
| rect | pegs-original | draft 11418041 | Bins for original MultiBoard (pegs) | draft | draft | 3 | draft saved and reloaded 27 Dec, not published |
| round | pushfit | 3874827 | Round bins for original MultiBoard (push-fit) | 16 | 12 | 3 | live and verified 27 Dec |
| rect | pushfit | draft 11444480 | Bins for original MultiBoard (push-fit) | draft | draft | 3 | draft saved and reloaded 27 Dec, not published |
| round | all sizes | 2726352 (draft 11302826) | Round trays and bins for MultiBoard (all sizes) | 20 | 17 | 3 | live and verified 27 Dec (4:3 cover only) |

The draft of 2726352 (20 Dec) has the same title, category, description, images and 20 print profiles as the public page, so publishing it changes nothing but the images. Its gallery is full (16 of 16) and holds no bare renders, so only the cover can change.

## Notes for the upload

- All overlap and hang checks pass, also for the SKÅDIS scenes that were rerun (`bin_4_grid_fit`, `round_3_mounting`, `round_4_notch`, `round_5_side`).
- Live round listings hold 11 images, so 5 fit without removals. Rect listings: remove hero, back_angle, back and tall_front first (local copies exist in `images/`).
- Edit: model page > menu > Bewerken > Bewerken opens `creator-center/upload/<id>/files`; go to `/info` for the images.
- The thumbnails use HTML5 drag and drop; a mouse drag does not move them, `dragstart`, `dragover` and `drop` events do. Several files uploaded at once arrive in random order.
- Cover for 2726352: `snaps-original/round_6`.
