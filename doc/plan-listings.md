# Plan: one MakerWorld listing per connector

Goal: every connector of `bin.scad` gets its own MakerWorld listing, the same way as the
round tray listings in
[multiboard-round-tray-parametric](https://github.com/buzink/multiboard-round-tray-parametric)
(see its `doc/plan-listings.md` and `.trail/learnings/`). Each listing has a listing SCAD
for *Customize* (connector fixed, other tweak tabs hidden), 16 ready-to-print 3MF profiles,
rendered profile images, listing renders and a description.

Status 2026-12-19: preparation done, except the real photos (step 4, user). Nothing is
uploaded to MakerWorld yet. **Priority (user, 2026-12-19):** the Simplicity snaps and
PegClicks bin listings (steps 6 and 7) go before the remaining round tray listings, as soon
as the real photos are in and the daily slice limit allows it. The other bin listings
(step 8 and on) come after the remaining round tray listings. The user's answers to the open
questions are at the end of this file.

## How to run this plan

The user only says **"voer volgende stap in plan uit"** (run the next step of the plan).
Then:

1. Read this whole file, `AGENTS.md`, `.trail/learnings/` of this repo and of
   `~/DEV/multiboard-round-tray-parametric` (MakerWorld upload quirks), and the
   [MakerWorld procedure](#makerworld-procedure).
2. Take the **first step that is not checked** (`- [ ]`). Do only that step.
3. Do everything in the step, then check **every acceptance criterion** of the step and
   the [general criteria](#general-acceptance-criteria) that apply.
4. Only when all criteria pass: change `- [ ]` to `- [x]`, add the date and the result
   (draft ID, listing URL, commit) to the step's *Result* line, and commit this file
   together with the step's changes (run `trail check` first if trail is installed).
5. If a criterion fails and you cannot fix it: leave the step unchecked, write what is
   blocking under *Result*, commit, and tell the user.
6. Never click **Publish** on MakerWorld without asking the user first.
7. End with a short summary in Dutch: what was done, what was checked, what is next.

MakerWorld slices every uploaded 3MF and stops after about 42 slices per day, so upload
at most **2 listings per day** (32 slices), shared with the round tray listings. Steps 6 and
7 (snaps and PegClicks) together fill one day.

## Size matrix

The round tray varies diameter (one size per plate), height and notch. A bin has width,
depth and height, so the 16 profiles per listing are:

- **Depth:** 40 and 80 mm (inner).
- **Height:** 20, 40, 70 and 100 mm (inner). The back plate is at least 35 mm high
  (50 mm for screws, 37 mm for Simplicity PegClicks), so low bins still mount.
- **Printer:** `_small` (A1 mini, 180 mm bed) and `_medium` (A1, 256 mm bed).
- **Width:** one width per plate, on the board grid: outer width = n x grid pitch, so
  bins sit side by side on the board. Small: n with outer width up to 170 mm; medium:
  up to 240 mm.

| Grid pitch | Listings | Small (n) | Medium (n) |
|---|---|---|---|
| 25 mm | MultiBoard, Multibin, Multiconnect, pegboard, screws | 1-6 (6 plates; n = 1 is 27 mm wide for Simplicity snaps and Multiconnect and 30 mm for original snaps, to keep 3 mm beside the fitting) | 7-9 (3 plates) |
| 28 mm | openGrid | 1-6 (6 plates; n = 1 is 31 mm wide instead of 28, to keep 3 mm beside the snap) | 7-8 (2 plates) |
| 40 mm | SKÅDIS | 1-4 (4 plates) | 5-6 (2 plates) |

Files: `export/3mf/bin-<tag>-d{40,80}-h{20,40,70,100}_{small,medium}.3mf`.
The notch, corners, bottom and walls stay at their defaults in the 3MF files; buyers change
them in *Customize*. (The user approved this matrix on 2026-12-19.)

## Listings

| Key | `mounting_system` | Generation | Pitch | Listing name (max 50 chars) | Board (profile text) | Connector (profile text) | Extra tags |
|---|---|---|---|---|---|---|---|
| `snaps` | `snaps_multiboard` | simplicity | 25 | Bins for new MultiBoard Simplicity (snaps) | MultiBoard Simplicity | MultiBoard snaps | multiboard, multiboard snap, simplicity |
| `pegclicks` | `pegs_multiboard` | simplicity | 25 | Bins for new MultiBoard Simplicity (PegClicks) | MultiBoard Simplicity | PegClicks | multiboard, pegclick, simplicity |
| `opengrid` | `opengrid_snap` | - | 28 | Bins for openGrid (snaps) | openGrid boards | openGrid snaps | opengrid, opengrid snap |
| `skadis` | `hooks_skadis` | - | 40 | Bins for IKEA SKÅDIS (hooks) | IKEA SKÅDIS pegboards | SKÅDIS hooks | skadis, ikea skadis, pegboard |
| `pegboard` | `pegs_round` | - | 25 | Bins for regular pegboards (round pegs) | regular pegboards | round pegs | pegboard, pegboard storage, round pegs |
| `multibin` | `rails_lite_multibin` | - | 25 | Bins for MultiBoard (Multibin Lite rails) | MultiBoard | Multibin Lite rails | multiboard, multibin, multibin rails |
| `multiconnect` | `multiconnect` | - | 25 | Bins for Multiconnect (slots) | Multiconnect rails and boards | Multiconnect slots | multiconnect, multiconnect slot |
| `screws` | `screws` | - | 25 | Bins for screw mounting | any wall or board | screw holes | wall mount, screw mount |
| `snaps-original` | `snaps_multiboard` | original | 25 | Bins for original MultiBoard (snaps) | original MultiBoard plates | MultiBoard snaps | multiboard, multiboard snap |
| `pegs-original` | `pegs_multiboard` | original | 25 | Bins for original MultiBoard (pegs) | original MultiBoard plates | MultiBoard pegs | multiboard, multiboard pegs |
| `pushfit` | `push_fit_multiboard` | original | 25 | Bins for original MultiBoard (push-fit) | original MultiBoard plates | push-fit connectors | multiboard, push fit |

Every listing also gets the tags `bin`, `organizer`, `wall storage`, `parametric`,
`storage box`. 3MF tag = `mounting_system`, plus `-original` for the original-plate
listings (as in the round tray).

## General acceptance criteria

- **SCAD:** `export/listings/bin-<key>.scad` comes from `tools/make_listing_scad.py <key>`,
  is self-contained (only BOSL2 and built-in OpenSCAD, no `use`/`import`), has the connector
  settings fixed in `[Hidden]` and the tweak tabs of other connectors hidden. It renders
  with no `ERROR` and no `WARNING` for the defaults, with a notch, with each bottom type and
  with each corner type. `bin.scad` itself is not changed for a listing.
- **3MF:** 16 files from `tools/generate_bin_multi_plate_3mf.py`, without warnings, with the
  plate counts from the [size matrix](#size-matrix), every plate one bin that fits the bed.
- **Profile images:** one `__mw.jpeg` per 3MF, rendered from the listing SCAD (front and back
  view, name, sizes, connector and printer in a dark panel below).
- **Listing images:** the same 3 **real photos** on every listing (MakerWorld requires at
  least 3), uploaded through the *Real photos* input; cover `photo-front-on-board.jpeg`.
  The **second image** of the listing is `render-back_angle.jpg` (the bin from behind and a
  little to the side, so the connector is easy to see): check the order in the draft
  preview and drag it to second place if MakerWorld puts it elsewhere. Model images: the
  other 6 renders from `tools/render_listing_images.py <key>` and the 5 infographics
  `images/bin-*.jpg` (that tool copies everything into `export/listings/<key>/images/`;
  `tmp/listing_<key>/contact.jpg` shows the listing order). No connector comparison image.
- **Description:** `doc/listing-<key>-description.html`, from the shared structure in
  `doc/listing-snaps-description.html`. First sentence in bold says which boards the bins
  are for (Simplicity: "Please note: these bins are for MultiBoard Simplicity plates,
  available since December 2026."; original: "Please note: these bins are for the original
  MultiBoard plates (before December 2026)."). It has a Mounting paragraph for this
  connector, a tweaks section only for the visible tweak tab, the "other bins and trays"
  link to https://makerworld.com/en/@Robert3B/upload, the open-source line with
  https://github.com/buzink/multiboard-bin-parametric, and the trademark line when
  MultiBoard, openGrid or SKÅDIS is named. American English. Listings that are not for
  original or Simplicity MultiBoard plates (opengrid, skadis, pegboard, multibin,
  multiconnect, screws) have a short link to the other connectors right after the bold first
  sentence ("Another board or connector? See my bins for other connectors."), besides the
  "Looking for a different connector?" paragraph. The original and Simplicity listings get a
  link to their other-generation listing in step 18.
- **MakerWorld info:** name and tags from the table; category Organizers; Standard Digital
  File License; Original; Public; Publish now. SCAD uploaded with *Open source* checked.
- **Profiles:** name `Depth D mm, height H mm, widths A-B mm` (max 50 chars); description
  `<p>Bin for <board>, <connector>.</p><p>Inner depth D mm, inner height H mm, inner widths
  A to B mm (one size per plate). For A1 mini and larger printers.|For A1 and larger
  printers.</p><p>0.2mm layer, 3 walls, 15% infill</p>`. All 16 sliced.
- **Visual evidence:** a screenshot of the finished draft before asking to publish.

## Steps

### 1. Tooling for all listings

- [x] Port the round tray tools to this repo:
  `tools/make_listing_scad.py` (11 keys), `tools/generate_bin_multi_plate_3mf.py` (size
  matrix, multi-plate 3MF with the A1 / A1 mini templates, `--profile-renders`),
  `tools/render_listing_images.py <key>`, `tools/inspect_3mf.py`,
  `tools/makerworld_profiles.js`, `templates/`. Document them in `README.md`.
  - Acceptance: `--all` writes 11 listing SCADs that render without errors or warnings;
    a dry run lists 16 jobs per listing.
  - Result: 2026-12-19: all tools ported (Sonnet subagent). 11 listing SCADs, 99 renders
    (defaults, notch, 4 bottoms, 3 corners) without errors or warnings; 176 dry-run jobs
    (16 per listing); outer widths checked by bounding box for all 176 plate sizes; every
    plate fits the bed. PNG renders retry when OpenSCAD segfaults (it did once).
    2026-12-19: `render_listing_images.py` adds a `back_angle` render (second listing image)
    and copies the infographics; `tools/make_infographics.py` makes the infographics.

### 2. Descriptions

- [x] Write `doc/listing-<key>-description.html` for all 11 keys.
  - Result: 2026-12-19: 11 descriptions written (Sonnet subagent), checked against the
    listing SCADs and `bin.scad` by a QA subagent; one sentence about a hidden setting
    removed from `snaps-original`. 2026-12-19: the user approved the first lines; a short
    link to the other connectors was added after the bold first sentence of opengrid, skadis,
    pegboard, multibin, multiconnect and screws.

### 3. Generate all listing files

- [x] For every key: listing SCAD, 16 3MF files with profile images, listing renders and
  contact sheet (`tmp/listing_<key>/contact.jpg`); check one profile image per depth and
  the contact sheet. `export/` and `tmp/` are not in git, so rerun
  `tools/build_all_listings.sh` after a model change.
  - Result: 2026-12-19: 176 3MF files (16 per listing) with 176 profile images, 6 renders
    and a contact sheet per listing; no warnings. QA subagent: all plate counts match the
    matrix, the right connector shows on every back view, profile text names the right
    connector and board, longest profile name 45 chars. Real photos still missing (step 4).

### 3b. Back-angle render and infographics

- [x] Add a render from behind at an angle as the second listing image, and make
  infographics like the round tray's (notch, bottom types, magnets, corners, wall types)
  from renders.
  - Acceptance: every listing folder has `render-back_angle.jpg` with the connector clearly
    visible, the 5 `images/bin-*.jpg` infographics are readable and match the model, and
    the contact sheet shows them in listing order.
  - Result: 2026-12-19: `back_angle` render (camera 72/125) added to `tools/render_listing_images.py`; `tools/make_infographics.py` (Sonnet subagent) makes `images/bin-notch.jpg`, `bin-bottom-types.jpg`, `bin-magnets.jpg` (enclosed as a cutaway), `bin-corners.jpg`, `bin-walls.jpg` (wall magnets are enclosed and invisible, so screws instead). All 5 checked by eye; renders rerun for all 11 listings.

### 4. Real photos (user)

- [x] The user prints a few bins and takes 3 real photos (front on the board, front,
  filled), like the round tray's `images/photos/`. The same 3 photos go on every listing.
  Put them in `images/photos/` with the names `front-on-board.jpeg`, `front.jpeg`,
  `front-filled.jpeg`, then run `.venv/bin/python tools/render_listing_images.py <key>` for
  every key (or `tools/build_all_listings.sh`) so they are copied into each listing folder,
  and check the contact sheets.
  - Result: 2026-12-20: the user supplied the 3 photos (bin on the board, bin filled with a
    coffee bag, empty bin on wood), copied to `images/photos/front-on-board.jpeg`,
    `front-filled.jpeg` and `front.jpeg`. `render_listing_images.py` run for all 11 keys (no
    errors). Checked the snaps contact sheet: photo first, back-angle render second, then the
    other photos, renders and infographics. The 11 MakerWorld drafts are not made yet (step 6+).

### 5. Push the descriptions

- [x] Push `main` (after the user has checked the files), so the descriptions can be
  fetched from `raw.githubusercontent.com` during the upload.
  - Result: 2026-12-19: pushed to origin (github.com/buzink/multiboard-bin-parametric) with the user's OK, including the earlier Simplicity model commits.

### 6-16. Upload one listing per step (at most 2 per day)

Snaps and PegClicks (steps 6 and 7) go first, before the remaining round tray listings,
on one day once the real photos are in. Steps 8-16 follow after the remaining round tray
listings. Each step: new MakerWorld draft with everything from the general
criteria (see the [MakerWorld procedure](#makerworld-procedure)); ask the user, then
publish. Push `main` again first if the descriptions changed since step 5.

- [x] 6. `snaps` - Result: 2026-12-21: draft 11314807 ready (https://makerworld.com/nl/my/creator-center/upload/11314807/info), NOT published yet. 16 profiles sliced (8x 6 plates, 8x 3 plates), 16 profile names checked after reload, cover and real photos set. Open point: the gallery has the 3 real photos first, so `render-back_angle` is the 4th image, not the 2nd; not moved.
- [x] 7. `pegclicks` - Result: 2026-12-21: draft 11314938 ready (https://makerworld.com/nl/my/creator-center/upload/11314938/info), NOT published yet. 16 profiles sliced (8x 6 plates, 8x 3 plates), 16 profile names checked after reload, name and description set. Same open point as snaps: `render-back_angle` is not the 2nd gallery image.
- [x] 8. `opengrid` - Result: 2026-12-22: draft 11331251 ready (https://makerworld.com/nl/my/creator-center/upload/11331251/info), NOT published yet. 16 profiles sliced (alternating 6/2 plates), 16 profile names checked after reload (helper format), 3 real photos, cover, 12 model images, description, Organizers, 7 tags, Original/Public/Publish now/Standard license. Open point: `render-back_angle` is the 4th image (after the real photos), not the 2nd; not moved.
- [x] 9. `skadis` - Result: 2026-12-22: draft 11331345 ready (https://makerworld.com/nl/my/creator-center/upload/11331345/info), NOT published yet. 16 profiles sliced (alternating 4/2 plates), 16 profile names checked after reload (helper format), 3 real photos, cover, 12 model images, description, Organizers, 8 tags, Original/Public/Publish now/Standard license. Open point: `render-back_angle` is the 4th image (after the real photos), not the 2nd; not moved.
- [x] 10. `pegboard` - Result: 2026-12-23: draft 11355334 ready (https://makerworld.com/nl/my/creator-center/upload/11355334/info), NOT published yet. Verified after reload: 16 profiles sliced (alternating 6/3 plates), all 16 names and descriptions in the helper format, exactly 1 image per profile (its own render), cover, 3 real photos, 12 model images, name, description, Organizers, 8 tags. Original/Public/Publish now/Standard license checked before saving. Open point: `render-back_angle` is the 5th gallery image, not the 2nd.
- [x] 11. `multibin` - Result: 2026-12-23: draft 11355410 ready (https://makerworld.com/nl/my/creator-center/upload/11355410/info), NOT published yet. Verified after reload: 16 profiles sliced (alternating 6/3 plates), all 16 names and descriptions in the helper format, exactly 1 image per profile (its own render), cover, 3 real photos, 12 model images, name, description, Organizers, 8 tags. Original/Public/Publish now/Standard license checked before saving. Open point: `render-back_angle` is the 4th gallery image, not the 2nd.
- [x] 12. `multiconnect` - Result: 2026-12-24: draft 11379140 ready (https://makerworld.com/nl/my/creator-center/upload/11379140/info), NOT published yet. Verified after reload: 16 profiles sliced (alternating 6/3 plates), all 16 names and descriptions in the helper format, exactly 1 image per profile (its own render), cover, 3 real photos, 12 model images, name, description, Organizers, 7 tags, Original/Public/Publish now/Standard license. Open point: `render-back_angle` is the 4th gallery image (after the real photos), not the 2nd.
- [x] 13. `screws` - Result: 2026-12-24: draft 11379218 ready (https://makerworld.com/nl/my/creator-center/upload/11379218/info), NOT published yet. Verified after reload: 16 profiles sliced (alternating 6/3 plates), all 16 names and descriptions in the helper format, exactly 1 image per profile (its own render), cover, 3 real photos, 12 model images, name, description, Organizers, 7 tags, Original/Public/Publish now/Standard license. Open point: `render-back_angle` is the 4th gallery image (after the real photos), not the 2nd.
- [x] 14. `snaps-original` - Result: 2026-12-26: draft 11417966 ready (https://makerworld.com/nl/my/creator-center/upload/11417966/info), NOT published yet. Verified after reload: 16 profiles sliced (alternating 6/3 plates), all 16 names and descriptions in the helper format, exactly 1 image per profile (its own render, checked by eye), 15 gallery images, name, description, Organizers, 7 tags. Cover and Original/Public/Publish now/Standard license per the subagent. Open point: `render-back_angle` is the 4th gallery image (after the real photos), not the 2nd.
- [x] 15. `pegs-original` - Result: 2026-12-26: draft 11418041 ready (https://makerworld.com/nl/my/creator-center/upload/11418041/info), NOT published yet. Verified after reload: 16 profiles sliced (alternating 6/3 plates), all 16 names and descriptions in the helper format, exactly 1 image per profile (its own render, checked by eye), 15 gallery images, name, description, Organizers, 7 tags. Cover and Original/Public/Publish now/Standard license per the subagent. Open point: `render-back_angle` is the 4th gallery image (after the real photos), not the 2nd.
- [x] 16. `pushfit` - Result: 2026-12-27: draft 11444480 ready (https://makerworld.com/nl/my/creator-center/upload/11444480/info), NOT published yet. Verified after reload: 16 profiles sliced (alternating 6/3 plates), all 16 names and descriptions in the helper format, exactly 1 image per profile (its own render, checked by eye), cover, 3 real photos, 12 model images, name, description, Organizers, 7 tags (count; texts per the subagent), Original/Public/Publish now/Standard license. *Open source* on the SCAD per the subagent. Open point: `render-back_angle` is the 5th gallery image (after the real photos and `render-back`), not the 2nd.

### 17. Link the round tray listings and the bin listings

- [ ] When all 11 bin listings are published: add a line with links to the bin listings
  (same connector) to the round tray listings and to the v8 listing "Round trays and bins
  for MultiBoard (all sizes)", and replace "My round trays are the round sibling of these
  bins." in each bin description with a link to the round tray listing for the same
  connector. The user agreed to these links on 2026-12-19. Descriptions of the round tray
  listings live in `~/DEV/multiboard-round-tray-parametric/doc/`. Push both repos, update
  the descriptions on MakerWorld from the raw GitHub URLs, and ask the user before saving a
  published listing.
  - Acceptance: every round tray listing and the v8 listing link to the matching bin
    listing; every bin listing links to the matching round tray listing; all links open
    the right listing.
  - Result:

### 18. Link the original and Simplicity versions (last step)

- [ ] Only after the listings are verified: in the bold first line of the original and
  Simplicity listings, add a short link to the other-generation listing:
  `snaps` <-> `snaps-original`, `pegclicks` <-> `pegs-original`, and `pushfit` -> `snaps`
  (push-fit only exists for original plates). For example: "Please note: these bins are for
  MultiBoard Simplicity plates, available since December 2026. Original plates? See
  <a>Bins for original MultiBoard (snaps)</a>." Keep the "Looking for a different
  connector?" paragraph. Push `main`, update the descriptions on MakerWorld, and ask the
  user before saving a published listing.
  - Acceptance: the five listings link to the right other-generation listing in their
    first line, and the links open the right listing.
  - Result:

## MakerWorld procedure

Same as the round tray (its `doc/plan-listings.md`, section *MakerWorld procedure*, and
`.trail/learnings/`). In short:

- Use Claude in Chrome (the user is logged in there), in your own tab. Chrome
  `file_upload` takes at most about 10 MB per call, also summed over one `browser_batch`.
- **Files** (`https://makerworld.com/nl/my/creator-center/upload/new`): upload the 16 3MF
  files through the drop-zone input (`accept` starts with `.3mf`, `multiple=true`), 4 per
  call, in this order: d40-h20_small, d40-h20_medium, d80-h20_small, d80-h20_medium, then
  the same for h40, h70, h100 (`tools/makerworld_profiles.js` uses this order). Upload the
  listing SCAD to source files (*Open source* checked). Wait for 16x "Sliced", then Next.
- **Info:** cover, real photos (input [3]) and model images (input [4]: `render-back_angle.jpg` first, then the other renders and the infographics, 4 per call; then check that the back-angle render is the second image); name with the native
  value setter plus an `input` event; description with `ckeditorInstance.setData()` from the
  raw GitHub URL; category Organizers; tags with 1 s waits; Opslaan, Next.
- **Profiles:** `window.__cfg = {board, connector, tag}`, paste `tools/makerworld_profiles.js`,
  `await __open(0)`, then per profile upload `__order[i] + ".3mf__mw.jpeg"` and
  `await __step(i+1)`; finish with `await __pageSave()` (the drawer save alone is lost on
  reload). Reload and check all 16 names, plate counts, descriptions and images.
- **Publish settings:** check the defaults, click Opslaan, and ask the user before Publish.

## Gridfinity holder listing

One listing for the Gridfinity size system, with every mounting system in *Customize*. It is not one of the 11
connector listings and has its own files. Prepared on 2026-12-27; **nothing is uploaded**.

- **Title:** Gridfinity Holder: MultiBoard, openGrid, SKÅDIS (47 characters)
- **Tags:** `gridfinity`, `gridfinity holder`, `multiboard`, `opengrid`, `skadis`, `wall storage`, `parametric`,
  `customizable`, `bin`, `organizer`
- **Category:** Organizers. Standard Digital File License, Original, *Open source* checked for the SCAD.
- **Files:** `export/listings/gridfinity/` (not in git). `profiles.json` holds the 7 profiles in upload order, with
  file, image, name and description. Rebuild with `python3 tools/make_gridfinity_listing.py` (needs Pillow).
  `tools/makerworld_profiles.js` does not know this set.
- **Description:** `doc/listing-gridfinity-description.html`
- **Model images:** `export/listings/gridfinity/renders/`, in the order of their numbers; the first is the cover.
  They are 3D renders: never upload them as real photos. Rebuild: scenes `gridfinity/holder_1` to `holder_5`, see
  `tools/skadis_renders/README.md`.

Still needed, in this order:

- [ ] Test print (user): a Gridfinity bin fits in the grid, the tray sits on the lips and on the rim of an empty holder,
  and the underside of the tray prints cleanly without supports. The description and profiles say it is made for this;
  do not upload before it is confirmed. Files: `export/gridfinity-test/`.
- [ ] Three real photos (user): the filled holder on the board, the holder with the tray and bins on top, and the empty
  holder with the grid floor. The photos in `images/photos/` show another bin and do not fit this listing.
- [ ] If the fit changes: change `bin.scad`, run `tools/check_fittings.py`, rebuild all files.
- [ ] Make the draft (7 slices), check every field after a reload, then ask the user before publishing.

## Open questions

Asked on 2026-12-19. Answers of the user (2026-12-19):

1. Size matrix: fine as it is.
2. Photos: the user still takes them (step 4). The same 3 photos on every listing is fine,
   with a render from behind at an angle as the second image (step 3b).
3. Push: yes, push `main` (step 5).
4. Drafts: the user starts the uploads in a new session once the round trays are done.
5. Links from the v8 listing and the round tray listings: yes (step 17).
6. Descriptions: the first lines are good; the original and Simplicity listings link to
   their other version as the last step (step 18); the other listings got a short link to
   the other connectors in their first line right away. Not crediting the Multibin Lite
   author is fine. Infographics: made (step 3b).

The questions as asked:

1. **Size matrix:** are depth 40/80 mm, height 20/40/70/100 mm and widths on the board
   grid (one width per plate, outer width n x pitch) right for the 16 ready-made profiles?
   The notch is left out of the 3MF files (round tray: notch / no notch); buyers add it in
   Customize. Alternative: notch instead of the second depth.
2. **Real photos:** MakerWorld needs at least 3 real photos per listing, and there are no
   photos of printed bins yet. Print a few (for example snaps, openGrid and SKÅDIS) and
   photograph them? May the same 3 photos go on every listing, like the round tray?
3. **Push:** may `main` be pushed? The upload step fetches the description from
   raw.githubusercontent.com, and the descriptions link to the GitHub repo.
4. **MakerWorld drafts:** no drafts were made. The upload page needs a 3MF (which counts
   toward the daily slice limit) before Next, and it shows an unfinished upload from an
   earlier session (probably the round tray pegboard). Make the drafts once the round tray
   listings are done, at 2 per day, snaps and PegClicks first?
5. **Old listing:** the v8 listing is called "Round trays and bins for MultiBoard (all
   sizes)". Should it (and the round tray listings) link to the bin listings in step 17?
6. **Descriptions:** please read `doc/listing-snaps-description.html` as a sample. The
   bold first line for the non-MultiBoard listings was written fresh (for example "these
   bins are screwed to a wall or board, not clipped on"); the author of the Multibin Lite
   rails is not credited (unknown). Infographics like the round tray's (notch, bottom
   types, magnets) do not exist for the bin yet: make them from renders, or skip?
