# MultiBoard Bin - Parametric

Rectangular bin for MultiBoard, openGrid, IKEA SKÅDIS and regular pegboards, written in OpenSCAD with BOSL2. It is the rectangular sibling of [multiboard-round-tray-parametric](https://github.com/buzink/multiboard-round-tray-parametric) and shares its mounting systems.

![Bin with openGrid snaps](images/bin-opengrid-snap.png)

## Features

- **Size:** inner width, depth and height, wall and bottom thickness
- **MultiBoard generation:** `multiboard_generation` picks Simplicity plates (Dec 2026+, default) or original plates for snaps, pegs and MultiBoard bottoms and walls. On Simplicity plates the top row gets a Hooked snap (insert at an angle, top first) and the lower rows get Click snaps; pegs are PegClicks that end flush with the back of the plate; MultiBoard bottoms and walls are 6.2 mm thick with a Medium (25 mm) or Large (50 mm) hole grid (`multiboard_plate_grid`).
- **Mounting systems:** round pegs, MultiBoard pegs, MultiBoard push-fit (legacy), MultiBoard snaps (Simplicity Click/Hooked, or original normal, moderate and heavy weight), SKÅDIS hooks, openGrid snaps (standard, Lite and Lite Basic), Multibin Lite rails, Multiconnect slots and screws
- **Fitting spacing:** default per mounting system, custom, or maximized
- **Front notch:** U-shaped, optionally extended into the bottom
- **Corners:** square, rounded or chamfered
- **Bottom:** solid, honeycomb, perforated or MultiBoard
- **Walls:** left, right and front each solid, honeycomb, perforated, MultiBoard, Multibin Lite rails, Multiconnect slots, screws or magnets
- **Magnets:** in the bottom, with the pocket open at the bottom or top, or enclosed

## Usage

`bin.scad` is self-contained: it only needs BOSL2, so it can be uploaded to the MakerWorld Parametric Model Maker as-is.

1. Install [OpenSCAD](https://openscad.org/) and [BOSL2](https://github.com/BelfrySCAD/BOSL2).
2. Open `bin.scad` and set the parameters in the Customizer.
3. Render (F6) and export to STL or 3MF.

From the command line:

```sh
openscad -o bin.stl -D inner_width=100 -D inner_depth=40 -D 'mounting_system="opengrid_snap"' bin.scad
```

## Credits

The mounting geometry is based on Multiboard by Jonathan at Keep Making, Multiconnect by David D, the openGrid snap generator and Andy Levesque's (BlackjackDuck) snap backer generator. See the [Multiboard license](https://www.multiboard.io/license).
