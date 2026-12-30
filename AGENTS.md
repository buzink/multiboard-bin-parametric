# SCAD Renderer Project: AI & Orchestration Instructions

This ecosystem produces production-grade, FDM-printable OpenSCAD models.

## AI agent Guidelines
- **TDD Requirement:** AI agents must render the updated code iteratively. Always render each mounting method. Code is only finished when each mounting method renders without errors or warnings.
- **Fitting check:** After every change to `bin.scad`, run `python3 tools/check_fittings.py` (about 1 minute). It checks the fitting layout rules (grid pitch, number of fittings, 3 mm edge clearance) and renders every mounting system. Code is only finished when it passes; add a case to it when a new rule or bug comes up.
- **Connector tests:** After every change to `bin.scad`, also run `python3 -m unittest discover tests` (about 5 seconds). It renders a bin with every connector and compares the shape and the placement with the official models (`tests/official_connectors.json`). A connector must stay the same as the official model: do not raise the tolerances to make a test pass. The connector modules are the same in this repository and in multiboard-round-tray-parametric, so make every connector change in both.
- **Visual Evidence:** The QA Agent MUST capture a screenshot for final verification.
- **American English:** Always use American English for spelling.

## Listing plan
- `doc/plan-listings.md` is the checklist for the per-connector MakerWorld listings. When the user says "voer volgende stap in plan uit" (or "run the next step of the plan"), follow the "How to run this plan" section there: do the first unchecked step, check its acceptance criteria, then check it off and commit.

## Restrictions
- All SCAD code should be inline so I can upload the SCAD file to the MakerWorld website, do not use Import/Use
- Only the BOSL2 and built in SCAD libraries are allowed in SCAD code