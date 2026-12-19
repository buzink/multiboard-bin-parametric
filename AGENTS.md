# SCAD Renderer Project: AI & Orchestration Instructions

This ecosystem produces production-grade, FDM-printable OpenSCAD models.

## AI agent Guidelines
- **TDD Requirement:** AI agents must render the updated code iteratively. Always render each mounting method. Code is only finished when each mounting method renders without errors or warnings.
- **Visual Evidence:** The QA Agent MUST capture a screenshot for final verification.
- **American English:** Always use American English for spelling.

## Listing plan
- `doc/plan-listings.md` is the checklist for the per-connector MakerWorld listings. When the user says "voer volgende stap in plan uit" (or "run the next step of the plan"), follow the "How to run this plan" section there: do the first unchecked step, check its acceptance criteria, then check it off and commit.

## Restrictions
- All SCAD code should be inline so I can upload the SCAD file to the MakerWorld website, do not use Import/Use
- Only the BOSL2 and built in SCAD libraries are allowed in SCAD code