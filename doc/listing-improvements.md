# Proposal: better MakerWorld listings

Date: 2026-12-27. Status: **nothing changed on MakerWorld**. The user approved preparing
the two pilot listings (2026-12-27); their files are ready, see below. The rest is a proposal. Covers the 11 bin listings
(this repo) and the 11 round listings (`multiboard-round-tray-parametric`).

## Pilot first

Change two live listings, then compare after two weeks: **MultiBoard Simplicity snaps**
([3876306](https://makerworld.com/en/models/3876306)) and **IKEA SKÅDIS hooks**
([3889987](https://makerworld.com/en/models/3889987)). Baseline on 2026-12-27:

| Listing | Downloads | Prints | Likes | Saves |
|---|---|---|---|---|
| Bins, MultiBoard Simplicity (snaps) | 2 | 1 | 2 | 10 |
| Bins, IKEA SKÅDIS (hooks) | 0 | 0 | 0 | 1 |

### Pilot files

`export/listings/{snaps,skadis}/starter/` (not in git) holds the 5 3MF files in upload order, their
images, names and descriptions (`profiles.json`), the listing SCAD, the description and the title and tags.
Rebuild with:

```sh
python3 tools/make_listing_scad.py skadis
python3 tools/generate_bin_multi_plate_3mf.py --starter skadis
```

`tools/makerworld_profiles.js` only knows the old set of 16; do not use it for these 5 profiles.
Still needed: new photos, and the user's OK before replacing the live profiles.

## Print profiles

Replace the 16 profiles of a bin listing with 5, in this order. The first one is the default.

1. **Medium**, one plate
2. **Small**, one plate
3. **Large**, one plate
4. All widths, depth 80 mm, height 70 mm (existing `d80-h70_small` file)
5. All widths, depth 40 mm, height 40 mm (existing `d40-h40_small` file)

Profile name: `Medium bin, 94 x 80 x 70 mm inside`. Outer widths stay on the board grid.

| Pitch | Small (inside W x D x H) | Medium | Large |
|---|---|---|---|
| 25 mm | 69 x 40 x 40 mm | 94 x 80 x 70 mm | 144 x 80 x 100 mm |
| 28 mm | 78 x 40 x 40 mm | 106 x 80 x 70 mm | 134 x 80 x 100 mm |
| 40 mm | 74 x 40 x 40 mm | 114 x 80 x 70 mm | 154 x 80 x 100 mm |

Sliced locally with Bambu Studio for the A1 mini, PLA, 0.2 mm layers, 3 wall loops, 15% infill, no supports:

| Bin | 3 mm walls and bottom (now) | 2 mm walls and bottom |
|---|---|---|
| SKÅDIS Small | 0 h 59 min, 44 g | 0 h 48 min, 31 g |
| SKÅDIS Medium | 2 h 19 min, 128 g | 1 h 51 min, 91 g |
| SKÅDIS Large | 3 h 31 min, 209 g | 2 h 45 min, 146 g |
| Simplicity snaps Small | 1 h 02 min, 44 g | 0 h 53 min, 31 g |
| Simplicity snaps Medium | 2 h 17 min, 116 g | 1 h 54 min, 82 g |
| Simplicity snaps Large | 3 h 43 min, 203 g | 3 h 02 min, 143 g |
| Original snaps Medium | 2 h 17 min, 115 g | not measured |
| openGrid snaps Medium | 2 h 31 min, 127 g | not measured |

The current first profile takes 4.6 h (snaps) or 3.5 h (SKÅDIS) for all its plates. 2 mm saves about 30% filament, but its strength
is **not tested**: print one Medium bin and load it before using 2 mm in a profile. Until then: 3 mm.

Round listings: same idea, height 40 mm, no notch. Measured on SKÅDIS: Small 61 mm (0 h 55 min,
39 g), **Medium 101 mm** (1 h 31 min, 72 g, default), Large 141 mm (2 h 10 min, 111 g), then the
full range at 20 mm and 100 mm height.

## Customizer defaults

*Customize* now opens on 200 x 40 x 35 mm (bins). Open on the Medium size of the board instead,
so the first preview matches the first profile. Set this per listing in `make_listing_scad.py`.

## Lid

`bin.scad` and `round_tray-v9.scad` have an optional lid, but the local listing SCADs do not
(generated before the lid was added). The live files were not checked. Regenerate them with the
next update. Do not advertise the lid until the raised-back version has been test printed.

## Photos (user)

The cover matters most and needs new photos. Per board: 4 to 6 bins in one bright color, filled,
on the matching board. The SKÅDIS and openGrid listings now show a MultiBoard wall.
What to print, hang and photograph for SKÅDIS: `doc/photo-list-skadis.md`.

## Rest of the description

Replace everything above "Print profiles" with the intro below, and rewrite the "Print profiles"
list to match the 5 profiles. Keep Mounting, Customize and Feedback. Move the live "Boost Me"
block to the end; it is not in the repo files, so pasting a repo file would drop it.

Tags are in order of importance, 10 at most (the limit noted in the round listing plan).

## Old round listing (2726352)

**Images (renders):** only the 4:3 cover was replaced, with `export/listings/snaps-original/renders/render-round-6-cover-all-sizes.jpg` of the round repo. The gallery is full (16 of 16) without plain renders, so nothing was added or removed. The 3:4 app cover is still the real photo. Status: live and verified 27 Dec.

Keep the title: it ranks first for "multiboard round bin". Only replace the tags (`paramatric` is a
typo): `multiboard`, `multiboard bin`, `round bin`, `round tray`, `parametric`, `customizable`,
`pegboard`, `skadis`, `opengrid`, `organizer`.

## Order for the bin drafts

Apply these texts and profiles before publishing. Suggested order: `snaps-original`, `multibin`,
`pegboard`, `multiconnect`, `pegs-original`, `pushfit`, `screws`.

## Bin listings

### bin: `snaps` (live)

**Images (renders):** the 5 `render-*` files in `export/listings/snaps/renders/`. 3D renders: add them as *Model images*, never as *Real photos*. The group image goes right behind the real photos and is also the cover. They replace 4 plain renders: hero, back angle, back and tall front. Status (3876306): live and verified 27 Dec.

**Title:** MultiBoard Simplicity Bins – Parametric, Snap-On

**Tags:** `multiboard`, `multiboard simplicity`, `multiboard bin`, `simplicity`, `multiboard snap`, `parametric`, `customizable`, `tool storage`, `parts bin`, `organizer`

```html
<p><strong>Open storage bins for MultiBoard Simplicity, in exactly the size you need.</strong> For screws, tools, pens, paint or cables. Print the ready-made Medium bin, or click <i>Customize</i> to set your own width, depth and height.</p>
<p><strong>Fits MultiBoard Simplicity plates (December 2026 and later). For older plates, use my bins for the original MultiBoard.</strong></p>
<ul>
    <li><strong>Small</strong>: 69 x 40 x 40 mm inside</li>
    <li><strong>Medium</strong>: 94 x 80 x 70 mm inside</li>
    <li><strong>Large</strong>: 144 x 80 x 100 mm inside</li>
    <li><strong>Custom</strong>: any size, with solid, honeycomb or perforated walls and bottom</li>
</ul>
<p>Other board or connector? See <a target="_blank" rel="noopener noreferrer ugc" href="https://makerworld.com/en/@Robert3B/upload">all my bins</a>.</p>
```

### bin: `pegclicks` (live)

**Images (renders):** the 5 `render-*` files in `export/listings/pegclicks/renders/`. 3D renders: add them as *Model images*, never as *Real photos*. The group image goes right behind the real photos and is also the cover. They replace 4 plain renders: hero, back angle, back and tall front. Status (3876318): live and verified 27 Dec.

**Title:** MultiBoard Simplicity Bins – Parametric, PegClick

**Tags:** `multiboard`, `multiboard simplicity`, `multiboard bin`, `simplicity`, `pegclick`, `parametric`, `customizable`, `tool storage`, `parts bin`, `organizer`

```html
<p><strong>Open storage bins for MultiBoard Simplicity, in exactly the size you need.</strong> For screws, tools, pens, paint or cables. Print the ready-made Medium bin, or click <i>Customize</i> to set your own width, depth and height.</p>
<p><strong>Fits MultiBoard Simplicity plates (December 2026 and later). For older plates, use my bins for the original MultiBoard.</strong></p>
<ul>
    <li><strong>Small</strong>: 69 x 40 x 40 mm inside</li>
    <li><strong>Medium</strong>: 94 x 80 x 70 mm inside</li>
    <li><strong>Large</strong>: 144 x 80 x 100 mm inside</li>
    <li><strong>Custom</strong>: any size, with solid, honeycomb or perforated walls and bottom</li>
</ul>
<p>Other board or connector? See <a target="_blank" rel="noopener noreferrer ugc" href="https://makerworld.com/en/@Robert3B/upload">all my bins</a>.</p>
```

### bin: `opengrid` (live)

**Images (renders):** the 5 `render-*` files in `export/listings/opengrid/renders/`. 3D renders: add them as *Model images*, never as *Real photos*. The group image goes right behind the real photos and is also the cover. They replace 4 plain renders: hero, back angle, back and tall front. Status (3889985): live and verified 27 Dec.

**Title:** openGrid Bins – Parametric, Custom Size, Snap-On

**Tags:** `opengrid`, `opengrid bin`, `opengrid snap`, `parametric`, `customizable`, `tool storage`, `parts bin`, `organizer`, `wall storage`

```html
<p><strong>Open storage bins for openGrid, in exactly the size you need.</strong> For screws, tools, pens, paint or cables. Print the ready-made Medium bin, or click <i>Customize</i> to set your own width, depth and height.</p>
<p><strong>Fits openGrid boards.</strong></p>
<ul>
    <li><strong>Small</strong>: 78 x 40 x 40 mm inside</li>
    <li><strong>Medium</strong>: 106 x 80 x 70 mm inside</li>
    <li><strong>Large</strong>: 134 x 80 x 100 mm inside</li>
    <li><strong>Custom</strong>: any size, with solid, honeycomb or perforated walls and bottom</li>
</ul>
<p>Other board or connector? See <a target="_blank" rel="noopener noreferrer ugc" href="https://makerworld.com/en/@Robert3B/upload">all my bins</a>.</p>
```

### bin: `skadis` (live)

**Title:** IKEA SKÅDIS Bins – Parametric, Custom Size

**Images:** the 5 files in `export/listings/skadis/renders/`. 3D renders: add them as *Model images*, never as *Real photos*. The group image is also the cover (the user's choice; MakerWorld advises a real photo there). Status 2026-12-27: submitted for model 3889987 (16/16). They replaced 4 plain renders: hero, back angle, back and tall front.

**Tags:** `skadis`, `ikea skadis`, `skadis bin`, `skadis accessories`, `pegboard`, `parametric`, `customizable`, `tool storage`, `parts bin`, `organizer`

```html
<p><strong>Open storage bins for IKEA SKÅDIS, in exactly the size you need.</strong> For screws, tools, pens, paint or cables. Print the ready-made Medium bin, or click <i>Customize</i> to set your own width, depth and height.</p>
<p><strong>Fits IKEA SKÅDIS pegboards.</strong></p>
<ul>
    <li><strong>Small</strong>: 74 x 40 x 40 mm inside</li>
    <li><strong>Medium</strong>: 114 x 80 x 70 mm inside</li>
    <li><strong>Large</strong>: 154 x 80 x 100 mm inside</li>
    <li><strong>Custom</strong>: any size, with solid, honeycomb or perforated walls and bottom</li>
</ul>
<p>Other board or connector? See <a target="_blank" rel="noopener noreferrer ugc" href="https://makerworld.com/en/@Robert3B/upload">all my bins</a>.</p>
```

### bin: `pegboard` (draft)

**Images (renders):** the 5 `render-*` files in `export/listings/pegboard/renders/`. 3D renders: add them as *Model images*, never as *Real photos*. The group image goes right behind the real photos and is also the cover. They replace 4 plain renders: hero, back angle, back and tall front. Status (draft 11355334): draft saved and reloaded 27 Dec, not published.

**Title:** Pegboard Bins – Parametric Storage, Round Pegs

**Tags:** `pegboard`, `pegboard bin`, `pegboard storage`, `round pegs`, `parametric`, `customizable`, `tool storage`, `parts bin`, `organizer`, `wall storage`

```html
<p><strong>Open storage bins for regular pegboards, in exactly the size you need.</strong> For screws, tools, pens, paint or cables. Print the ready-made Medium bin, or click <i>Customize</i> to set your own width, depth and height.</p>
<p><strong>Fits regular pegboards with round holes.</strong></p>
<ul>
    <li><strong>Small</strong>: 69 x 40 x 40 mm inside</li>
    <li><strong>Medium</strong>: 94 x 80 x 70 mm inside</li>
    <li><strong>Large</strong>: 144 x 80 x 100 mm inside</li>
    <li><strong>Custom</strong>: any size, with solid, honeycomb or perforated walls and bottom</li>
</ul>
<p>Other board or connector? See <a target="_blank" rel="noopener noreferrer ugc" href="https://makerworld.com/en/@Robert3B/upload">all my bins</a>.</p>
```

### bin: `multibin` (draft)

**Images (renders):** the 5 `render-*` files in `export/listings/multibin/renders/`. 3D renders: add them as *Model images*, never as *Real photos*. The group image goes right behind the real photos and is also the cover. They replace 4 plain renders: hero, back angle, back and tall front. Status (draft 11355410): draft saved and reloaded 27 Dec, not published.

**Title:** MultiBoard Bins – Parametric, Multibin Lite Rails

**Tags:** `multiboard`, `multiboard bin`, `multibin`, `multibin rails`, `parametric`, `customizable`, `tool storage`, `parts bin`, `organizer`, `wall storage`

```html
<p><strong>Open storage bins for MultiBoard, in exactly the size you need.</strong> For screws, tools, pens, paint or cables. Print the ready-made Medium bin, or click <i>Customize</i> to set your own width, depth and height.</p>
<p><strong>Slides onto Multibin Lite rails.</strong></p>
<ul>
    <li><strong>Small</strong>: 69 x 40 x 40 mm inside</li>
    <li><strong>Medium</strong>: 94 x 80 x 70 mm inside</li>
    <li><strong>Large</strong>: 144 x 80 x 100 mm inside</li>
    <li><strong>Custom</strong>: any size, with solid, honeycomb or perforated walls and bottom</li>
</ul>
<p>Other board or connector? See <a target="_blank" rel="noopener noreferrer ugc" href="https://makerworld.com/en/@Robert3B/upload">all my bins</a>.</p>
```

### bin: `multiconnect` (draft)

**Images (renders):** the 5 `render-*` files in `export/listings/multiconnect/renders/`. 3D renders: add them as *Model images*, never as *Real photos*. The group image goes right behind the real photos and is also the cover. They replace 4 plain renders: hero, back angle, back and tall front. Status (draft 11379140): draft saved and reloaded 27 Dec, not published.

**Title:** Multiconnect Bins – Parametric, Custom Size

**Tags:** `multiconnect`, `multiconnect bin`, `multiconnect slot`, `multiboard`, `parametric`, `customizable`, `tool storage`, `parts bin`, `organizer`, `wall storage`

```html
<p><strong>Open storage bins for Multiconnect, in exactly the size you need.</strong> For screws, tools, pens, paint or cables. Print the ready-made Medium bin, or click <i>Customize</i> to set your own width, depth and height.</p>
<p><strong>Fits Multiconnect rails and boards.</strong></p>
<ul>
    <li><strong>Small</strong>: 69 x 40 x 40 mm inside</li>
    <li><strong>Medium</strong>: 94 x 80 x 70 mm inside</li>
    <li><strong>Large</strong>: 144 x 80 x 100 mm inside</li>
    <li><strong>Custom</strong>: any size, with solid, honeycomb or perforated walls and bottom</li>
</ul>
<p>Other board or connector? See <a target="_blank" rel="noopener noreferrer ugc" href="https://makerworld.com/en/@Robert3B/upload">all my bins</a>.</p>
```

### bin: `screws` (draft)

**Images (renders):** the 5 `render-*` files in `export/listings/screws/renders/`. 3D renders: add them as *Model images*, never as *Real photos*. The group image goes right behind the real photos and is also the cover. They replace 4 plain renders: hero, back angle, back and tall front. Status (draft 11379218): draft saved and reloaded 27 Dec, not published.

**Title:** Wall-Mounted Bins – Parametric, Screw Mount

**Tags:** `wall mount`, `screw mount`, `wall bin`, `parametric`, `customizable`, `tool storage`, `parts bin`, `organizer`, `wall storage`

```html
<p><strong>Open storage bins that screw to any wall or board, in exactly the size you need.</strong> For screws, tools, pens, paint or cables. Print the ready-made Medium bin, or click <i>Customize</i> to set your own width, depth and height.</p>
<p><strong>Mounts with screws on any wall or board.</strong></p>
<ul>
    <li><strong>Small</strong>: 69 x 40 x 40 mm inside</li>
    <li><strong>Medium</strong>: 94 x 80 x 70 mm inside</li>
    <li><strong>Large</strong>: 144 x 80 x 100 mm inside</li>
    <li><strong>Custom</strong>: any size, with solid, honeycomb or perforated walls and bottom</li>
</ul>
<p>Other board or connector? See <a target="_blank" rel="noopener noreferrer ugc" href="https://makerworld.com/en/@Robert3B/upload">all my bins</a>.</p>
```

### bin: `snaps-original` (draft)

**Images (renders):** the 5 `render-*` files in `export/listings/snaps-original/renders/`. 3D renders: add them as *Model images*, never as *Real photos*. The group image goes right behind the real photos and is also the cover. They replace 4 plain renders: hero, back angle, back and tall front. Status (draft 11417966): draft saved and reloaded 27 Dec, not published.

**Title:** MultiBoard Bins (Original) – Parametric, Snap-On

**Tags:** `multiboard`, `multiboard bin`, `multiboard snap`, `multiboard accessories`, `parametric`, `customizable`, `tool storage`, `parts bin`, `organizer`, `wall storage`

```html
<p><strong>Open storage bins for the original MultiBoard, in exactly the size you need.</strong> For screws, tools, pens, paint or cables. Print the ready-made Medium bin, or click <i>Customize</i> to set your own width, depth and height.</p>
<p><strong>Fits the original MultiBoard plates (before December 2026). For the newer plates, use my MultiBoard Simplicity bins.</strong></p>
<ul>
    <li><strong>Small</strong>: 69 x 40 x 40 mm inside</li>
    <li><strong>Medium</strong>: 94 x 80 x 70 mm inside</li>
    <li><strong>Large</strong>: 144 x 80 x 100 mm inside</li>
    <li><strong>Custom</strong>: any size, with solid, honeycomb or perforated walls and bottom</li>
</ul>
<p>Other board or connector? See <a target="_blank" rel="noopener noreferrer ugc" href="https://makerworld.com/en/@Robert3B/upload">all my bins</a>.</p>
```

### bin: `pegs-original` (draft)

**Images (renders):** the 5 `render-*` files in `export/listings/pegs-original/renders/`. 3D renders: add them as *Model images*, never as *Real photos*. The group image goes right behind the real photos and is also the cover. They replace 4 plain renders: hero, back angle, back and tall front. Status (draft 11418041): draft saved and reloaded 27 Dec, not published.

**Title:** MultiBoard Bins (Original) – Parametric, Pegs

**Tags:** `multiboard`, `multiboard bin`, `multiboard pegs`, `multiboard accessories`, `parametric`, `customizable`, `tool storage`, `parts bin`, `organizer`, `wall storage`

```html
<p><strong>Open storage bins for the original MultiBoard, in exactly the size you need.</strong> For screws, tools, pens, paint or cables. Print the ready-made Medium bin, or click <i>Customize</i> to set your own width, depth and height.</p>
<p><strong>Fits the original MultiBoard plates (before December 2026). For the newer plates, use my MultiBoard Simplicity bins.</strong></p>
<ul>
    <li><strong>Small</strong>: 69 x 40 x 40 mm inside</li>
    <li><strong>Medium</strong>: 94 x 80 x 70 mm inside</li>
    <li><strong>Large</strong>: 144 x 80 x 100 mm inside</li>
    <li><strong>Custom</strong>: any size, with solid, honeycomb or perforated walls and bottom</li>
</ul>
<p>Other board or connector? See <a target="_blank" rel="noopener noreferrer ugc" href="https://makerworld.com/en/@Robert3B/upload">all my bins</a>.</p>
```

### bin: `pushfit` (draft)

**Images (renders):** the 5 `render-*` files in `export/listings/pushfit/renders/`. 3D renders: add them as *Model images*, never as *Real photos*. The group image goes right behind the real photos and is also the cover. They replace 4 plain renders: hero, back angle, back and tall front. Status (draft 11444480): draft saved and reloaded 27 Dec, not published.

**Title:** MultiBoard Bins (Original) – Parametric, Push-Fit

**Tags:** `multiboard`, `multiboard bin`, `push fit`, `multiboard accessories`, `parametric`, `customizable`, `tool storage`, `parts bin`, `organizer`, `wall storage`

```html
<p><strong>Open storage bins for the original MultiBoard, in exactly the size you need.</strong> For screws, tools, pens, paint or cables. Print the ready-made Medium bin, or click <i>Customize</i> to set your own width, depth and height.</p>
<p><strong>Fits the original MultiBoard plates (before December 2026). For the newer plates, use my MultiBoard Simplicity bins.</strong></p>
<ul>
    <li><strong>Small</strong>: 69 x 40 x 40 mm inside</li>
    <li><strong>Medium</strong>: 94 x 80 x 70 mm inside</li>
    <li><strong>Large</strong>: 144 x 80 x 100 mm inside</li>
    <li><strong>Custom</strong>: any size, with solid, honeycomb or perforated walls and bottom</li>
</ul>
<p>Other board or connector? See <a target="_blank" rel="noopener noreferrer ugc" href="https://makerworld.com/en/@Robert3B/upload">all my bins</a>.</p>
```

## Round listings

### round: `snaps` (live)

**Images (renders):** the 5 `render-*` files in `export/listings/snaps/renders/` of the round repo. 3D renders: add them as *Model images*, never as *Real photos*. The group image goes right behind the real photos and is also the cover. Nothing removed. Status (3851979): verified live 27 Dec 19:46.

**Title:** Round MultiBoard Simplicity Bins – Snap-On

**Tags:** `multiboard`, `multiboard simplicity`, `multiboard bin`, `simplicity`, `multiboard snap`, `round bin`, `parametric`, `customizable`, `tool storage`, `organizer`

```html
<p><strong>Round storage bins for MultiBoard Simplicity, in exactly the size you need.</strong> For cups, bottles, spray cans or small parts. Print the ready-made Medium bin, or click <i>Customize</i> to set your own diameter and height.</p>
<p><strong>Fits MultiBoard Simplicity plates (December 2026 and later). For older plates, use my bins for the original MultiBoard.</strong></p>
<ul>
    <li><strong>Small, Medium, Large</strong>: 61, 101 and 141 mm inside diameter, 40 mm high</li>
    <li><strong>Custom</strong>: any size, with a solid, honeycomb or perforated bottom and an optional front notch</li>
</ul>
<p>Other board or connector? See <a target="_blank" rel="noopener noreferrer ugc" href="https://makerworld.com/en/@Robert3B/upload">all my bins</a>.</p>
```

### round: `pegclicks` (live)

**Images (renders):** the 5 `render-*` files in `export/listings/pegclicks/renders/` of the round repo. 3D renders: add them as *Model images*, never as *Real photos*. The group image goes right behind the real photos and is also the cover. Nothing removed. Status (3852154): live and verified 27 Dec.

**Title:** Round MultiBoard Simplicity Bins – PegClick

**Tags:** `multiboard`, `multiboard simplicity`, `multiboard bin`, `simplicity`, `pegclick`, `round bin`, `parametric`, `customizable`, `tool storage`, `organizer`

```html
<p><strong>Round storage bins for MultiBoard Simplicity, in exactly the size you need.</strong> For cups, bottles, spray cans or small parts. Print the ready-made Medium bin, or click <i>Customize</i> to set your own diameter and height.</p>
<p><strong>Fits MultiBoard Simplicity plates (December 2026 and later). For older plates, use my bins for the original MultiBoard.</strong></p>
<ul>
    <li><strong>Small, Medium, Large</strong>: 61, 101 and 141 mm inside diameter, 40 mm high</li>
    <li><strong>Custom</strong>: any size, with a solid, honeycomb or perforated bottom and an optional front notch</li>
</ul>
<p>Other board or connector? See <a target="_blank" rel="noopener noreferrer ugc" href="https://makerworld.com/en/@Robert3B/upload">all my bins</a>.</p>
```

### round: `opengrid` (live)

**Images (renders):** the 5 `render-*` files in `export/listings/opengrid/renders/` of the round repo. 3D renders: add them as *Model images*, never as *Real photos*. The group image goes right behind the real photos and is also the cover. Nothing removed. Status (3890012): live and verified 27 Dec.

**Title:** Round openGrid Bins & Trays – Parametric, Snap-On

**Tags:** `opengrid`, `opengrid bin`, `opengrid snap`, `round bin`, `parametric`, `customizable`, `tool storage`, `organizer`, `wall storage`

```html
<p><strong>Round storage bins for openGrid, in exactly the size you need.</strong> For cups, bottles, spray cans or small parts. Print the ready-made Medium bin, or click <i>Customize</i> to set your own diameter and height.</p>
<p><strong>Fits openGrid boards.</strong></p>
<ul>
    <li><strong>Small, Medium, Large</strong>: 61, 101 and 141 mm inside diameter, 40 mm high</li>
    <li><strong>Custom</strong>: any size, with a solid, honeycomb or perforated bottom and an optional front notch</li>
</ul>
<p>Other board or connector? See <a target="_blank" rel="noopener noreferrer ugc" href="https://makerworld.com/en/@Robert3B/upload">all my bins</a>.</p>
```

### round: `skadis` (live)

**Title:** Round IKEA SKÅDIS Bins & Trays – Parametric

**Images:** the 5 files in `export/listings/skadis/renders/` of the round repo. 3D renders: add them as *Model images*, never as *Real photos*. The group image is also the cover (the user's choice; MakerWorld advises a real photo there). Status 2026-12-27: added to model 3890005 as model images (16/16), group image first; the new cover was submitted after that.

**Tags:** `skadis`, `ikea skadis`, `skadis bin`, `skadis accessories`, `pegboard`, `round bin`, `parametric`, `customizable`, `tool storage`, `organizer`

```html
<p><strong>Round storage bins for IKEA SKÅDIS, in exactly the size you need.</strong> For cups, bottles, spray cans or small parts. Print the ready-made Medium bin, or click <i>Customize</i> to set your own diameter and height.</p>
<p><strong>Fits IKEA SKÅDIS pegboards.</strong></p>
<ul>
    <li><strong>Small, Medium, Large</strong>: 61, 101 and 141 mm inside diameter, 40 mm high</li>
    <li><strong>Custom</strong>: any size, with a solid, honeycomb or perforated bottom and an optional front notch</li>
</ul>
<p>Other board or connector? See <a target="_blank" rel="noopener noreferrer ugc" href="https://makerworld.com/en/@Robert3B/upload">all my bins</a>.</p>
```

### round: `pegboard` (live)

**Images (renders):** the 5 `render-*` files in `export/listings/pegboard/renders/` of the round repo. 3D renders: add them as *Model images*, never as *Real photos*. The group image goes right behind the real photos and is also the cover. Nothing removed. Status (3865039): live and verified 27 Dec.

**Title:** Round Pegboard Bins – Parametric, Round Pegs

**Tags:** `pegboard`, `pegboard bin`, `pegboard storage`, `round pegs`, `round bin`, `parametric`, `customizable`, `tool storage`, `organizer`, `wall storage`

```html
<p><strong>Round storage bins for regular pegboards, in exactly the size you need.</strong> For cups, bottles, spray cans or small parts. Print the ready-made Medium bin, or click <i>Customize</i> to set your own diameter and height.</p>
<p><strong>Fits regular pegboards with round holes.</strong></p>
<ul>
    <li><strong>Small, Medium, Large</strong>: 61, 101 and 141 mm inside diameter, 40 mm high</li>
    <li><strong>Custom</strong>: any size, with a solid, honeycomb or perforated bottom and an optional front notch</li>
</ul>
<p>Other board or connector? See <a target="_blank" rel="noopener noreferrer ugc" href="https://makerworld.com/en/@Robert3B/upload">all my bins</a>.</p>
```

### round: `multibin` (live)

**Images (renders):** the 5 `render-*` files in `export/listings/multibin/renders/` of the round repo. 3D renders: add them as *Model images*, never as *Real photos*. The group image goes right behind the real photos and is also the cover. Nothing removed. Status (3864989): live and verified 27 Dec.

**Title:** Round MultiBoard Bins – Multibin Lite Rails

**Tags:** `multiboard`, `multiboard bin`, `multibin`, `multibin rails`, `round bin`, `parametric`, `customizable`, `tool storage`, `organizer`, `wall storage`

```html
<p><strong>Round storage bins for MultiBoard, in exactly the size you need.</strong> For cups, bottles, spray cans or small parts. Print the ready-made Medium bin, or click <i>Customize</i> to set your own diameter and height.</p>
<p><strong>Slides onto Multibin Lite rails.</strong></p>
<ul>
    <li><strong>Small, Medium, Large</strong>: 61, 101 and 141 mm inside diameter, 40 mm high</li>
    <li><strong>Custom</strong>: any size, with a solid, honeycomb or perforated bottom and an optional front notch</li>
</ul>
<p>Other board or connector? See <a target="_blank" rel="noopener noreferrer ugc" href="https://makerworld.com/en/@Robert3B/upload">all my bins</a>.</p>
```

### round: `multiconnect` (live)

**Images (renders):** the 5 `render-*` files in `export/listings/multiconnect/renders/` of the round repo. 3D renders: add them as *Model images*, never as *Real photos*. The group image goes right behind the real photos and is also the cover. Nothing removed. Status (3865349): live and verified 27 Dec.

**Title:** Round Multiconnect Bins – Parametric

**Tags:** `multiconnect`, `multiconnect bin`, `multiconnect slot`, `multiboard`, `round bin`, `parametric`, `customizable`, `tool storage`, `organizer`, `wall storage`

```html
<p><strong>Round storage bins for Multiconnect, in exactly the size you need.</strong> For cups, bottles, spray cans or small parts. Print the ready-made Medium bin, or click <i>Customize</i> to set your own diameter and height.</p>
<p><strong>Fits Multiconnect rails and boards.</strong></p>
<ul>
    <li><strong>Small, Medium, Large</strong>: 61, 101 and 141 mm inside diameter, 40 mm high</li>
    <li><strong>Custom</strong>: any size, with a solid, honeycomb or perforated bottom and an optional front notch</li>
</ul>
<p>Other board or connector? See <a target="_blank" rel="noopener noreferrer ugc" href="https://makerworld.com/en/@Robert3B/upload">all my bins</a>.</p>
```

### round: `screws` (live)

**Images (renders):** the 5 `render-*` files in `export/listings/screws/renders/` of the round repo. 3D renders: add them as *Model images*, never as *Real photos*. The group image goes right behind the real photos and is also the cover. Nothing removed. Status (3865354): live and verified 27 Dec.

**Title:** Round Wall-Mounted Bins – Parametric, Screw Mount

**Tags:** `wall mount`, `screw mount`, `wall bin`, `round bin`, `parametric`, `customizable`, `tool storage`, `organizer`, `wall storage`

```html
<p><strong>Round storage bins that screw to any wall or board, in exactly the size you need.</strong> For cups, bottles, spray cans or small parts. Print the ready-made Medium bin, or click <i>Customize</i> to set your own diameter and height.</p>
<p><strong>Mounts with screws on any wall or board.</strong></p>
<ul>
    <li><strong>Small, Medium, Large</strong>: 61, 101 and 141 mm inside diameter, 40 mm high</li>
    <li><strong>Custom</strong>: any size, with a solid, honeycomb or perforated bottom and an optional front notch</li>
</ul>
<p>Other board or connector? See <a target="_blank" rel="noopener noreferrer ugc" href="https://makerworld.com/en/@Robert3B/upload">all my bins</a>.</p>
```

### round: `snaps-original` (live)

**Images (renders):** the 5 `render-*` files in `export/listings/snaps-original/renders/` of the round repo. 3D renders: add them as *Model images*, never as *Real photos*. The group image goes right behind the real photos and is also the cover. Nothing removed. Status (3865510): live and verified 27 Dec.

**Title:** Round MultiBoard Bins (Original) – Snap-On

**Tags:** `multiboard`, `multiboard bin`, `multiboard snap`, `multiboard accessories`, `round bin`, `parametric`, `customizable`, `tool storage`, `organizer`, `wall storage`

```html
<p><strong>Round storage bins for the original MultiBoard, in exactly the size you need.</strong> For cups, bottles, spray cans or small parts. Print the ready-made Medium bin, or click <i>Customize</i> to set your own diameter and height.</p>
<p><strong>Fits the original MultiBoard plates (before December 2026). For the newer plates, use my MultiBoard Simplicity bins.</strong></p>
<ul>
    <li><strong>Small, Medium, Large</strong>: 61, 101 and 141 mm inside diameter, 40 mm high</li>
    <li><strong>Custom</strong>: any size, with a solid, honeycomb or perforated bottom and an optional front notch</li>
</ul>
<p>Other board or connector? See <a target="_blank" rel="noopener noreferrer ugc" href="https://makerworld.com/en/@Robert3B/upload">all my bins</a>.</p>
```

### round: `pegs-original` (live)

**Images (renders):** the 5 `render-*` files in `export/listings/pegs-original/renders/` of the round repo. 3D renders: add them as *Model images*, never as *Real photos*. The group image goes right behind the real photos and is also the cover. Nothing removed. Status (3874830): live and verified 27 Dec.

**Title:** Round MultiBoard Bins (Original) – Pegs

**Tags:** `multiboard`, `multiboard bin`, `multiboard pegs`, `multiboard accessories`, `round bin`, `parametric`, `customizable`, `tool storage`, `organizer`, `wall storage`

```html
<p><strong>Round storage bins for the original MultiBoard, in exactly the size you need.</strong> For cups, bottles, spray cans or small parts. Print the ready-made Medium bin, or click <i>Customize</i> to set your own diameter and height.</p>
<p><strong>Fits the original MultiBoard plates (before December 2026). For the newer plates, use my MultiBoard Simplicity bins.</strong></p>
<ul>
    <li><strong>Small, Medium, Large</strong>: 61, 101 and 141 mm inside diameter, 40 mm high</li>
    <li><strong>Custom</strong>: any size, with a solid, honeycomb or perforated bottom and an optional front notch</li>
</ul>
<p>Other board or connector? See <a target="_blank" rel="noopener noreferrer ugc" href="https://makerworld.com/en/@Robert3B/upload">all my bins</a>.</p>
```

### round: `pushfit` (live)

**Images (renders):** the 5 `render-*` files in `export/listings/pushfit/renders/` of the round repo. 3D renders: add them as *Model images*, never as *Real photos*. The group image goes right behind the real photos and is also the cover. Nothing removed. Status (3874827): live and verified 27 Dec.

**Title:** Round MultiBoard Bins (Original) – Push-Fit

**Tags:** `multiboard`, `multiboard bin`, `push fit`, `multiboard accessories`, `round bin`, `parametric`, `customizable`, `tool storage`, `organizer`, `wall storage`

```html
<p><strong>Round storage bins for the original MultiBoard, in exactly the size you need.</strong> For cups, bottles, spray cans or small parts. Print the ready-made Medium bin, or click <i>Customize</i> to set your own diameter and height.</p>
<p><strong>Fits the original MultiBoard plates (before December 2026). For the newer plates, use my MultiBoard Simplicity bins.</strong></p>
<ul>
    <li><strong>Small, Medium, Large</strong>: 61, 101 and 141 mm inside diameter, 40 mm high</li>
    <li><strong>Custom</strong>: any size, with a solid, honeycomb or perforated bottom and an optional front notch</li>
</ul>
<p>Other board or connector? See <a target="_blank" rel="noopener noreferrer ugc" href="https://makerworld.com/en/@Robert3B/upload">all my bins</a>.</p>
```
