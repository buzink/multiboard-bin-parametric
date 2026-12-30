// Rectangular Bin - Parametric

include <BOSL2/std.scad>
include <BOSL2/rounding.scad>

// Adjust the variables below to customize the tray

/* [Bin] */

// How to set the size: in millimeters, or in Gridfinity units so that Gridfinity bins fit inside
size_system      = "millimeters"; // [millimeters:Millimeters, gridfinity:Gridfinity units]

// Inner width in mm
inner_width      = 200;

// Inner depth in mm
inner_depth      = 40;

// Inner height in mm
inner_height     = 35;

// Wall thickness in mm
wall_thickness   = 3;

// Bottom thickness in mm
bottom_thickness = 3;

/* [Gridfinity size (when size system is Gridfinity)] */

// Width in Gridfinity units: 1 unit is 42 mm, half units are allowed. A width of 0.5 is too narrow for an openGrid snap
gridfinity_width_units  = 2; // [0.5:0.5:10]

// Depth in Gridfinity units: 1 unit is 42 mm, half units are allowed
gridfinity_depth_units  = 1; // [0.5:0.5:10]

// Height in Gridfinity units: 1 unit is 7 mm. Bins of this height end level with the rim; their stacking lip sticks out, so you can stack more bins on top
gridfinity_height_units = 6; // [1:1:30]

// Floor inside the bin. Flat takes any mix of whole and half bins; the grid holds each bin in place
gridfinity_floor = "flat"; // [flat:Flat,grid:Gridfinity grid]

/* [Mounting system] */
// Base distance between fittings in mm, used by the number of fittings setting (maximum: this distance, normal: twice this distance, minimum: a multiple of it). Set to 0 to use the default for the selected mounting system.
// Centre-to-centre distance between fittings in mm. Set to 0 to use the default for the selected mounting system.
peg_spacing      = 0;

// Mounting system
mounting_system = "snaps_multiboard"; // [pegs_round:Round pegs, pegs_multiboard:Multiboard pegs, push_fit_multiboard:Push-fit MultiBoard (original plates only), snaps_multiboard:MultiBoard snaps, hooks_skadis:SKADIS hooks, opengrid_snap:openGrid snap, rails_lite_multibin:Multibin Lite rails, multiconnect:Multiconnect slots, screws:Screws]

// Number of fittings for the selected mounting system: minimum (as few fittings as possible, at least 2, with no spacing wider than the maximum distance), normal (default pitch doubled for the mounting systems that use it) or maximum (default pitch)
number_of_fittings = "normal"; // [minimum:Minimum, normal:Normal, maximum:Maximum]

/* [MultiBoard plates] */

// MultiBoard plate generation for the MultiBoard snaps and pegs mounting systems and for MultiBoard bottoms and walls. Simplicity plates (Dec 2026+) need the new parts. Push-fit still uses the original geometry.
multiboard_generation = "simplicity"; // [simplicity:Simplicity (Dec 2026+), original:Original]

// Hole grid of MultiBoard bottoms and walls on Simplicity plates: Medium (25 mm snap holes) or Large (50 mm snap holes). Simplicity MultiBoard bottoms and walls are always 6.2 mm thick.
multiboard_plate_grid = "medium"; // [medium:Medium (25 mm),large:Large (50 mm)]

/* [Notch] */

// Enable or disable the front notch
notch_enabled  = false;

// Width of the U-shaped front notch in mm
notch_width    = 40;

// Extend the notch as a bottom slot to the tray centre
extend_notch = true;

// Depth of the extended bottom notch measured from the front outer wall in mm
extended_notch_depth = 20;

/* [Shape] */

// Corner style for the bin
corner_type = "rounded"; // [square:Square,rounded:Rounded,chamfered:Chamfered]

// Radius of rounded / chamfer corners in mm (only used when corner_type is not square)
corner_radius = 4; // [1:0.5:20]

// Which corners are rounded: all four, or only the two front corners (the back corners stay square)
rounded_corners = "all"; // [all:All corners,front:Front two corners only]

/* [Bottom] */

// Choose your preferred bottom type
bottom_type = "solid"; // [solid:Solid,honeycomb:Honeycomb,perforated:Perforated,multiboard:Multiboard,none:No bottom]

/* [Walls] */

// Choose the left wall type
left_wall_type = "solid"; // [solid:Solid,honeycomb:Honeycomb,perforated:Perforated,multiboard:Multiboard,rails_lite_multibin:Multibin Lite rails,multiconnect:Multiconnect slots,screws:Screws,magnets:Magnets]

// Choose the right wall type
right_wall_type = "solid"; // [solid:Solid,honeycomb:Honeycomb,perforated:Perforated,multiboard:Multiboard,rails_lite_multibin:Multibin Lite rails,multiconnect:Multiconnect slots,screws:Screws,magnets:Magnets]

// Choose the front wall type
front_wall_type = "solid"; // [solid:Solid,honeycomb:Honeycomb,perforated:Perforated,multiboard:Multiboard,rails_lite_multibin:Multibin Lite rails,multiconnect:Multiconnect slots,screws:Screws,magnets:Magnets]

// Hole diameter for the perforated bottom type (mm)
perforated_hole_diameter = 6;

// Width of the ring of solid material at the outer edge of the bottom (mm)
perforated_wall_width = 3.6;

/* [Lid] */
// Also make a lid; it is placed next to the bin, upside down, ready to print without supports
lid_enabled = false;

// Lid type. The Gridfinity tray has a grid on top for more Gridfinity bins; it only applies when the size system is Gridfinity
lid_type = "flat"; // [flat:Flat lid,gridfinity:Gridfinity tray]

// Make only the lid, without the bin. Useful when bin and lid do not fit on one print bed together
lid_only = false;

// Gap per side between the lid's skirt and the inner wall; raise it if the lid is too tight (mm)
lid_clearance = 0.25; // [0:0.05:1]

// Thickness of the lid's top plate; for the Gridfinity tray the floor under the grid (mm)
lid_thickness = 2; // [1:0.2:6]

// Add a small grip tab to the front edge of the lid, to push it off with a thumb
lid_tab = true;

// How far the skirt under the lid reaches into the bin (mm)
lid_skirt_depth = 5; // [2:0.5:20]

/* [Magnets] */

// Number of round magnets in the bottom (0 = none)
magnets        = 0;

// Magnet diameter in mm
magnet_width   = 6;

// Magnet thickness in mm
magnet_height  = 2;

// Side clearance between magnet and hole wall (hole diameter = magnet_width + 2 * magnet_side_clearance)
magnet_side_clearance = 0.2;

// Extra hole height above the magnet when mounting is enclosed (hole height = magnet_height + magnet_top_clearance)
magnet_top_clearance = 0.2;

// Material thickness between tray inside bottom surface and the top of an enclosed bottom magnet pocket
magnet_embed_depth = 0.2;

// Magnet pocket orientation
magnet_mounting = "bottom"; // [bottom:Bottom, top:Top, enclosed:Enclosed]

/* [Multiconnect slot tweaks] */

// Scale the size of Multiconnect slots (1.0 is default, increase if slots are too tight)
slot_tolerance = 1.00; //[0.925:0.005:1.075]

// Dimple scale tweaks the size of the dimple in the Multiconnect slots for tight tolerances
slot_dimple_scale = 1; //[0.5:.05:1.5]

// Remove the small indent in the top of the Multiconnect slots that lock the part into place
slot_quick_release = false;

/* [openGrid snap tweaks] */

// openGrid bare snap thickness in mm
opengrid_snap_thickness = 6.8; //[6.8:Standard - 6.8mm, 4:Lite - 4mm, 3.4:Lite Basic - 3.4mm]

// openGrid snap body style
opengrid_snap_body = "Symmetric"; // [Directional,Symmetric]

/* [MultiBoard Snap tweaks] */

// Scaling of the bumpout that holds the snap in place
holdingTolerance = 1; //[0.5:0.05:1.5]

// Top-row snap on Simplicity plates. Hooked carries more weight: insert the bin at an angle, top first. Lower rows are always click snaps.
multiboard_simplicity_top_snap = "hooked"; // [hooked:Hooked top row (stronger), click:Click (all rows)]

// Snap profile type (original plates only)
multiboard_snap_type = "normal"; // [normal,moderate_weight,heavy_weight]

// Temporary debug mode for heavy bump face markers
debug_heavy_fases = false;

/* [Screw tweaks] */

// Screw hole diameter in mm when mounting system is screws
screw_width = 6;

// Screw head diameter in mm when mounting system is screws
screw_head_width = 15;

/* [Hidden] */

// Chamfer leg length (each of the two equal sides of the 45° corner triangle)
chamfer_outer_leg_default = 8.737; // hypotenuse ≈ 12.355 mm

// Peg parameters (for round pegs obased mounting systems)
peg_length       = 8;   // length of the bottom pegs (mm)
hook_peg_length  = 6;   // length of the long leg of the top J-hook pegs (mm)
peg_d_base       = 6;   // peg diameter at the base (mm)
peg_d_tip      = 5;   // peg diameter at the tip (mm)
peg_offset     = 1;   // extra clearance above cube bottom for bottom peg row (mm)
hook_d         = 6;   // tube diameter of J-hook (mm)
hook_bend_r    = 4;   // inner bend radius of the J-hook (mm)
hook_tip_h     = 3.5; // height of the short upward leg of the J (mm)
hook_angle     = 45; // sweep angle of the J bend in degrees (90 = right angle, <90 = wider)

// Default peg spacing in mm per mounting system (used when peg_spacing = 0)
peg_spacing_default_pegs_round = 25;
peg_spacing_default_pegs_multiboard = 25;
peg_spacing_default_push_fit_multiboard = 25;
peg_spacing_default_snaps_multiboard = 25;
peg_spacing_default_hooks_skadis = 40;
peg_spacing_default_opengrid_snap = 28;
peg_spacing_default_rails_lite_multibin = 25;
peg_spacing_default_multiconnect = 25;
peg_spacing_default_screws = 25;

// openGrid snap hidden

// Fine-tune snap tab tightness; higher is tighter
opengrid_snap_fitment = 0.56;

// Bare snap body dimensions from openGrid snap generator geometry
og_snap_width = 24.8; // the board opening is 25 mm
og_snap_long_side_length = 18.2745;
og_snap_short_side_length = 15.1632;
og_snap_short_tab_length = 10.8;
og_snap_part_overlap = 0.05;
og_snap_lite_thickness = 3.4;
skadis_hook_width = 4.8;
skadis_hook_depth = 5.4;
skadis_hook_lower_height = 9;
skadis_hook_upper_height = 14.4;
skadis_hook_shave = 0.6;
skadis_top_offset_from_cube_top = 3.5;

// Gridfinity sizes in mm, after the community specification (gridfinity.xyz/specification)
gf_pitch = 42;             // one unit in width and depth; a bin is gf_bin_gap smaller
gf_height_unit = 7;        // one unit in height, without the stacking lip
gf_bin_gap = 0.5;
gf_bin_corner_r = 3.75;
gf_foot_height = 4.75;     // foot under a bin: 0.8 slope, 1.8 straight, 2.15 slope
gf_cell_corner_r = 4;      // grid cell at its widest: a full 42 mm, 0.25 mm around a bin
gf_grid_height = 4.4;      // 0.25 mm below the nominal 4.65, so the ribs end 0.5 mm wide instead of in a knife edge
gf_max_cavity_chamfer = 2.3; // largest cavity chamfer that clears the rounded corner of a bin

// --- Derived values ---
gridfinity = (size_system == "gridfinity");
gridfinity_grid_floor = gridfinity && gridfinity_floor == "grid";
gridfinity_lid = gridfinity && lid_type == "gridfinity";
// Inner size of the bin in mm, for both size systems. Round to half and whole units, so typed-in values stay on the grid.
gf_units_x = max(1, round(gridfinity_depth_units * 2)) / 2;
gf_units_y = max(1, round(gridfinity_width_units * 2)) / 2;
bin_inner_width  = gridfinity ? gf_units_y * gf_pitch : inner_width;
bin_inner_depth  = gridfinity ? gf_units_x * gf_pitch : inner_depth;
bin_inner_height = gridfinity ? max(1, round(gridfinity_height_units)) * gf_height_unit : inner_height;
floor_grid_height = gridfinity_grid_floor ? gf_grid_height : 0;
multiboard_simplicity_plate_thickness = 6.2;
multiboard_simplicity_walls = (multiboard_generation == "simplicity");
side_wall_thickness = (multiboard_simplicity_walls && (left_wall_type == "multiboard" || right_wall_type == "multiboard")) ? multiboard_simplicity_plate_thickness :
                      ((left_wall_type == "multiconnect") || (right_wall_type == "multiconnect")) ? wall_thickness + 2.5 : wall_thickness;
outer_width    = bin_inner_width + 2 * side_wall_thickness;
inner_diameter = min(bin_inner_width, bin_inner_depth); // compatibility for unchanged mounting helpers
diameter       = inner_diameter + 2 * wall_thickness;
inner_radius   = inner_diameter / 2;
outer_radius   = diameter / 2;
magnet_cav_d   = magnet_width + 2 * magnet_side_clearance;
magnet_cav_h   = (magnet_mounting == "enclosed") ? (magnet_height + magnet_top_clearance)
                                             : (magnet_height + 0.2);  // legacy top/bottom clearance
effective_magnets = (bottom_type == "solid") ? magnets : 0;
magnet_min_bottom = (effective_magnets == 0) ? 0 :
                    (magnet_mounting == "enclosed") ? magnet_cav_h + magnet_embed_depth + 0.2 :
                    /* top / bottom */                magnet_cav_h + 0.2;
// "No bottom" has no floor at all, so the walls run from z = 0 and the cavity is open at the bottom.
bottom_thickness_safe = (bottom_type == "none") ? 0 :
                        (bottom_type == "multiboard" && multiboard_simplicity_walls) ? multiboard_simplicity_plate_thickness :
                        (effective_magnets > 0) ? max(bottom_thickness, magnet_min_bottom) : bottom_thickness;
height         = bin_inner_height + bottom_thickness_safe;
peg_spacing_default =
    (mounting_system == "pegs_round") ? peg_spacing_default_pegs_round :
    (mounting_system == "pegs_multiboard") ? peg_spacing_default_pegs_multiboard :
    (mounting_system == "push_fit_multiboard") ? peg_spacing_default_push_fit_multiboard :
    (mounting_system == "snaps_multiboard") ? peg_spacing_default_snaps_multiboard :
    (mounting_system == "hooks_skadis") ? peg_spacing_default_hooks_skadis :
    (mounting_system == "opengrid_snap") ? peg_spacing_default_opengrid_snap :
    (mounting_system == "rails_lite_multibin") ? peg_spacing_default_rails_lite_multibin :
    (mounting_system == "multiconnect") ? peg_spacing_default_multiconnect :
    (mounting_system == "screws") ? peg_spacing_default_screws :
    25;
peg_spacing_effective = (peg_spacing == 0) ? peg_spacing_default : peg_spacing;
// Two-peg mounts (round and MultiBoard pegs) are drawn for a 25 mm vertical pitch; a larger peg spacing moves the lower peg down, so the back block grows with it.
peg_pair_extra_height = (mounting_system == "pegs_round" || mounting_system == "pegs_multiboard") ? max(0, peg_spacing_effective - 25) : 0;
cube_height    = max(((mounting_system == "screws") ? 50 : (mounting_system == "pegs_multiboard" && multiboard_generation == "simplicity") ? 37 : 35) + peg_pair_extra_height, height);  // cube height: total height with a minimum of 50 mm for screws, 37 mm for Simplicity PegClicks, otherwise 35 mm, plus the extra peg spacing for two-peg mounts
front_wall_thickness = (multiboard_simplicity_walls && front_wall_type == "multiboard") ? multiboard_simplicity_plate_thickness :
                       (front_wall_type == "multiconnect") ? wall_thickness + 2.5 : wall_thickness;
back_wall_thickness = (mounting_system == "multiconnect") ? wall_thickness + 2.5 : wall_thickness;
inner_cavity_front_x = -bin_inner_depth / 2;
inner_cavity_back_x = inner_cavity_front_x + bin_inner_depth;
outer_front_x = inner_cavity_front_x - front_wall_thickness;
outer_back_x = inner_cavity_back_x + back_wall_thickness;
outer_depth = outer_back_x - outer_front_x;
// Gridfinity: limit the corners, so the cavity never cuts into the corner of a Gridfinity bin.
bin_corner_radius = gridfinity ? min(corner_radius, gf_cell_corner_r + min(side_wall_thickness, front_wall_thickness)) : corner_radius;
chamfer_outer_leg = gridfinity ? min(chamfer_outer_leg_default, gf_max_cavity_chamfer + min(side_wall_thickness, front_wall_thickness)) : chamfer_outer_leg_default;
extended_notch_max_depth = bin_inner_depth + front_wall_thickness;
extended_notch_depth_safe = min(max(extended_notch_depth, 0), extended_notch_max_depth);
bottom_pattern_ring_width = 3.6;
honeycomb_wall_width = 3.6;
honeycomb_flat_size = 20;
honeycomb_hole_radius = honeycomb_flat_size / sqrt(3);
honeycomb_pitch_radius = (honeycomb_flat_size + honeycomb_wall_width) / sqrt(3);
honeycomb_x_pitch = 1.5 * honeycomb_pitch_radius;
honeycomb_y_pitch = sqrt(3) * honeycomb_pitch_radius;
honeycomb_fill_half_x = bin_inner_depth / 2 - bottom_pattern_ring_width - honeycomb_hole_radius;
honeycomb_fill_half_y = bin_inner_width / 2 - bottom_pattern_ring_width - honeycomb_hole_radius;
honeycomb_cols = max(0, ceil(honeycomb_fill_half_x / honeycomb_x_pitch) + 1);
honeycomb_rows = max(0, ceil(honeycomb_fill_half_y / honeycomb_y_pitch) + 1);
front_honeycomb_fill_half_y = bin_inner_width / 2 - bottom_pattern_ring_width - honeycomb_hole_radius;
front_honeycomb_fill_half_z = bin_inner_height / 2 - bottom_pattern_ring_width - honeycomb_hole_radius;
front_honeycomb_cols = max(0, ceil(front_honeycomb_fill_half_y / honeycomb_x_pitch) + 1);
front_honeycomb_rows = max(0, ceil(front_honeycomb_fill_half_z / honeycomb_y_pitch) + 1);
side_honeycomb_fill_half_x = bin_inner_depth / 2 - bottom_pattern_ring_width - honeycomb_hole_radius;
side_honeycomb_fill_half_z = bin_inner_height / 2 - bottom_pattern_ring_width - honeycomb_hole_radius;
side_honeycomb_cols = max(0, ceil(side_honeycomb_fill_half_x / honeycomb_x_pitch) + 1);
side_honeycomb_rows = max(0, ceil(side_honeycomb_fill_half_z / honeycomb_y_pitch) + 1);
perforated_hole_radius = perforated_hole_diameter / 2;
perforated_x_pitch = perforated_hole_diameter + perforated_wall_width;
perforated_y_pitch = sqrt(3) * perforated_x_pitch / 2;
perforated_fill_half_x = bin_inner_depth / 2 - bottom_pattern_ring_width - perforated_hole_radius;
perforated_fill_half_y = bin_inner_width / 2 - bottom_pattern_ring_width - perforated_hole_radius;
perforated_cols = max(0, ceil(perforated_fill_half_x / perforated_x_pitch) + 1);
perforated_rows = max(0, ceil(perforated_fill_half_y / perforated_y_pitch) + 1);
front_perforated_fill_half_y = bin_inner_width / 2 - bottom_pattern_ring_width - perforated_hole_radius;
front_perforated_fill_half_z = bin_inner_height / 2 - bottom_pattern_ring_width - perforated_hole_radius;
front_perforated_cols = max(0, ceil(front_perforated_fill_half_y / perforated_x_pitch) + 1);
front_perforated_rows = max(0, ceil(front_perforated_fill_half_z / perforated_y_pitch) + 1);
side_perforated_fill_half_x = bin_inner_depth / 2 - bottom_pattern_ring_width - perforated_hole_radius;
side_perforated_fill_half_z = bin_inner_height / 2 - bottom_pattern_ring_width - perforated_hole_radius;
side_perforated_cols = max(0, ceil(side_perforated_fill_half_x / perforated_x_pitch) + 1);
side_perforated_rows = max(0, ceil(side_perforated_fill_half_z / perforated_y_pitch) + 1);
multiboard_layer_thickness = 0.2;
multiboard_height = 6.4;
multiboard_default_fn = 32;
multiboard_cell_size = 25;
multiboard_side_l = multiboard_cell_size / (1 + 2 * cos(45));
multiboard_size_l_offset = (multiboard_cell_size - multiboard_side_l) / 2;
multiboard_multihole_thick_height = 2.4;
multiboard_multihole_thick_size = 21.4;
multiboard_multihole_thin_size = 23.4;
multiboard_multihole_thick_side_l = multiboard_multihole_thick_size / (1 + 2 * cos(45));
multiboard_multihole_thick_bound_circle_d = multiboard_multihole_thick_side_l / sin(22.5);
multiboard_multihole_thin_side_l = multiboard_multihole_thin_size / (1 + 2 * cos(45));
multiboard_multihole_thin_bound_circle_d = multiboard_multihole_thin_side_l / sin(22.5);
multiboard_multihole_base_fn = 8;
multiboard_multihole_thread_d1 = 22.6;
multiboard_multihole_thread_d2 = multiboard_multihole_thick_size;
multiboard_multihole_thread_h1 = 0.5;
multiboard_multihole_thread_h2 = 1.583;
multiboard_multihole_thread_pitch = 2.5;
multiboard_peg_hole_thick_height = 2.9;
multiboard_peg_hole_thick_size = 6;
multiboard_peg_hole_thin_size = 7.5;
multiboard_peg_hole_thread_pitch = 3;
multiboard_peg_hole_thread_d1 = 7;
multiboard_peg_hole_thread_d2 = multiboard_peg_hole_thick_size;
multiboard_peg_hole_thread_h1 = 0.77;
multiboard_peg_hole_thread_h2 = multiboard_peg_hole_thread_pitch - 0.5;
multiboard_layer_separation = abs(-multiboard_height % multiboard_layer_thickness) + multiboard_layer_thickness;
multiboard_stack_height = multiboard_height + multiboard_layer_separation;
multiboard_hole_max_radius = max(multiboard_multihole_thin_bound_circle_d / 2, multiboard_peg_hole_thin_size / 2);
multiboard_fill_half_x = bin_inner_depth / 2 - bottom_pattern_ring_width;
multiboard_fill_half_y = bin_inner_width / 2 - bottom_pattern_ring_width;
multiboard_grid_extent_x = multiboard_fill_half_x + multiboard_cell_size + multiboard_size_l_offset;
multiboard_grid_extent_y = multiboard_fill_half_y + multiboard_cell_size + multiboard_size_l_offset;
multiboard_cols = max(0, ceil(multiboard_grid_extent_x / multiboard_cell_size) + 1);
multiboard_rows = max(0, ceil(multiboard_grid_extent_y / multiboard_cell_size) + 1);
front_multiboard_fill_half_y = bin_inner_width / 2 - bottom_pattern_ring_width;
front_multiboard_fill_half_z = bin_inner_height / 2 - bottom_pattern_ring_width;
front_multiboard_grid_extent_y = front_multiboard_fill_half_y + multiboard_cell_size + multiboard_size_l_offset;
front_multiboard_grid_extent_z = front_multiboard_fill_half_z + multiboard_cell_size + multiboard_size_l_offset;
front_multiboard_cols = max(0, ceil(front_multiboard_grid_extent_y / multiboard_cell_size) + 1);
front_multiboard_rows = max(0, ceil(front_multiboard_grid_extent_z / multiboard_cell_size) + 1);
side_multiboard_fill_half_x = bin_inner_depth / 2 - bottom_pattern_ring_width;
side_multiboard_fill_half_z = bin_inner_height / 2 - bottom_pattern_ring_width;
side_multiboard_grid_extent_x = side_multiboard_fill_half_x + multiboard_cell_size + multiboard_size_l_offset;
side_multiboard_grid_extent_z = side_multiboard_fill_half_z + multiboard_cell_size + multiboard_size_l_offset;
side_multiboard_cols = max(0, ceil(side_multiboard_grid_extent_x / multiboard_cell_size) + 1);
side_multiboard_rows = max(0, ceil(side_multiboard_grid_extent_z / multiboard_cell_size) + 1);
peg_like_mount_d = (mounting_system == "screws") ? screw_width : peg_d_base;
rail_back_width = 17;  // widest rail cavity width at the back wall
screw_hole_width = screw_width + 0.2;
screw_head_hole_width = screw_head_width + 0.2;
// Minimum distance in mm between the edge of a fitting and the edge of the wall it sits on, on both sides.
fitting_edge_clearance = 3;
rail_side_clearance = fitting_edge_clearance; // minimum clearance between rail cavity and cube side wall
// Widths of the fittings along the wall, used to keep fitting_edge_clearance free at both ends.
multiconnect_slot_width = 2 * 10.15 * slot_tolerance;
peg_like_mount_w = (mounting_system == "screws") ? screw_head_hole_width :
    (mounting_system == "multiconnect") ? multiconnect_slot_width : peg_d_base;
rail_source_top_y = 7; // top reference Y in Lite Multipoint Rail - Negative.scad
rail_top_offset_from_cube_top = 5.5; // rail top starts this far below cube top
rail_mount_z = cube_height - rail_top_offset_from_cube_top - rail_source_top_y;
chamfer_back_inset = ((corner_type == "chamfer") || (corner_type == "chamfered")) ? chamfer_outer_leg : 0;
cube_width     = max(0, outer_width - 2 * chamfer_back_inset);
// Mounts are placed on the flat part of a wall only: rounded corners take bin_corner_radius off
// each end and chamfered corners take chamfer_back_inset. That only limits how many fittings fit;
// the pitch itself is never scaled, so every fitting lands on a board hole.
rounded_mount_inset = (corner_type == "rounded") ? bin_corner_radius : 0;
// The back wall only keeps that inset when its corners are rounded; square back corners leave the full width.
back_mount_inset = (corner_type == "rounded" && rounded_corners == "all") ? bin_corner_radius : 0;
back_mount_width = max(0, cube_width - 2 * back_mount_inset);
front_mount_span = max(0, outer_width - 2 * chamfer_back_inset - 2 * rounded_mount_inset);
side_mount_span = max(0, outer_depth - 2 * chamfer_back_inset - 2 * rounded_mount_inset);
cube_depth     = back_wall_thickness;
// Largest spacing in mm between neighbouring fittings for the minimum setting.
max_fitting_distance = 180;
// Pitch for a row or column of fittings. span is the length the fittings are spread over, extent the
// part of each fitting that the count formula adds to the pitch (0 for snaps, pins and rails).
// minimum uses the fewest fittings (at least 2) whose spacing stays within max_fitting_distance,
// rounded down to a multiple of the base pitch (peg_spacing_effective: the set spacing or the default) so every fitting lands on a board hole;
// normal doubles the pitch once there are at least 3 fittings, maximum keeps the default pitch.
function min_fitting_pitch(span, extent) =
    let(n = max(2, ceil((span - extent) / max_fitting_distance) + 1),
        spread = span / (n - 1) - extent)
    max(peg_spacing_effective, floor(spread / peg_spacing_effective + 1e-6) * peg_spacing_effective);
function fitting_pitch(base_cols, span, extent = 0) =
    (number_of_fittings == "maximum") ? peg_spacing_effective :
    (number_of_fittings == "minimum") ? min_fitting_pitch(span, extent) :
    (base_cols >= 3) ? 2 * peg_spacing_effective :
    peg_spacing_effective;
// Number of fittings of the given width that fit along span at this pitch with fitting_edge_clearance
// free at both ends. Pegs and screws pass the extent of their legacy count formula, which still
// limits normal and maximum; minimum only needs the fittings to fit.
function mount_cols(span, width, pitch, extent = 0) =
    let(fit = max(0, floor((span - width - 2 * fitting_edge_clearance) / pitch + 1e-6) + 1))
    (extent > 0 && number_of_fittings != "minimum")
        ? min(fit, max(0, floor((span - 2 * fitting_edge_clearance) / (pitch + extent)) + 1))
        : fit;
// Span the outermost fitting centres may cover.
function mount_pitch_span(span, width) = span - width - 2 * fitting_edge_clearance;
peg_base_cols  = max(mount_cols(back_mount_width, peg_like_mount_w, peg_spacing_effective, 2 * peg_like_mount_d + 2), min(1, mount_cols(cube_width, peg_like_mount_w, peg_spacing_effective, 2 * peg_like_mount_d + 2)));
peg_spacing_x  = (mounting_system == "pegs_round" || mounting_system == "pegs_multiboard" || mounting_system == "multiconnect" || mounting_system == "screws") ? fitting_pitch(peg_base_cols, mount_pitch_span(back_mount_width, peg_like_mount_w)) : peg_spacing_effective;
peg_cols       = max(mount_cols(back_mount_width, peg_like_mount_w, peg_spacing_x, 2 * peg_like_mount_d + 2), min(1, mount_cols(cube_width, peg_like_mount_w, peg_spacing_x, 2 * peg_like_mount_d + 2))); // number of vertical peg columns
front_peg_base_cols = mount_cols(front_mount_span, multiconnect_slot_width, peg_spacing_effective, 2 * peg_like_mount_d + 2);
front_peg_spacing_x = fitting_pitch(front_peg_base_cols, mount_pitch_span(front_mount_span, multiconnect_slot_width));
front_peg_cols      = mount_cols(front_mount_span, multiconnect_slot_width, front_peg_spacing_x, 2 * peg_like_mount_d + 2); // number of front-wall slot columns
side_peg_base_cols = mount_cols(side_mount_span, multiconnect_slot_width, peg_spacing_effective, 2 * peg_like_mount_d + 2);
side_peg_spacing_x = fitting_pitch(side_peg_base_cols, mount_pitch_span(side_mount_span, multiconnect_slot_width));
side_peg_cols      = mount_cols(side_mount_span, multiconnect_slot_width, side_peg_spacing_x, 2 * peg_like_mount_d + 2); // number of side-wall slot columns
screw_base_cols = max(mount_cols(back_mount_width, screw_head_hole_width, peg_spacing_effective, 2 * screw_width + 2), min(1, mount_cols(cube_width, screw_head_hole_width, peg_spacing_effective, 2 * screw_width + 2)));
screw_spacing_x = fitting_pitch(screw_base_cols, mount_pitch_span(back_mount_width, screw_head_hole_width));
screw_cols      = max(mount_cols(back_mount_width, screw_head_hole_width, screw_spacing_x, 2 * screw_width + 2), min(1, mount_cols(cube_width, screw_head_hole_width, screw_spacing_x, 2 * screw_width + 2)));
front_screw_base_cols = mount_cols(front_mount_span, screw_head_hole_width, peg_spacing_effective, 2 * screw_width + 2);
front_screw_spacing_x = fitting_pitch(front_screw_base_cols, mount_pitch_span(front_mount_span, screw_head_hole_width));
front_screw_cols      = mount_cols(front_mount_span, screw_head_hole_width, front_screw_spacing_x, 2 * screw_width + 2);
side_screw_base_cols = mount_cols(side_mount_span, screw_head_hole_width, peg_spacing_effective, 2 * screw_width + 2);
side_screw_spacing_x = fitting_pitch(side_screw_base_cols, mount_pitch_span(side_mount_span, screw_head_hole_width));
side_screw_cols      = mount_cols(side_mount_span, screw_head_hole_width, side_screw_spacing_x, 2 * screw_width + 2);
rail_base_cols = max(mount_cols(back_mount_width, rail_back_width, peg_spacing_effective), min(1, mount_cols(cube_width, rail_back_width, peg_spacing_effective)));
rail_spacing_x = (mounting_system == "rails_lite_multibin") ? fitting_pitch(rail_base_cols, mount_pitch_span(back_mount_width, rail_back_width)) : peg_spacing_effective;
rail_cols      = max(mount_cols(back_mount_width, rail_back_width, rail_spacing_x), min(1, mount_cols(cube_width, rail_back_width, rail_spacing_x))); // number of rail columns with side clearance at the back wall
front_rail_base_cols = mount_cols(front_mount_span, rail_back_width, peg_spacing_effective);
front_rail_spacing_x = fitting_pitch(front_rail_base_cols, mount_pitch_span(front_mount_span, rail_back_width));
front_rail_cols      = mount_cols(front_mount_span, rail_back_width, front_rail_spacing_x); // number of rail columns with side clearance at the front wall
side_rail_base_cols = mount_cols(side_mount_span, rail_back_width, peg_spacing_effective);
side_rail_spacing_x = fitting_pitch(side_rail_base_cols, mount_pitch_span(side_mount_span, rail_back_width));
side_rail_cols      = mount_cols(side_mount_span, rail_back_width, side_rail_spacing_x); // number of rail columns with side-wall clearance at front/back edges
side_rail_mid_x = (outer_front_x + outer_back_x) / 2;
push_fit_diameter = 13.5;
multiboard_simplicity = (multiboard_generation == "simplicity");
multiboard_snap_size = multiboard_simplicity ? 20.834 : 22.893;
multiboard_snap_depth = multiboard_simplicity ? 6.0 : 6.17;
push_fit_base_cols = max(mount_cols(back_mount_width, push_fit_diameter, peg_spacing_effective), min(1, mount_cols(cube_width, push_fit_diameter, peg_spacing_effective)));
push_fit_base_rows = max(0, floor(((cube_height - bottom_thickness_safe) - push_fit_diameter) / peg_spacing_effective) + 1);
push_fit_spacing_x = (mounting_system == "push_fit_multiboard") ? fitting_pitch(push_fit_base_cols, mount_pitch_span(back_mount_width, push_fit_diameter)) : peg_spacing_effective;
push_fit_spacing_z = (mounting_system == "push_fit_multiboard") ? fitting_pitch(push_fit_base_rows, cube_height - bottom_thickness_safe - push_fit_diameter) : peg_spacing_effective;
push_fit_cols = max(mount_cols(back_mount_width, push_fit_diameter, push_fit_spacing_x), min(1, mount_cols(cube_width, push_fit_diameter, push_fit_spacing_x)));
push_fit_rows = max(0, floor(((cube_height - bottom_thickness_safe) - push_fit_diameter) / push_fit_spacing_z) + 1);
push_fit_row_start_z = bottom_thickness_safe + push_fit_diameter / 2 + max(0, (cube_height - bottom_thickness_safe - push_fit_diameter - (push_fit_rows - 1) * push_fit_spacing_z) / 2);
multiboard_snap_base_cols = max(mount_cols(back_mount_width, multiboard_snap_size, peg_spacing_effective), min(1, mount_cols(cube_width, multiboard_snap_size, peg_spacing_effective)));
multiboard_snap_base_rows = max(0, floor(((cube_height - bottom_thickness_safe) - multiboard_snap_size) / peg_spacing_effective) + 1);
multiboard_snap_spacing_x = (mounting_system == "snaps_multiboard") ? fitting_pitch(multiboard_snap_base_cols, mount_pitch_span(back_mount_width, multiboard_snap_size)) : peg_spacing_effective;
multiboard_snap_spacing_z = (mounting_system == "snaps_multiboard") ? fitting_pitch(multiboard_snap_base_rows, cube_height - bottom_thickness_safe - multiboard_snap_size) : peg_spacing_effective;
multiboard_snap_cols = max(mount_cols(back_mount_width, multiboard_snap_size, multiboard_snap_spacing_x), min(1, mount_cols(cube_width, multiboard_snap_size, multiboard_snap_spacing_x)));
multiboard_snap_rows = max(0, floor(((cube_height - bottom_thickness_safe) - multiboard_snap_size) / multiboard_snap_spacing_z) + 1);
snap_top_offset_from_cube_top = 3.5;
multiboard_snap_top_row_center_z = cube_height - snap_top_offset_from_cube_top - multiboard_snap_size / 2;
multiboard_snap_row_start_z = multiboard_snap_top_row_center_z - max(0, multiboard_snap_rows - 1) * multiboard_snap_spacing_z;
opengrid_snap_base_cols = max(mount_cols(back_mount_width, og_snap_width, peg_spacing_effective), min(1, mount_cols(cube_width, og_snap_width, peg_spacing_effective)));
opengrid_snap_base_rows = max(0, floor(((cube_height - bottom_thickness_safe) - og_snap_width) / peg_spacing_effective) + 1);
opengrid_snap_spacing_x = (mounting_system == "opengrid_snap") ? fitting_pitch(opengrid_snap_base_cols, mount_pitch_span(back_mount_width, og_snap_width)) : peg_spacing_effective;
opengrid_snap_spacing_z = (mounting_system == "opengrid_snap") ? fitting_pitch(opengrid_snap_base_rows, cube_height - bottom_thickness_safe - og_snap_width) : peg_spacing_effective;
opengrid_snap_cols = max(mount_cols(back_mount_width, og_snap_width, opengrid_snap_spacing_x), min(1, mount_cols(cube_width, og_snap_width, opengrid_snap_spacing_x)));
opengrid_snap_rows = max(0, floor(((cube_height - bottom_thickness_safe) - og_snap_width) / opengrid_snap_spacing_z) + 1);
opengrid_snap_top_row_center_z = cube_height - snap_top_offset_from_cube_top - og_snap_width / 2;
opengrid_snap_row_start_z = opengrid_snap_top_row_center_z - max(0, opengrid_snap_rows - 1) * opengrid_snap_spacing_z;
skadis_top_row_anchor_z = cube_height - skadis_top_offset_from_cube_top - skadis_hook_lower_height;
skadis_base_cols = max(mount_cols(back_mount_width, skadis_hook_width, peg_spacing_effective), min(1, mount_cols(cube_width, skadis_hook_width, peg_spacing_effective)));
skadis_hook_bottom_extent = skadis_hook_upper_height - skadis_hook_lower_height;
skadis_base_rows = max(0, floor((cube_height - skadis_hook_bottom_extent - skadis_top_offset_from_cube_top - skadis_hook_lower_height) / peg_spacing_effective) + 1);
skadis_spacing_x = (mounting_system == "hooks_skadis") ? fitting_pitch(skadis_base_cols, mount_pitch_span(back_mount_width, skadis_hook_width)) : peg_spacing_effective;
skadis_spacing_z = (mounting_system == "hooks_skadis") ? fitting_pitch(skadis_base_rows, skadis_top_row_anchor_z - skadis_hook_bottom_extent) : peg_spacing_effective;
skadis_cols = max(mount_cols(back_mount_width, skadis_hook_width, skadis_spacing_x), min(1, mount_cols(cube_width, skadis_hook_width, skadis_spacing_x)));
skadis_mid_z = cube_height / 2;
// Width the back mounts span, protruding or cut into the back block. The back corners round off
// less when even a single mount does not fit on the flat part of the back face (e.g. a 25 mm wide
// openGrid bin), so the rounding still starts fitting_edge_clearance away from the outer mounts.
back_mount_extent =
    (mounting_system == "snaps_multiboard") ? (multiboard_snap_cols - 1) * multiboard_snap_spacing_x + multiboard_snap_size :
    (mounting_system == "opengrid_snap") ? (opengrid_snap_cols - 1) * opengrid_snap_spacing_x + og_snap_width :
    (mounting_system == "hooks_skadis") ? (skadis_cols - 1) * skadis_spacing_x + skadis_hook_width :
    (mounting_system == "push_fit_multiboard") ? (push_fit_cols - 1) * push_fit_spacing_x + push_fit_diameter :
    (mounting_system == "pegs_round" || mounting_system == "pegs_multiboard" || mounting_system == "multiconnect") ? (peg_cols - 1) * peg_spacing_x + peg_like_mount_w :
    (mounting_system == "rails_lite_multibin") ? (rail_cols - 1) * rail_spacing_x + rail_back_width :
    (mounting_system == "screws") ? (screw_cols - 1) * screw_spacing_x + screw_head_hole_width :
    0;
back_corner_r = (corner_type == "rounded" && rounded_corners == "all") ? min(bin_corner_radius, max(0, (cube_width - back_mount_extent) / 2 - fitting_edge_clearance)) : 0;
// Maximum row count when the top row keeps its clearance and the lowest hook stays above the bottom.
skadis_rows = (skadis_cols > 0) ? max(1, floor((skadis_top_row_anchor_z - skadis_hook_bottom_extent) / skadis_spacing_z) + 1) : 0;
// Single row stays centred unless that would violate the top clearance; multi-row layouts anchor the top row.
skadis_top_row_start_z = (skadis_rows > 1)
    ? skadis_top_row_anchor_z
    : min(skadis_top_row_anchor_z, max(skadis_hook_bottom_extent, skadis_mid_z));
screw_row_offset = 2;
screw_top_row_z = cube_height - screw_row_offset - screw_head_hole_width / 2;
screw_bottom_row_z = screw_top_row_z - peg_spacing_effective;
screw_two_rows_fit = (cube_height - bottom_thickness_safe) >= (screw_head_hole_width + peg_spacing_effective + 2 * screw_row_offset);
screw_row_count = screw_two_rows_fit ? 2 : 1;
wall_screw_top_row_z = height - screw_row_offset - screw_head_hole_width / 2;
wall_screw_two_rows_fit = (height - bottom_thickness_safe) >= (screw_head_hole_width + peg_spacing_effective + 2 * screw_row_offset);
wall_screw_row_count = wall_screw_two_rows_fit ? 2 : 1;

// Place the mounting pad so its rear face sits on the bin back wall.
cube_x = outer_back_x - cube_depth;
screw_head_slot_depth = 2;

// Cavity outline: inner corner radii and chamfer, concentric with the shell's corners.
cavity_corner_r = max(1, bin_corner_radius - min(side_wall_thickness, front_wall_thickness));
cavity_back_corner_r = (back_corner_r >= bin_corner_radius) ? cavity_corner_r : max(0, back_corner_r - side_wall_thickness);
cavity_chamfer = max(0.5, chamfer_outer_leg - min(side_wall_thickness, front_wall_thickness));

// Lid. The skirt is a thin ring along the cavity outline, lid_clearance smaller per side. On low bins
// the back wall rises above the rest of the shell (the raised back), so the top plate stops in front
// of it; otherwise it covers the whole rim.
lid_skirt_thickness = 1.6;                 // four 0.4 mm lines
lid_tab_width_max = 15;                    // grip tab on the front edge of the top plate
// Narrow bins: the tab stays on the straight part of the front edge.
lid_tab_width = max(4, min(lid_tab_width_max, outer_width - 2 * ((corner_type == "rounded") ? bin_corner_radius : (corner_type == "chamfered") ? chamfer_outer_leg : 0)));
lid_tab_length = lid_tab ? 4 : 0;          // how far the tab sticks out in front of the bin
lid_gap = 5;                               // gap between the bin and the lid on the print bed
lid_has_raised_back = cube_height > height + 0.001;
lid_plate_back_x = lid_has_raised_back ? inner_cavity_back_x - lid_clearance : outer_back_x;
lid_skirt_depth_safe = max(0, min(lid_skirt_depth, bin_inner_height - 1));
// With a raised back the skirt is open at the back: the raised back already keeps the lid from
// sliding backward, and the open back lets the lid hinge against it (back edge first, then press
// the front down; lift it off by the front). The side strips stop lid_skirt_depth before the wall.
lid_skirt_back_x = lid_has_raised_back ? inner_cavity_back_x - lid_clearance - lid_skirt_depth_safe : outer_back_x + 1;
// The lid goes along the bin's shorter side: in front of a wide bin, beside a deep one.
lid_in_front = outer_depth <= outer_width;

module front_notch_negative() {
    corner_radius = min(wall_thickness, notch_width / 4, (height - bottom_thickness_safe) / 2);

    difference() {
        union() {
            translate([-outer_radius - 0.01, -notch_width / 2, bottom_thickness_safe])
                cube([outer_radius + 0.02, notch_width, height - bottom_thickness_safe + 0.02]);

            translate([-outer_radius - 0.01, -notch_width / 2 - corner_radius, height - corner_radius + 0.01])
                cube([outer_radius + 0.02, corner_radius, corner_radius]);

            translate([-outer_radius - 0.01, notch_width / 2, height - corner_radius + 0.01])
                cube([outer_radius + 0.02, corner_radius, corner_radius]);
        }

        for (y_pos = [-notch_width / 2 - corner_radius, notch_width / 2 + corner_radius])
            translate([-outer_radius - 0.01, y_pos, height - corner_radius + 0.01])
                rotate([0, 90, 0])
                    cylinder(h = outer_radius + 0.02, r = corner_radius, $fn = 48);
    }
}

module extended_notch_bottom_negative() {
    slot_radius = notch_width / 2;
    d = extended_notch_depth_safe;
    h = bottom_thickness_safe + 0.02;

    if (d >= slot_radius) {
        // Rectangle + semicircle end-cap (unchanged shape)
        rect_w = d - slot_radius;
        if (rect_w > 0)
            translate([-outer_radius - 0.01, -slot_radius, -0.01])
                cube([rect_w + 0.01, notch_width, h]);
        translate([-outer_radius + d - slot_radius, 0, -0.01])
            cylinder(h = h, r = slot_radius, $fn = 64);
    } else if (d > 0) {
        // Shallow arc with rear-centred circle (blend_factor=0.0).
        // This produces the target profile: exact front width and depth constraints.
        blend_factor = 0.0;
        circle_r = (d * d + slot_radius * slot_radius) / (2 * d);
        rear_center_x = -outer_radius + d - circle_r;
        front_center_x = -outer_radius + circle_r;
        circle_center_x = rear_center_x + blend_factor * (front_center_x - rear_center_x);
        intersection() {
            translate([circle_center_x, 0, -0.01])
                cylinder(h = h, r = circle_r, $fn = 128);
            translate([-outer_radius - 0.01, -slot_radius, -0.01])
                cube([d + 0.02, notch_width, h]);
        }
    }
}

module extended_notch_bottom_keepout_negative() {
    slot_radius = notch_width / 2;
    d = extended_notch_depth_safe;
    kr = bottom_pattern_ring_width;
    h = bottom_thickness_safe + 0.02;

    if (d >= slot_radius) {
        rect_w = d - slot_radius;
        keepout_r = slot_radius + kr;
        if (rect_w > 0)
            translate([-outer_radius - 0.01, -keepout_r, -0.01])
                cube([rect_w + 0.01, 2 * keepout_r, h]);
        translate([-outer_radius + d - slot_radius, 0, -0.01])
            cylinder(h = h, r = keepout_r, $fn = 64);
    } else if (d > 0) {
        blend_factor = 0.0;
        circle_r = (d * d + slot_radius * slot_radius) / (2 * d);
        keepout_r = circle_r + kr;
        rear_center_x = -outer_radius + d - circle_r;
        front_center_x = -outer_radius + circle_r;
        circle_center_x = rear_center_x + blend_factor * (front_center_x - rear_center_x);
        intersection() {
            translate([circle_center_x, 0, -0.01])
                cylinder(h = h, r = keepout_r, $fn = 128);
            translate([-outer_radius - kr - 0.01, -(slot_radius + kr), -0.01])
                cube([d + 2 * kr + 0.02, 2 * (slot_radius + kr), h]);
        }
    }
}

module screw_hole_negative(z_pos) {
    translate([cube_x - 0.01, 0, z_pos])
        rotate([0, 90, 0])
            cylinder(h = cube_depth + 0.02, d = screw_hole_width, $fn = 48);
}

module screw_head_negative(z_pos) {
    translate([cube_x - 0.01, 0, z_pos])
        rotate([0, 90, 0])
            cylinder(h = screw_head_slot_depth + 0.02, d = screw_head_hole_width, $fn = 48);
}

// Multiconnect slot cutout tool
module slotTool(totalHeight) {
    scale(v = slot_tolerance)
        let(slotProfile = [[0,0],[10.15,0],[10.15,1.2121],[7.65,3.712],[7.65,5],[0,5]])
            difference() {
                union() {
                    rotate(a = [90, 0, 0])
                        rotate_extrude($fn = 50)
                            polygon(points = slotProfile);

                    rotate(a = [180, 0, 0])
                        linear_extrude(height = totalHeight + 1)
                            union() {
                                polygon(points = slotProfile);
                                mirror([1, 0, 0])
                                    polygon(points = slotProfile);
                            }
                }

                if (!slot_quick_release)
                    scale(v = slot_dimple_scale)
                        rotate(a = [90, 0, 0])
                            rotate_extrude($fn = 50)
                                polygon(points = [[0,0],[0,1.5],[1.5,0]]);
            }
}

module honeycomb_bottom_negative() {
    if (honeycomb_fill_half_x > 0 && honeycomb_fill_half_y > 0)
        difference() {
            translate([0, 0, -0.01])
                linear_extrude(height = bottom_thickness_safe + 0.02, convexity = 10)
                    intersection() {
                        square([2 * (honeycomb_fill_half_x + honeycomb_hole_radius),
                                2 * (honeycomb_fill_half_y + honeycomb_hole_radius)], center = true);

                        union() {
                            for (col = [-honeycomb_cols:honeycomb_cols])
                                for (row = [-honeycomb_rows:honeycomb_rows])
                                    let(
                                        x_pos = col * honeycomb_x_pitch,
                                        y_pos = row * honeycomb_y_pitch + (abs(col) % 2) * honeycomb_y_pitch / 2
                                    )
                                        translate([x_pos, y_pos])
                                            circle(r = honeycomb_hole_radius, $fn = 6);
                        }
                    }

            if (notch_enabled && extend_notch)
                extended_notch_bottom_keepout_negative();
        }
}

module front_wall_honeycomb_negative() {
    if (front_honeycomb_fill_half_y > 0 && front_honeycomb_fill_half_z > 0)
        let(
            z_mid = bottom_thickness_safe + bin_inner_height / 2,
            y_mid = 0,
            clip_half_y = front_honeycomb_fill_half_y + honeycomb_hole_radius,
            clip_half_z = front_honeycomb_fill_half_z + honeycomb_hole_radius,
            wall_x_min = outer_front_x - 0.01
        )
            intersection() {
                translate([wall_x_min, y_mid - clip_half_y, z_mid - clip_half_z])
                    cube([front_wall_thickness + 0.02, 2 * clip_half_y, 2 * clip_half_z]);

                union() {
                    for (col = [-front_honeycomb_cols:front_honeycomb_cols])
                        for (row = [-front_honeycomb_rows:front_honeycomb_rows])
                            let(
                                y_pos = y_mid + col * honeycomb_x_pitch,
                                z_pos = z_mid + row * honeycomb_y_pitch + (abs(col) % 2) * honeycomb_y_pitch / 2
                            )
                                translate([outer_front_x - 0.01, y_pos, z_pos])
                                    multmatrix([
                                        [0, 0, 1, 0],
                                        [1, 0, 0, 0],
                                        [0, 1, 0, 0],
                                        [0, 0, 0, 1]
                                    ])
                                        cylinder(h = front_wall_thickness + 0.02, r = honeycomb_hole_radius, $fn = 6);
                }
            }
}

module left_wall_honeycomb_negative() {
    if (side_honeycomb_fill_half_x > 0 && side_honeycomb_fill_half_z > 0)
        let(
            z_mid = bottom_thickness_safe + bin_inner_height / 2,
            x_mid = side_rail_mid_x,
            clip_half_x = side_honeycomb_fill_half_x + honeycomb_hole_radius,
            clip_half_z = side_honeycomb_fill_half_z + honeycomb_hole_radius,
            wall_y_min = -outer_width / 2 - 0.01
        )
            intersection() {
                translate([x_mid - clip_half_x, wall_y_min, z_mid - clip_half_z])
                    cube([2 * clip_half_x, side_wall_thickness + 0.02, 2 * clip_half_z]);

                union() {
                    for (col = [-side_honeycomb_cols:side_honeycomb_cols])
                        for (row = [-side_honeycomb_rows:side_honeycomb_rows])
                            let(
                                x_pos = x_mid + col * honeycomb_x_pitch,
                                z_pos = z_mid + row * honeycomb_y_pitch + (abs(col) % 2) * honeycomb_y_pitch / 2
                            )
                                translate([x_pos, -outer_width / 2 - 0.01, z_pos])
                                    rotate([-90, 0, 0])
                                        cylinder(h = side_wall_thickness + 0.02, r = honeycomb_hole_radius, $fn = 6);
                }
            }
}

module right_wall_honeycomb_negative() {
    if (side_honeycomb_fill_half_x > 0 && side_honeycomb_fill_half_z > 0)
        let(
            z_mid = bottom_thickness_safe + bin_inner_height / 2,
            x_mid = side_rail_mid_x,
            clip_half_x = side_honeycomb_fill_half_x + honeycomb_hole_radius,
            clip_half_z = side_honeycomb_fill_half_z + honeycomb_hole_radius
        )
            intersection() {
                translate([x_mid - clip_half_x, outer_width / 2 - side_wall_thickness - 0.01, z_mid - clip_half_z])
                    cube([2 * clip_half_x, side_wall_thickness + 0.02, 2 * clip_half_z]);

                union() {
                    for (col = [-side_honeycomb_cols:side_honeycomb_cols])
                        for (row = [-side_honeycomb_rows:side_honeycomb_rows])
                            let(
                                x_pos = x_mid + col * honeycomb_x_pitch,
                                z_pos = z_mid + row * honeycomb_y_pitch + (abs(col) % 2) * honeycomb_y_pitch / 2
                            )
                                translate([x_pos, outer_width / 2 + 0.01, z_pos])
                                    rotate([90, 0, 0])
                                        cylinder(h = side_wall_thickness + 0.02, r = honeycomb_hole_radius, $fn = 6);
                }
            }
}

module front_wall_perforated_negative() {
    if (front_perforated_fill_half_y > 0 && front_perforated_fill_half_z > 0)
        let(
            z_mid = bottom_thickness_safe + bin_inner_height / 2,
            clip_half_y = front_perforated_fill_half_y + perforated_hole_radius,
            clip_half_z = front_perforated_fill_half_z + perforated_hole_radius,
            wall_x_min = outer_front_x - 0.01
        )
            intersection() {
                translate([wall_x_min, -clip_half_y, z_mid - clip_half_z])
                    cube([front_wall_thickness + 0.02, 2 * clip_half_y, 2 * clip_half_z]);

                union() {
                    for (col = [-front_perforated_cols:front_perforated_cols])
                        for (row = [-front_perforated_rows:front_perforated_rows])
                            let(
                                y_pos = col * perforated_x_pitch,
                                z_pos = z_mid + row * perforated_y_pitch + (abs(col) % 2) * perforated_y_pitch / 2,
                                inside_outer_limit = abs(y_pos) <= front_perforated_fill_half_y && abs(z_pos - z_mid) <= front_perforated_fill_half_z
                            )
                                if (inside_outer_limit)
                                    translate([wall_x_min, y_pos, z_pos])
                                        rotate([0, 90, 0])
                                            cylinder(h = front_wall_thickness + 0.02, r = perforated_hole_radius, $fn = 48);
                }
            }
}

module left_wall_perforated_negative() {
    if (side_perforated_fill_half_x > 0 && side_perforated_fill_half_z > 0)
        let(
            x_mid = side_rail_mid_x,
            z_mid = bottom_thickness_safe + bin_inner_height / 2,
            clip_half_x = side_perforated_fill_half_x + perforated_hole_radius,
            clip_half_z = side_perforated_fill_half_z + perforated_hole_radius,
            wall_y_min = -outer_width / 2 - 0.01
        )
            intersection() {
                translate([x_mid - clip_half_x, wall_y_min, z_mid - clip_half_z])
                    cube([2 * clip_half_x, side_wall_thickness + 0.02, 2 * clip_half_z]);

                union() {
                    for (col = [-side_perforated_cols:side_perforated_cols])
                        for (row = [-side_perforated_rows:side_perforated_rows])
                            let(
                                x_pos = x_mid + col * perforated_x_pitch,
                                z_pos = z_mid + row * perforated_y_pitch + (abs(col) % 2) * perforated_y_pitch / 2,
                                inside_outer_limit = abs(x_pos - x_mid) <= side_perforated_fill_half_x && abs(z_pos - z_mid) <= side_perforated_fill_half_z
                            )
                                if (inside_outer_limit)
                                    translate([x_pos, wall_y_min, z_pos])
                                        rotate([-90, 0, 0])
                                            cylinder(h = side_wall_thickness + 0.02, r = perforated_hole_radius, $fn = 48);
                }
            }
}

module right_wall_perforated_negative() {
    if (side_perforated_fill_half_x > 0 && side_perforated_fill_half_z > 0)
        let(
            x_mid = side_rail_mid_x,
            z_mid = bottom_thickness_safe + bin_inner_height / 2,
            clip_half_x = side_perforated_fill_half_x + perforated_hole_radius,
            clip_half_z = side_perforated_fill_half_z + perforated_hole_radius,
            wall_y_max = outer_width / 2 + 0.01
        )
            intersection() {
                translate([x_mid - clip_half_x, outer_width / 2 - side_wall_thickness - 0.01, z_mid - clip_half_z])
                    cube([2 * clip_half_x, side_wall_thickness + 0.02, 2 * clip_half_z]);

                union() {
                    for (col = [-side_perforated_cols:side_perforated_cols])
                        for (row = [-side_perforated_rows:side_perforated_rows])
                            let(
                                x_pos = x_mid + col * perforated_x_pitch,
                                z_pos = z_mid + row * perforated_y_pitch + (abs(col) % 2) * perforated_y_pitch / 2,
                                inside_outer_limit = abs(x_pos - x_mid) <= side_perforated_fill_half_x && abs(z_pos - z_mid) <= side_perforated_fill_half_z
                            )
                                if (inside_outer_limit)
                                    translate([x_pos, wall_y_max, z_pos])
                                        rotate([90, 0, 0])
                                            cylinder(h = side_wall_thickness + 0.02, r = perforated_hole_radius, $fn = 48);
                }
            }
}

module perforated_bottom_negative() {
    if (perforated_fill_half_x > 0 && perforated_fill_half_y > 0)
        translate([0, 0, -0.01])
            linear_extrude(height = bottom_thickness_safe + 0.02, convexity = 10)
                union() {
                    keepout_radius = notch_width / 2 + bottom_pattern_ring_width + perforated_hole_radius;
                    slot_end_x = -outer_radius + extended_notch_depth_safe;
                    slot_center_x = slot_end_x - notch_width / 2;
                    keepout_rect_end_x = slot_center_x;

                    for (col = [-perforated_cols:perforated_cols])
                        for (row = [-perforated_rows:perforated_rows])
                            let(
                                x_pos = col * perforated_x_pitch,
                                y_pos = row * perforated_y_pitch + (abs(col) % 2) * perforated_y_pitch / 2,
                                inside_outer_limit = abs(x_pos) <= perforated_fill_half_x && abs(y_pos) <= perforated_fill_half_y,
                                inside_keepout_rect = notch_enabled && extend_notch && x_pos <= keepout_rect_end_x && abs(y_pos) <= keepout_radius,
                                inside_keepout_cap = notch_enabled && extend_notch && (x_pos - slot_center_x) * (x_pos - slot_center_x) + y_pos * y_pos <= keepout_radius * keepout_radius
                            )
                                if (inside_outer_limit && !(inside_keepout_rect || inside_keepout_cap))
                                    translate([x_pos, y_pos])
                                        circle(r = perforated_hole_radius, $fn = 48);
                }
}

function multiboard_limit_point_number(point, profile_points_count) =
    point >= profile_points_count ? point - profile_points_count : point;

function multiboard_spiral_segment_points(profile_points, angle_offset, z_offset) =
    [for (p = profile_points)
        [
            p[0] * cos(angle_offset),
            p[0] * sin(angle_offset),
            p[1] + z_offset
        ]
    ];

function multiboard_spiral_points(profile_points, spiral_len, spiral_loop_pitch) =
    [for (i = [0:round($fn * spiral_len / spiral_loop_pitch)])
        each multiboard_spiral_segment_points(
            profile_points,
            i * 360.0 / $fn,
            i * spiral_loop_pitch / $fn)
    ];

function multiboard_spiral_segment_paths(profile_points_count, segment_number) =
    [each [for (point = [0:profile_points_count - 1])
        [
            segment_number * profile_points_count + multiboard_limit_point_number(point + 1, profile_points_count),
            segment_number * profile_points_count + multiboard_limit_point_number(point + 1, profile_points_count) + profile_points_count,
            segment_number * profile_points_count + multiboard_limit_point_number(point, profile_points_count) + profile_points_count,
            segment_number * profile_points_count + multiboard_limit_point_number(point, profile_points_count)
        ]
    ]];

function multiboard_spiral_paths(profile_points_count, spiral_len, spiral_loop_pitch) =
    [for (i = [0:round($fn * spiral_len / spiral_loop_pitch) - 1])
        each multiboard_spiral_segment_paths(profile_points_count, i)
    ];

module multiboard_trapz_thread(d1, d2, h1, h2, thread_len, pitch) {
    thread_profile = [
        [d1 / 2, -h1 / 2],
        [d1 / 2, h1 / 2],
        [d2 / 2, h2 / 2],
        [d2 / 2, -h2 / 2]
    ];
    points = multiboard_spiral_points(thread_profile, thread_len, pitch);
    faces = [
        [each [3:-1:0]],
        each multiboard_spiral_paths(4, thread_len, pitch),
        [each [len(points) - 4:len(points) - 1]]
    ];

    polyhedron(points = points, faces = faces);
}

module multiboard_tapered_hole_base(outer_offset, inner_offset, thick_height) {
    rotate_extrude()
        polygon([
            [0, -multiboard_layer_separation],
            [outer_offset, -multiboard_layer_separation],
            [outer_offset, 0],
            [inner_offset, (multiboard_height - thick_height) / 2],
            [inner_offset, (multiboard_height + thick_height) / 2],
            [outer_offset, multiboard_height],
            [outer_offset, multiboard_stack_height],
            [0, multiboard_stack_height]
        ]);
}

module multiboard_multihole_base() {
    $fn = multiboard_multihole_base_fn;
    rotate(22.5, [0, 0, 1])
        multiboard_tapered_hole_base(
            multiboard_multihole_thin_bound_circle_d / 2,
            multiboard_multihole_thick_bound_circle_d / 2,
            multiboard_multihole_thick_height);
}

module multiboard_multihole_threads() {
    translate([0, 0, -multiboard_multihole_thread_h2 / 2])
        multiboard_trapz_thread(
            multiboard_multihole_thread_d1,
            multiboard_multihole_thread_d2,
            multiboard_multihole_thread_h1,
            multiboard_multihole_thread_h2,
            thread_len = multiboard_height + multiboard_multihole_thread_h2,
            pitch = multiboard_multihole_thread_pitch);
}

module multiboard_multihole() {
    $fn = multiboard_default_fn;
    multiboard_multihole_base();
    if (!$preview)
        rotate(-170, [0, 0, 1])
            multiboard_multihole_threads();
}

module multiboard_peg_hole_base() {
    multiboard_tapered_hole_base(
        multiboard_peg_hole_thin_size / 2,
        multiboard_peg_hole_thick_size / 2,
        multiboard_peg_hole_thick_height);
}

module multiboard_peg_hole_threads() {
    intersection() {
        translate([0, 0, multiboard_stack_height / 2])
            cube([multiboard_cell_size, multiboard_cell_size, multiboard_stack_height], center = true);

        translate([0, 0, -multiboard_peg_hole_thread_h2 / 2])
            multiboard_trapz_thread(
                multiboard_peg_hole_thread_d1,
                multiboard_peg_hole_thread_d2,
                multiboard_peg_hole_thread_h1,
                multiboard_peg_hole_thread_h2,
                thread_len = multiboard_height + multiboard_peg_hole_thread_h2,
                pitch = multiboard_peg_hole_thread_pitch);
    }
}

module multiboard_peg_hole() {
    $fn = multiboard_default_fn;
    rotate(-129, [0, 0, 1]) {
        multiboard_peg_hole_base();
        if (!$preview)
            multiboard_peg_hole_threads();
    }
}

module multiboard_cell_base_positive(with_peg_hole, extrude_height = bottom_thickness_safe + 0.02) {
    $fn = multiboard_default_fn;
    base_points = [
        [multiboard_cell_size - multiboard_size_l_offset, multiboard_cell_size],
        [multiboard_size_l_offset, multiboard_cell_size],
        [0, multiboard_cell_size - multiboard_size_l_offset],
        [0, multiboard_size_l_offset],
        [multiboard_size_l_offset, 0],
        [multiboard_cell_size - multiboard_size_l_offset, 0],
        [multiboard_cell_size, multiboard_size_l_offset],
        [multiboard_cell_size, multiboard_cell_size - multiboard_size_l_offset]
    ];
    points = with_peg_hole
        ? [
            each base_points,
            [multiboard_cell_size + multiboard_size_l_offset, multiboard_cell_size],
            [multiboard_cell_size, multiboard_cell_size + multiboard_size_l_offset]
        ]
        : base_points;

    linear_extrude(height = extrude_height)
        polygon(points);
}

module multiboard_bottom_positive() {
    if (multiboard_fill_half_x > 0 && multiboard_fill_half_y > 0)
        intersection() {
            translate([-multiboard_fill_half_x, -multiboard_fill_half_y, -0.01])
                cube([2 * multiboard_fill_half_x, 2 * multiboard_fill_half_y, bottom_thickness_safe + 0.02]);

            union() {
                for (col = [-multiboard_cols:multiboard_cols])
                    for (row = [-multiboard_rows:multiboard_rows])
                        translate([col * multiboard_cell_size - multiboard_cell_size / 2, row * multiboard_cell_size - multiboard_cell_size / 2, -0.01])
                            multiboard_cell_base_positive(true);
            }
        }
}

module multiboard_bottom_open_negative() {
    if (multiboard_fill_half_x > 0 && multiboard_fill_half_y > 0)
        difference() {
            difference() {
                translate([-multiboard_fill_half_x, -multiboard_fill_half_y, -0.01])
                    cube([2 * multiboard_fill_half_x, 2 * multiboard_fill_half_y, bottom_thickness_safe + 0.02]);

                multiboard_bottom_positive();
            }

            if (notch_enabled && extend_notch)
                extended_notch_bottom_keepout_negative();
        }
}

module multiboard_bottom_holes_negative() {
    if (multiboard_fill_half_x > 0 && multiboard_fill_half_y > 0)
        difference() {
            intersection() {
                translate([-multiboard_fill_half_x, -multiboard_fill_half_y, -0.01])
                    cube([2 * multiboard_fill_half_x, 2 * multiboard_fill_half_y, bottom_thickness_safe + 0.02]);

                union() {
                    for (col = [-multiboard_cols:multiboard_cols])
                        for (row = [-multiboard_rows:multiboard_rows])
                            translate([col * multiboard_cell_size, row * multiboard_cell_size, -0.01])
                                multiboard_multihole();

                    for (col = [-multiboard_cols:multiboard_cols])
                        for (row = [-multiboard_rows:multiboard_rows])
                            translate([(col + 0.5) * multiboard_cell_size, (row + 0.5) * multiboard_cell_size, -0.01])
                                multiboard_peg_hole();
                }
            }

            if (notch_enabled && extend_notch)
                extended_notch_bottom_keepout_negative();
        }
}

module front_wall_multiboard_open_negative() {
    if (front_multiboard_fill_half_y > 0 && front_multiboard_fill_half_z > 0)
        let(
            z_mid = bottom_thickness_safe + bin_inner_height / 2,
            clip_half_y = front_multiboard_fill_half_y,
            clip_half_z = front_multiboard_fill_half_z,
            wall_x_min = outer_front_x - 0.01
        )
            difference() {
                translate([wall_x_min, -clip_half_y, z_mid - clip_half_z])
                    cube([front_wall_thickness + 0.02, 2 * clip_half_y, 2 * clip_half_z]);

                union() {
                    for (col = [-front_multiboard_cols:front_multiboard_cols])
                        for (row = [-front_multiboard_rows:front_multiboard_rows])
                            translate([wall_x_min, 0, z_mid])
                                multmatrix([
                                    [0, 0, 1, 0],
                                    [1, 0, 0, 0],
                                    [0, 1, 0, 0],
                                    [0, 0, 0, 1]
                                ])
                                    translate([col * multiboard_cell_size - multiboard_cell_size / 2,
                                               row * multiboard_cell_size - multiboard_cell_size / 2,
                                               0])
                                        multiboard_cell_base_positive(true, front_wall_thickness + 0.02);
                }
            }
}

module front_wall_multiboard_holes_negative() {
    if (front_multiboard_fill_half_y > 0 && front_multiboard_fill_half_z > 0)
        let(
            z_mid = bottom_thickness_safe + bin_inner_height / 2,
            clip_half_y = front_multiboard_fill_half_y,
            clip_half_z = front_multiboard_fill_half_z,
            wall_x_min = outer_front_x - 0.01
        )
            intersection() {
                translate([wall_x_min, -clip_half_y, z_mid - clip_half_z])
                    cube([front_wall_thickness + 0.02, 2 * clip_half_y, 2 * clip_half_z]);

                union() {
                    for (col = [-front_multiboard_cols:front_multiboard_cols])
                        for (row = [-front_multiboard_rows:front_multiboard_rows])
                            translate([wall_x_min, 0, z_mid])
                                multmatrix([
                                    [0, 0, 1, 0],
                                    [1, 0, 0, 0],
                                    [0, 1, 0, 0],
                                    [0, 0, 0, 1]
                                ]) {
                                    translate([col * multiboard_cell_size,
                                               row * multiboard_cell_size,
                                               -0.01])
                                        multiboard_multihole();

                                    translate([(col + 0.5) * multiboard_cell_size,
                                               (row + 0.5) * multiboard_cell_size,
                                               -0.01])
                                        multiboard_peg_hole();
                                }
                }
            }
}

module left_wall_multiboard_open_negative() {
    if (side_multiboard_fill_half_x > 0 && side_multiboard_fill_half_z > 0)
        let(
            x_mid = side_rail_mid_x,
            z_mid = bottom_thickness_safe + bin_inner_height / 2,
            clip_half_x = side_multiboard_fill_half_x,
            clip_half_z = side_multiboard_fill_half_z,
            wall_y_min = -outer_width / 2 - 0.01
        )
            difference() {
                translate([x_mid - clip_half_x, wall_y_min, z_mid - clip_half_z])
                    cube([2 * clip_half_x, side_wall_thickness + 0.02, 2 * clip_half_z]);

                union() {
                    for (col = [-side_multiboard_cols:side_multiboard_cols])
                        for (row = [-side_multiboard_rows:side_multiboard_rows])
                            translate([x_mid, wall_y_min, z_mid])
                                multmatrix([
                                    [1, 0, 0, 0],
                                    [0, 0, 1, 0],
                                    [0, 1, 0, 0],
                                    [0, 0, 0, 1]
                                ])
                                    translate([col * multiboard_cell_size - multiboard_cell_size / 2,
                                               row * multiboard_cell_size - multiboard_cell_size / 2,
                                               0])
                                        multiboard_cell_base_positive(true, side_wall_thickness + 0.02);
                }
            }
}

module left_wall_multiboard_holes_negative() {
    if (side_multiboard_fill_half_x > 0 && side_multiboard_fill_half_z > 0)
        let(
            x_mid = side_rail_mid_x,
            z_mid = bottom_thickness_safe + bin_inner_height / 2,
            clip_half_x = side_multiboard_fill_half_x,
            clip_half_z = side_multiboard_fill_half_z,
            wall_y_min = -outer_width / 2 - 0.01
        )
            intersection() {
                translate([x_mid - clip_half_x, wall_y_min, z_mid - clip_half_z])
                    cube([2 * clip_half_x, side_wall_thickness + 0.02, 2 * clip_half_z]);

                union() {
                    for (col = [-side_multiboard_cols:side_multiboard_cols])
                        for (row = [-side_multiboard_rows:side_multiboard_rows])
                            translate([x_mid, wall_y_min, z_mid])
                                multmatrix([
                                    [1, 0, 0, 0],
                                    [0, 0, 1, 0],
                                    [0, 1, 0, 0],
                                    [0, 0, 0, 1]
                                ]) {
                                    translate([col * multiboard_cell_size,
                                               row * multiboard_cell_size,
                                               -0.01])
                                        multiboard_multihole();

                                    translate([(col + 0.5) * multiboard_cell_size,
                                               (row + 0.5) * multiboard_cell_size,
                                               -0.01])
                                        multiboard_peg_hole();
                                }
                }
            }
}

module right_wall_multiboard_open_negative() {
    if (side_multiboard_fill_half_x > 0 && side_multiboard_fill_half_z > 0)
        let(
            x_mid = side_rail_mid_x,
            z_mid = bottom_thickness_safe + bin_inner_height / 2,
            clip_half_x = side_multiboard_fill_half_x,
            clip_half_z = side_multiboard_fill_half_z,
            wall_y_max = outer_width / 2 + 0.01
        )
            difference() {
                translate([x_mid - clip_half_x, outer_width / 2 - side_wall_thickness - 0.01, z_mid - clip_half_z])
                    cube([2 * clip_half_x, side_wall_thickness + 0.02, 2 * clip_half_z]);

                union() {
                    for (col = [-side_multiboard_cols:side_multiboard_cols])
                        for (row = [-side_multiboard_rows:side_multiboard_rows])
                            translate([x_mid, wall_y_max, z_mid])
                                multmatrix([
                                    [1, 0, 0, 0],
                                    [0, 0, -1, 0],
                                    [0, 1, 0, 0],
                                    [0, 0, 0, 1]
                                ])
                                    translate([col * multiboard_cell_size - multiboard_cell_size / 2,
                                               row * multiboard_cell_size - multiboard_cell_size / 2,
                                               0])
                                        multiboard_cell_base_positive(true, side_wall_thickness + 0.02);
                }
            }
}

module right_wall_multiboard_holes_negative() {
    if (side_multiboard_fill_half_x > 0 && side_multiboard_fill_half_z > 0)
        let(
            x_mid = side_rail_mid_x,
            z_mid = bottom_thickness_safe + bin_inner_height / 2,
            clip_half_x = side_multiboard_fill_half_x,
            clip_half_z = side_multiboard_fill_half_z,
            wall_y_max = outer_width / 2 + 0.01
        )
            intersection() {
                translate([x_mid - clip_half_x, outer_width / 2 - side_wall_thickness - 0.01, z_mid - clip_half_z])
                    cube([2 * clip_half_x, side_wall_thickness + 0.02, 2 * clip_half_z]);

                union() {
                    for (col = [-side_multiboard_cols:side_multiboard_cols])
                        for (row = [-side_multiboard_rows:side_multiboard_rows])
                            translate([x_mid, wall_y_max, z_mid])
                                multmatrix([
                                    [1, 0, 0, 0],
                                    [0, 0, -1, 0],
                                    [0, 1, 0, 0],
                                    [0, 0, 0, 1]
                                ]) {
                                    translate([col * multiboard_cell_size,
                                               row * multiboard_cell_size,
                                               -0.01])
                                        multiboard_multihole();

                                    translate([(col + 0.5) * multiboard_cell_size,
                                               (row + 0.5) * multiboard_cell_size,
                                               -0.01])
                                        multiboard_peg_hole();
                                }
                }
            }
}

// --- Lite Multibin rail cut modules ---
module rail_slot_negative() {
    slot_depth = 2.2;
    top_offset = 5.5; // MultiBin standard offset is 5.5mm
    outer_straight_depth = 0.4;
    inner_straight_depth = 0.3;
    slope_depth = slot_depth - outer_straight_depth - inner_straight_depth;
    octagon_side = 5.779;
    octagon_diameter = octagon_side / sin(180 / 8);
    octagon_apothem = octagon_side / (2 * tan(180 / 8));
    taper_scale = (octagon_apothem + slope_depth) / octagon_apothem;
    slot_center_z = cube_height - top_offset - octagon_apothem;

    translate([0, 0, slot_center_z])
        rotate([0, -90, 0])
            rotate([0, 0, 22.5])
                union() {
                    linear_extrude(height = outer_straight_depth, convexity = 10)
                        circle(d = octagon_diameter, $fn = 8);

                    translate([0, 0, outer_straight_depth])
                        linear_extrude(height = slope_depth, scale = taper_scale, convexity = 10)
                            circle(d = octagon_diameter, $fn = 8);

                    translate([0, 0, outer_straight_depth + slope_depth])
                        linear_extrude(height = inner_straight_depth, convexity = 10)
                            scale(taper_scale)
                                circle(d = octagon_diameter, $fn = 8);
                }
}

module back_wall_rect_negative() {
    slot_depth = 2.2;
    top_offset = 5.5; // MultiBin standard offset is 5.5mm
    outer_straight_depth = 0.4;
    inner_straight_depth = 0.3;
    slope_depth = slot_depth - outer_straight_depth - inner_straight_depth;
    rect_width = 14;
    octagon_side = 5.779;
    octagon_apothem = octagon_side / (2 * tan(180 / 8));
    slot_center_z = cube_height - top_offset - octagon_apothem;
    rect_height = slot_center_z;
    rect_scale = [
        (rect_height + 2 * slope_depth) / rect_height,
        (rect_width + 2 * slope_depth) / rect_width
    ];

    translate([0, 0, 0])
        rotate([0, -90, 0])
            union() {
                linear_extrude(height = outer_straight_depth, convexity = 10)
                    translate([0, -rect_width / 2])
                        square([rect_height, rect_width]);

                translate([0, 0, outer_straight_depth])
                    linear_extrude(height = slope_depth, scale = rect_scale, convexity = 10)
                        translate([0, -rect_width / 2])
                            square([rect_height, rect_width]);

                translate([0, 0, outer_straight_depth + slope_depth])
                    linear_extrude(height = inner_straight_depth, convexity = 10)
                        scale(rect_scale)
                            translate([0, -rect_width / 2])
                                square([rect_height, rect_width]);
            }
}

// --- Hex-packing sort helper (quicksort by first element) ---
function _hex_sort(lst) =
    len(lst) <= 1 ? lst :
    let(
        pivot = lst[floor(len(lst) / 2)][0],
        less  = [for (x = lst) if (x[0] <  pivot) x],
        equal = [for (x = lst) if (x[0] == pivot) x],
        more  = [for (x = lst) if (x[0] >  pivot) x]
    )
    concat(_hex_sort(less), equal, _hex_sort(more));

function _magnet_layout(count, span_x, span_y) =
    let(
        factor_candidates = [
            for (cols = [1:count])
            if (count % cols == 0)
            let(
                rows = count / cols,
                gap_x = (span_x - cols * magnet_cav_d) / (cols + 1),
                gap_y = (span_y - rows * magnet_cav_d) / (rows + 1),
                valid = gap_x >= 0 && gap_y >= 0,
                // Prioritise equal gap in X/Y, then prefer larger minimum gap.
                score = abs(gap_x - gap_y) - min(gap_x, gap_y) / 1000
            )
            if (valid)
            [score, cols, rows, gap_x, gap_y]
        ]
    )
    (len(factor_candidates) > 0)
        ? _hex_sort(factor_candidates)[0]
        : [0, 1, count,
           max(0, (span_x - magnet_cav_d) / 2),
           max(0, (span_y - count * magnet_cav_d) / (count + 1))];

module rectangular_bin() {
    difference() {
        union() {
            // Main bin shell
            translate([outer_front_x, -outer_width / 2, 0])
                if (corner_type == "rounded")
                    rounded_box_front_back(outer_depth, outer_width, height, bin_corner_radius, back_corner_r, $fn = 48);
                else if (corner_type == "chamfered")
                    chamfered_box(outer_depth, outer_width, height, chamfer_outer_leg);
                else
                    cube([outer_depth, outer_width, height]);

            // Rear mounting pad
            // The rounded pad is cut from the shell's own outline, extended to the pad height, so its
            // corners follow the shell wall exactly (same radius, centre and facets) without a step.
            if (corner_type == "rounded")
                intersection() {
                    translate([outer_front_x, -outer_width / 2, 0])
                        rounded_box_front_back(outer_depth, outer_width, cube_height, bin_corner_radius, back_corner_r, $fn = 48);
                    translate([cube_x, -cube_width / 2, 0])
                        cube([cube_depth, cube_width, cube_height]);
                }
            else
                translate([cube_x, -cube_width / 2, 0])
                    cube([cube_depth, cube_width, cube_height]);
        }

        // Inner cavity, minus the ribs of the Gridfinity grid
        difference() {
            translate([inner_cavity_front_x, -bin_inner_width / 2, bottom_thickness_safe])
                if (corner_type == "rounded")
                    rounded_box_front_back(bin_inner_depth, bin_inner_width, bin_inner_height + 0.01, cavity_corner_r, cavity_back_corner_r, $fn = 48);
                else if (corner_type == "chamfered")
                    chamfered_box(bin_inner_depth, bin_inner_width, bin_inner_height + 0.01, cavity_chamfer);
                else
                    cube([bin_inner_depth, bin_inner_width, bin_inner_height + 0.01]);
            if (gridfinity_grid_floor)
                gridfinity_floor_ribs();
        }

        // Optional U-shaped opening on the front wall. The cut runs 1 mm into the cavity: the
        // polygonal rounded cavity puts the inner wall face up to 0.19 mm behind its nominal place,
        // which would otherwise leave a thin film across the notch.
        if (notch_enabled)
            translate([outer_front_x - 0.01, -notch_width / 2, bottom_thickness_safe])
                cube([front_wall_thickness + (gridfinity_grid_floor ? 3 : 1.01), notch_width, height - bottom_thickness_safe + 0.02]);

        // Optional bottom slot extension from front wall towards the centre
        if (notch_enabled && extend_notch)
            translate([outer_front_x - 0.01, -notch_width / 2, -0.01])
                cube([extended_notch_depth_safe + 0.02, notch_width, bottom_thickness_safe + floor_grid_height + 0.02]);

        // Bottom pattern
        if (bottom_type == "honeycomb")
            honeycomb_bottom_negative();
        else if (bottom_type == "perforated")
            perforated_bottom_negative();
        else if (bottom_type == "multiboard" && multiboard_simplicity)
            mb_simplicity_bottom_holes_negative();
        else if (bottom_type == "multiboard") {
            multiboard_bottom_open_negative();
            multiboard_bottom_holes_negative();
        }

        if (front_wall_type == "honeycomb")
            front_wall_honeycomb_negative();
        else if (front_wall_type == "perforated")
            front_wall_perforated_negative();
        else if (front_wall_type == "multiboard" && multiboard_simplicity)
            mb_simplicity_front_wall_holes_negative();
        else if (front_wall_type == "multiboard") {
            front_wall_multiboard_open_negative();
            front_wall_multiboard_holes_negative();
        }

        if (left_wall_type == "honeycomb")
            left_wall_honeycomb_negative();
        else if (left_wall_type == "perforated")
            left_wall_perforated_negative();
        else if (left_wall_type == "multiboard" && multiboard_simplicity)
            mb_simplicity_left_wall_holes_negative();
        else if (left_wall_type == "multiboard") {
            left_wall_multiboard_open_negative();
            left_wall_multiboard_holes_negative();
        }

        if (right_wall_type == "honeycomb")
            right_wall_honeycomb_negative();
        else if (right_wall_type == "perforated")
            right_wall_perforated_negative();
        else if (right_wall_type == "multiboard" && multiboard_simplicity)
            mb_simplicity_right_wall_holes_negative();
        else if (right_wall_type == "multiboard") {
            right_wall_multiboard_open_negative();
            right_wall_multiboard_holes_negative();
        }

        if (front_wall_type == "magnets" && magnets > 0) {
            wall_offset = 1;
            span_y = bin_inner_width - 2 * wall_offset;
            span_z = bin_inner_height - 2 * wall_offset;

            if (magnets == 1) {
                front_mag_y = 0;
                front_mag_z = bottom_thickness_safe + bin_inner_height / 2;
                if (magnet_mounting == "top")
                    translate([inner_cavity_front_x + 0.01, front_mag_y, front_mag_z])
                        rotate([0, -90, 0])
                            cylinder(h = magnet_cav_h + 0.02, d = magnet_cav_d, $fn = 64);
                else if (magnet_mounting == "enclosed")
                    translate([outer_front_x + (front_wall_thickness - magnet_cav_h) / 2, front_mag_y, front_mag_z])
                        rotate([0, 90, 0])
                            cylinder(h = magnet_cav_h, d = magnet_cav_d, $fn = 64);
                else
                    translate([outer_front_x - 0.01, front_mag_y, front_mag_z])
                        rotate([0, 90, 0])
                            cylinder(h = magnet_cav_h + 0.02, d = magnet_cav_d, $fn = 64);
            } else {
                best = _magnet_layout(magnets, span_y, span_z);
                cols = best[1];
                rows = best[2];
                gap_y = best[3];
                gap_z = best[4];
                y_start = -span_y / 2 + gap_y + magnet_cav_d / 2;
                z_start = bottom_thickness_safe + (bin_inner_height - span_z) / 2 + gap_z + magnet_cav_d / 2;

                for (row = [0:rows - 1])
                    for (col = [0:cols - 1]) {
                        mag_y = y_start + col * (magnet_cav_d + gap_y);
                        mag_z = z_start + row * (magnet_cav_d + gap_z);
                        if (magnet_mounting == "top")
                            translate([inner_cavity_front_x + 0.01, mag_y, mag_z])
                                rotate([0, -90, 0])
                                    cylinder(h = magnet_cav_h + 0.02, d = magnet_cav_d, $fn = 64);
                        else if (magnet_mounting == "enclosed")
                            translate([outer_front_x + (front_wall_thickness - magnet_cav_h) / 2, mag_y, mag_z])
                                rotate([0, 90, 0])
                                    cylinder(h = magnet_cav_h, d = magnet_cav_d, $fn = 64);
                        else
                            translate([outer_front_x - 0.01, mag_y, mag_z])
                                rotate([0, 90, 0])
                                    cylinder(h = magnet_cav_h + 0.02, d = magnet_cav_d, $fn = 64);
                    }
            }
        }

        if (left_wall_type == "magnets" && magnets > 0) {
            wall_offset = 1;
            span_x = bin_inner_depth - 2 * wall_offset;
            span_z = bin_inner_height - 2 * wall_offset;

            if (magnets == 1) {
                left_mag_x = side_rail_mid_x;
                left_mag_z = bottom_thickness_safe + bin_inner_height / 2;
                if (magnet_mounting == "top")
                    translate([left_mag_x, -bin_inner_width / 2 + 0.01, left_mag_z])
                        rotate([90, 0, 0])
                            cylinder(h = magnet_cav_h + 0.02, d = magnet_cav_d, $fn = 64);
                else if (magnet_mounting == "enclosed")
                    translate([left_mag_x, -outer_width / 2 + (side_wall_thickness - magnet_cav_h) / 2, left_mag_z])
                        rotate([-90, 0, 0])
                            cylinder(h = magnet_cav_h, d = magnet_cav_d, $fn = 64);
                else
                    translate([left_mag_x, -outer_width / 2 - 0.01, left_mag_z])
                        rotate([-90, 0, 0])
                            cylinder(h = magnet_cav_h + 0.02, d = magnet_cav_d, $fn = 64);
            } else {
                best = _magnet_layout(magnets, span_x, span_z);
                cols = best[1];
                rows = best[2];
                gap_x = best[3];
                gap_z = best[4];
                x_start = side_rail_mid_x - span_x / 2 + gap_x + magnet_cav_d / 2;
                z_start = bottom_thickness_safe + (bin_inner_height - span_z) / 2 + gap_z + magnet_cav_d / 2;

                for (row = [0:rows - 1])
                    for (col = [0:cols - 1]) {
                        mag_x = x_start + col * (magnet_cav_d + gap_x);
                        mag_z = z_start + row * (magnet_cav_d + gap_z);
                        if (magnet_mounting == "top")
                            translate([mag_x, -bin_inner_width / 2 + 0.01, mag_z])
                                rotate([90, 0, 0])
                                    cylinder(h = magnet_cav_h + 0.02, d = magnet_cav_d, $fn = 64);
                        else if (magnet_mounting == "enclosed")
                            translate([mag_x, -outer_width / 2 + (side_wall_thickness - magnet_cav_h) / 2, mag_z])
                                rotate([-90, 0, 0])
                                    cylinder(h = magnet_cav_h, d = magnet_cav_d, $fn = 64);
                        else
                            translate([mag_x, -outer_width / 2 - 0.01, mag_z])
                                rotate([-90, 0, 0])
                                    cylinder(h = magnet_cav_h + 0.02, d = magnet_cav_d, $fn = 64);
                    }
            }
        }

        if (right_wall_type == "magnets" && magnets > 0) {
            wall_offset = 1;
            span_x = bin_inner_depth - 2 * wall_offset;
            span_z = bin_inner_height - 2 * wall_offset;

            if (magnets == 1) {
                right_mag_x = side_rail_mid_x;
                right_mag_z = bottom_thickness_safe + bin_inner_height / 2;
                if (magnet_mounting == "top")
                    translate([right_mag_x, bin_inner_width / 2 - 0.01, right_mag_z])
                        rotate([-90, 0, 0])
                            cylinder(h = magnet_cav_h + 0.02, d = magnet_cav_d, $fn = 64);
                else if (magnet_mounting == "enclosed")
                    translate([right_mag_x, outer_width / 2 - (side_wall_thickness - magnet_cav_h) / 2, right_mag_z])
                        rotate([90, 0, 0])
                            cylinder(h = magnet_cav_h, d = magnet_cav_d, $fn = 64);
                else
                    translate([right_mag_x, outer_width / 2 + 0.01, right_mag_z])
                        rotate([90, 0, 0])
                            cylinder(h = magnet_cav_h + 0.02, d = magnet_cav_d, $fn = 64);
            } else {
                best = _magnet_layout(magnets, span_x, span_z);
                cols = best[1];
                rows = best[2];
                gap_x = best[3];
                gap_z = best[4];
                x_start = side_rail_mid_x - span_x / 2 + gap_x + magnet_cav_d / 2;
                z_start = bottom_thickness_safe + (bin_inner_height - span_z) / 2 + gap_z + magnet_cav_d / 2;

                for (row = [0:rows - 1])
                    for (col = [0:cols - 1]) {
                        mag_x = x_start + col * (magnet_cav_d + gap_x);
                        mag_z = z_start + row * (magnet_cav_d + gap_z);
                        if (magnet_mounting == "top")
                            translate([mag_x, bin_inner_width / 2 - 0.01, mag_z])
                                rotate([-90, 0, 0])
                                    cylinder(h = magnet_cav_h + 0.02, d = magnet_cav_d, $fn = 64);
                        else if (magnet_mounting == "enclosed")
                            translate([mag_x, outer_width / 2 - (side_wall_thickness - magnet_cav_h) / 2, mag_z])
                                rotate([90, 0, 0])
                                    cylinder(h = magnet_cav_h, d = magnet_cav_d, $fn = 64);
                        else
                            translate([mag_x, outer_width / 2 + 0.01, mag_z])
                                rotate([90, 0, 0])
                                    cylinder(h = magnet_cav_h + 0.02, d = magnet_cav_d, $fn = 64);
                    }
            }
        }

        // Magnet cavities in the bottom using rectangular packing
        if (effective_magnets > 0) {
            magnet_z = (magnet_mounting == "top")      ? bottom_thickness_safe - magnet_cav_h :
                       (magnet_mounting == "enclosed") ? (bottom_thickness_safe - magnet_cav_h - magnet_embed_depth) :
                       /* bottom */                      0;
            // Pockets that open at the top also go through the ribs of the Gridfinity grid.
            pocket_h = magnet_cav_h + (magnet_mounting == "top" ? floor_grid_height : 0);
            if (effective_magnets == 1) {
                translate([0, 0, magnet_z])
                    cylinder(h = pocket_h, d = magnet_cav_d, $fn = 64);
            } else {
                wall_offset = 1;
                span_x = bin_inner_depth - 2 * wall_offset;
                span_y = bin_inner_width - 2 * wall_offset;
                best = _magnet_layout(effective_magnets, span_x, span_y);
                cols = best[1];
                rows = best[2];
                gap_x = best[3];
                gap_y = best[4];
                x_start = -span_x / 2 + gap_x + magnet_cav_d / 2;
                y_start = -span_y / 2 + gap_y + magnet_cav_d / 2;

                for (row = [0:rows - 1])
                    for (col = [0:cols - 1])
                        translate([x_start + col * (magnet_cav_d + gap_x), y_start + row * (magnet_cav_d + gap_y), magnet_z])
                            cylinder(h = pocket_h, d = magnet_cav_d, $fn = 64);
            }
        }

        if (mounting_system == "rails_lite_multibin") {
            for (col = [0:rail_cols - 1]) {
                y_off = (col - (rail_cols - 1) / 2) * rail_spacing_x;
                translate([cube_x + cube_depth, y_off, rail_mount_z])
                    rotate([90, 0, -90])
                        lite_multipoint_rail_negative(1);
            }
        } else if (mounting_system == "multiconnect") {
            for (col = [0:peg_cols - 1]) {
                y_off = (col - (peg_cols - 1) / 2) * peg_spacing_x;
                translate([cube_x + cube_depth - 5 * slot_tolerance + 0.73, y_off, cube_height - 5.5 - 10.15 * slot_tolerance])
                    rotate([0, 0, 90])
                        slotTool(cube_height);
            }
        } else if (mounting_system == "screws") {
            for (col = [0:screw_cols - 1]) {
                y_off = (col - (screw_cols - 1) / 2) * screw_spacing_x;
                translate([0, y_off, 0]) {
                    for (row = [0:screw_row_count - 1]) {
                        z_pos = screw_top_row_z - row * peg_spacing_effective;
                        screw_hole_negative(z_pos);
                        screw_head_negative(z_pos);
                    }
                }
            }
        }

        if (front_wall_type == "rails_lite_multibin") {
            for (col = [0:front_rail_cols - 1]) {
                y_off = (col - (front_rail_cols - 1) / 2) * front_rail_spacing_x;
                translate([outer_front_x, y_off, rail_mount_z])
                    rotate([90, 0, 90])
                        lite_multipoint_rail_negative(1);
            }
        }

        if (left_wall_type == "rails_lite_multibin") {
            for (col = [0:side_rail_cols - 1]) {
                x_off = side_rail_mid_x + (col - (side_rail_cols - 1) / 2) * side_rail_spacing_x;
                translate([x_off, -outer_width / 2, rail_mount_z])
                    rotate([90, 0, 180])
                        lite_multipoint_rail_negative(1);
            }
        }

        if (right_wall_type == "rails_lite_multibin") {
            for (col = [0:side_rail_cols - 1]) {
                x_off = side_rail_mid_x + (col - (side_rail_cols - 1) / 2) * side_rail_spacing_x;
                translate([x_off, outer_width / 2, rail_mount_z])
                    rotate([90, 0, 0])
                        lite_multipoint_rail_negative(1);
            }
        }

        if (front_wall_type == "multiconnect") {
            for (col = [0:front_peg_cols - 1]) {
                y_off = (col - (front_peg_cols - 1) / 2) * front_peg_spacing_x;
                translate([outer_front_x + 5 * slot_tolerance - 0.73, y_off, cube_height - 5.5 - 10.15 * slot_tolerance])
                    rotate([0, 0, -90])
                        slotTool(cube_height);
            }
        }

        if (left_wall_type == "multiconnect") {
            for (col = [0:side_peg_cols - 1]) {
                x_off = side_rail_mid_x + (col - (side_peg_cols - 1) / 2) * side_peg_spacing_x;
                translate([x_off, -outer_width / 2 + 5 * slot_tolerance - 0.73, cube_height - 5.5 - 10.15 * slot_tolerance])
                    rotate([0, 0, 0])
                        slotTool(cube_height);
            }
        }

        if (right_wall_type == "multiconnect") {
            for (col = [0:side_peg_cols - 1]) {
                x_off = side_rail_mid_x + (col - (side_peg_cols - 1) / 2) * side_peg_spacing_x;
                translate([x_off, outer_width / 2 - 5 * slot_tolerance + 0.73, cube_height - 5.5 - 10.15 * slot_tolerance])
                    rotate([0, 0, 180])
                        slotTool(cube_height);
            }
        }

        if (front_wall_type == "screws") {
            for (col = [0:front_screw_cols - 1]) {
                y_off = (col - (front_screw_cols - 1) / 2) * front_screw_spacing_x;
                for (row = [0:wall_screw_row_count - 1]) {
                    z_pos = wall_screw_top_row_z - row * peg_spacing_effective;
                    // Through-hole from front outer wall face inward.
                    translate([outer_front_x - 0.01, y_off, z_pos])
                        rotate([0, 90, 0])
                            cylinder(h = front_wall_thickness + 0.02, d = screw_hole_width, $fn = 48);
                    // Counterbore on the outside face.
                    translate([outer_front_x - 0.01, y_off, z_pos])
                        rotate([0, 90, 0])
                            cylinder(h = screw_head_slot_depth + 0.02, d = screw_head_hole_width, $fn = 48);
                }
            }
        }

        if (left_wall_type == "screws") {
            for (col = [0:side_screw_cols - 1]) {
                x_off = side_rail_mid_x + (col - (side_screw_cols - 1) / 2) * side_screw_spacing_x;
                for (row = [0:wall_screw_row_count - 1]) {
                    z_pos = wall_screw_top_row_z - row * peg_spacing_effective;
                    // Through-hole from left outer wall face inward.
                    translate([x_off, -outer_width / 2 - 0.01, z_pos])
                        rotate([-90, 0, 0])
                            cylinder(h = side_wall_thickness + 0.02, d = screw_hole_width, $fn = 48);
                    // Counterbore on the outside face.
                    translate([x_off, -outer_width / 2 - 0.01, z_pos])
                        rotate([-90, 0, 0])
                            cylinder(h = screw_head_slot_depth + 0.02, d = screw_head_hole_width, $fn = 48);
                }
            }
        }

        if (right_wall_type == "screws") {
            for (col = [0:side_screw_cols - 1]) {
                x_off = side_rail_mid_x + (col - (side_screw_cols - 1) / 2) * side_screw_spacing_x;
                for (row = [0:wall_screw_row_count - 1]) {
                    z_pos = wall_screw_top_row_z - row * peg_spacing_effective;
                    // Through-hole from right outer wall face inward.
                    translate([x_off, outer_width / 2 + 0.01, z_pos])
                        rotate([90, 0, 0])
                            cylinder(h = side_wall_thickness + 0.02, d = screw_hole_width, $fn = 48);
                    // Counterbore on the outside face.
                    translate([x_off, outer_width / 2 + 0.01, z_pos])
                        rotate([90, 0, 0])
                            cylinder(h = screw_head_slot_depth + 0.02, d = screw_head_hole_width, $fn = 48);
                }
            }
        }
    }
}

// One color for all parts. Without it OpenSCAD gives cut faces a second color in 3MF files, and
// slicers then assign those faces to a second filament.
part_color = "#F9D72C";

make_bin = !(lid_enabled && lid_only);

color(part_color)
    if (make_bin)
        rectangular_bin();

color(part_color)
    if (lid_enabled && gridfinity_lid)
        gridfinity_tray_print_position()
            gridfinity_tray();
    else if (lid_enabled)
        lid_print_position()
            lid();

color(part_color)
    if (make_bin)
        back_fittings();

// --- Gridfinity ---
// Outline of a centered rounded rectangle, counterclockwise, with 13 points per corner.
function gf_outline(size, r) =
    [for (corner = [0:3], step = [0:12])
        let(angle = corner * 90 + step * 7.5,
            center = [(corner == 0 || corner == 3) ? 1 : -1, corner < 2 ? 1 : -1])
        [center.x * (size.x / 2 - r) + r * cos(angle), center.y * (size.y / 2 - r) + r * sin(angle)]];

// Solid through a profile of [inset, z] points: at each z the outline size, inset per side. This is one
// polyhedron on purpose: stacking thin slices leaves slivers, and the OpenSCAD version of the web
// customizer then closes some grid pockets with stray faces.
module gf_profile(size, r, profile) {
    n = 52;
    top = len(profile) - 1;
    polyhedron(
        points = [for (p = profile, q = gf_outline(size - 2 * [p[0], p[0]], r - p[0])) [q.x, q.y, p[1]]],
        faces = concat(
            [[for (i = [0:n - 1]) i]],
            [for (k = [0:top - 1], i = [0:n - 1])
                [k * n + i, (k + 1) * n + i, (k + 1) * n + (i + 1) % n, k * n + (i + 1) % n]],
            [[for (i = [n - 1:-1:0]) top * n + i]]));
}

// Start and length in mm of each cell along an axis; a half unit comes first when half_first is set, else last.
function gf_cells(units, half_first) =
    let(whole = floor(units), half = units - whole,
        shift = (half_first && half > 0) ? gf_pitch / 2 : 0)
    concat([for (i = [0:1:whole - 1]) [shift + i * gf_pitch, gf_pitch]],
           half > 0 ? [[half_first ? 0 : whole * gf_pitch, gf_pitch / 2]] : []);

// Pockets of the grid, in bin coordinates; z = 0 is the floor a bin stands on. Half units go to the
// front and to the +y side.
module gf_grid_pockets() {
    for (cx = gf_cells(gf_units_x, true), cy = gf_cells(gf_units_y, false))
        translate([inner_cavity_front_x + cx[0] + cx[1] / 2, -bin_inner_width / 2 + cy[0] + cy[1] / 2, 0])
            gf_profile([cx[1], cy[1]], gf_cell_corner_r,
                [[2.85, 0], [2.15, 0.7], [2.15, 2.5], [0.25, gf_grid_height], [0.25, gf_grid_height + 1]]);
}

// The ribs reach 1 mm into the walls, so they are one solid with them.
module gridfinity_floor_ribs() {
    difference() {
        translate([inner_cavity_front_x - 1, -bin_inner_width / 2 - 1, bottom_thickness_safe - 1])
            cube([bin_inner_depth + 2, bin_inner_width + 2, gf_grid_height + 1]);
        translate([0, 0, bottom_thickness_safe])
            gf_grid_pockets();
    }
}

// Tray that sits on the bin, with a grid on top. z = 0 is the underside of the feet. Half-unit feet
// fit on any mix of whole and half bins inside; in an empty bin the sloped underside rests on the rim.
gf_tray_overhang = min(3, wall_thickness, side_wall_thickness, front_wall_thickness);
gf_tray_floor_z = gf_foot_height + max(1, lid_thickness);
gf_tray_height = gf_tray_floor_z + gf_grid_height;
gf_tray_seat_z = gf_foot_height + gf_bin_gap / 2;  // height that meets the inner edge of the rim
gf_tray_back_x = lid_has_raised_back ? inner_cavity_back_x - 0.15 : inner_cavity_back_x + gf_tray_overhang;

module gridfinity_tray() {
    half = gf_pitch / 2;
    center_x = (inner_cavity_front_x + inner_cavity_back_x) / 2;
    body = [bin_inner_depth, bin_inner_width] - [gf_bin_gap, gf_bin_gap];
    slope = gf_tray_overhang + gf_bin_gap / 2;
    difference() {
        union() {
            for (i = [0:gf_units_x * 2 - 1], j = [0:gf_units_y * 2 - 1])
                translate([inner_cavity_front_x + (i + 0.5) * half, -bin_inner_width / 2 + (j + 0.5) * half, 0])
                    gf_profile([half - gf_bin_gap, half - gf_bin_gap], gf_bin_corner_r,
                        [[2.95, 0], [2.15, 0.8], [2.15, 2.6], [0, gf_foot_height], [0, gf_foot_height + 0.5]]);
            // Plate: 45 degree slope out to the overhang, straight above it, cut off in front of a raised back.
            intersection() {
                translate([center_x, 0, 0])
                    gf_profile(body, gf_bin_corner_r,
                        [[0, gf_foot_height], [-slope, gf_foot_height + slope], [-slope, gf_tray_height]]);
                translate([outer_front_x - 10, -outer_width / 2 - 10, 0])
                    cube([gf_tray_back_x - outer_front_x + 10, outer_width + 20, gf_tray_height + 1]);
            }
        }
        translate([0, 0, gf_tray_floor_z])
            gf_grid_pockets();
    }
}

// The tray prints as it is used, on its feet, next to the bin along its shorter side.
module gridfinity_tray_print_position() {
    if (lid_in_front)
        translate([outer_front_x - lid_gap - gf_tray_back_x, 0, 0]) children();
    else
        translate([0, outer_width + lid_gap, 0]) children();
}

// --- Lid ---
// Outer outline of the shell in 2D, in bin coordinates.
module shell_outline_2d() {
    translate([outer_front_x, -outer_width / 2])
        if (corner_type == "rounded")
            projection() rounded_box_front_back(outer_depth, outer_width, 1, bin_corner_radius, back_corner_r, $fn = 48);
        else if (corner_type == "chamfered")
            projection() chamfered_box(outer_depth, outer_width, 1, chamfer_outer_leg);
        else
            square([outer_depth, outer_width]);
}

// Cavity outline in 2D, in bin coordinates; same modules and $fn as the cavity, so the facets line up.
module cavity_outline_2d() {
    translate([inner_cavity_front_x, -bin_inner_width / 2])
        if (corner_type == "rounded")
            projection() rounded_box_front_back(bin_inner_depth, bin_inner_width, 1, cavity_corner_r, cavity_back_corner_r, $fn = 48);
        else if (corner_type == "chamfered")
            projection() chamfered_box(bin_inner_depth, bin_inner_width, 1, cavity_chamfer);
        else
            square([bin_inner_depth, bin_inner_width]);
}

// The lid as it sits on the bin: the top plate from z = 0 to lid_thickness, the skirt below it.
module lid() {
    // Top plate: the shell outline, cut off in front of the raised back on low bins, plus the grip tab.
    linear_extrude(height = lid_thickness)
        union() {
            intersection() {
                shell_outline_2d();
                translate([outer_front_x - 1, -outer_width / 2 - 1])
                    square([lid_plate_back_x - outer_front_x + 1, outer_width + 2]);
            }
            if (lid_tab) {
                tab_r = min(2, lid_tab_length / 2);
                hull()
                    for (y = [-1, 1])
                        translate([outer_front_x - lid_tab_length + tab_r, y * (lid_tab_width / 2 - tab_r)])
                            circle(r = tab_r, $fn = 24);
                translate([outer_front_x - lid_tab_length + tab_r, -lid_tab_width / 2])
                    square([lid_tab_length - tab_r + 1, lid_tab_width]);
            }
        }
    // Skirt: a thin ring along the cavity wall, lid_clearance smaller per side, open at the back
    // when the bin has a raised back. It overlaps the top plate by 0.01 mm so both form one solid.
    if (lid_skirt_depth_safe > 0)
        translate([0, 0, -lid_skirt_depth_safe])
            linear_extrude(height = lid_skirt_depth_safe + 0.01)
                intersection() {
                    difference() {
                        offset(delta = -lid_clearance) cavity_outline_2d();
                        offset(delta = -lid_clearance - lid_skirt_thickness) cavity_outline_2d();
                    }
                    translate([outer_front_x - 1, -outer_width / 2 - 1])
                        square([lid_skirt_back_x - outer_front_x + 1, outer_width + 2]);
                }
}

// Turns the lid upside down (top plate on the bed) and puts it next to the bin along its shorter side.
module lid_print_position() {
    if (lid_in_front)
        translate([outer_front_x - lid_gap - lid_plate_back_x, 0, lid_thickness])
            rotate([180, 0, 0])
                children();
    else
        translate([0, outer_width + lid_gap, lid_thickness])
            rotate([180, 0, 0])
                children();
}

// --- J-hook module ---
// Tapered from hook_d (base) to peg_d_tip (tip), interpolated by cumulative path length.
// Helper: diameter at cumulative distance s along total path
function jhook_d(s, total) = hook_d + (peg_d_tip - hook_d) * s / total;

module j_hook() {
    R          = hook_bend_r;
    A          = hook_angle;
    arc_len    = R * A * PI / 180;
    path_total = hook_peg_length + arc_len + hook_tip_h;

    // Long horizontal leg
    hull() {
        sphere(d = jhook_d(0, path_total), $fn = 32);
        translate([hook_peg_length, 0, 0])
            sphere(d = jhook_d(hook_peg_length, path_total), $fn = 32);
    }
    // Bend: 10 pairwise hull segments, diameter interpolated by arc length
    for (i = [0:9]) {
        let(
            a1 = A * i / 10,
            a2 = A * (i + 1) / 10,
            s1 = hook_peg_length + R * a1 * PI / 180,
            s2 = hook_peg_length + R * a2 * PI / 180
        ) hull() {
            translate([hook_peg_length + R * sin(a1), 0, R * (1 - cos(a1))])
                sphere(d = jhook_d(s1, path_total), $fn = 32);
            translate([hook_peg_length + R * sin(a2), 0, R * (1 - cos(a2))])
                sphere(d = jhook_d(s2, path_total), $fn = 32);
        }
    }
    // Short leg: tangent direction at arc exit, tapers to peg_d_tip at tip
    let(
        arc_x   = hook_peg_length + R * sin(A),
        arc_z   = R * (1 - cos(A)),
        s_start = hook_peg_length + arc_len
    ) hull() {
        translate([arc_x, 0, arc_z])
            sphere(d = jhook_d(s_start, path_total), $fn = 32);
        translate([arc_x + hook_tip_h * cos(A), 0, arc_z + hook_tip_h * sin(A)])
            sphere(d = peg_d_tip, $fn = 32);
    }
}

// --- Multiboard snap connect module (from snapBackerGenerator.scad) ---
// Original MultiBoard snap (same geometry as snapConnectBacker from the original MultiBoard
// snap files, with offset = 0), built from plain OpenSCAD primitives. The BOSL2 version nests
// attachable() calls several levels deep, which runs out of stack in Safari's WebAssembly build
// of OpenSCAD ("Maximum call stack size exceeded"). Centered on the origin, front face at z = 3.1.
mb_snap_r = 11.4465; // octagon circumradius of the snap base
mb_snap_bumpout_profile = [[0, 0], [0, -2.237], [0.426687, -1.87897], [0.50197, -1.80033], [0.558447, -1.70725],
                           [0.593441, -1.60416], [0.605293, -1.49595], [0.605293, -1.24395]];
// Heavy-weight hook profile (v0..v8). Edge vi -> v(i+1) is face i+1 in debug mode.
mb_snap_heavy_profile = [[-0.55, -0.28], [0.45, -0.18], [1.86, -0.75], [3.58, -2.55], [2.46, -3.6],
                         [1.63, -4.56], [0.32, -1.95], [-1.56, -1.95], [0, 0.45]];

module mb_original_snap(holding_tolerance = 1, snap_type = "normal", debug_heavy_faces = false) {
    sides = (snap_type == "normal") ? [0, 90, 180, 270] : [0, 180]; // bumpouts and cutouts
    side_len = 2 * mb_snap_r * sin(22.5);
    translate([0, 0, -3.1]) {
        if (snap_type == "moderate_weight")
            translate([0, mb_snap_r * cos(22.5) + 0.425, 0])
                rotate([90, 0, 0]) rotate([0, 90, 0])
                    linear_extrude(height = side_len, center = true, convexity = 10)
                        polygon(points = [[-0.425, 0], [0.425, 0], [-0.425, 2]]);
        if (snap_type == "heavy_weight")
            translate([0, mb_snap_r * cos(22.5) + 1.425, -2.4])
                rotate([-90, 0, 0]) rotate([0, 90, 0])
                    if (debug_heavy_faces) {
                        face_colors = ["red", "orange", "yellow", "lime", "cyan", "deepskyblue", "blue", "magenta", "white"];
                        color([0, 0.6, 0, 0.45])
                            linear_extrude(height = side_len, center = true, convexity = 10)
                                offset(r = 0.36) offset(delta = -0.36) polygon(points = mb_snap_heavy_profile);
                        for (i = [0:len(mb_snap_heavy_profile) - 1]) {
                            p1 = mb_snap_heavy_profile[i];
                            p2 = mb_snap_heavy_profile[(i + 1) % len(mb_snap_heavy_profile)];
                            color(face_colors[i % len(face_colors)]) {
                                linear_extrude(height = side_len, center = true, convexity = 4)
                                    hull() {
                                        translate(p1) circle(r = 0.08, $fn = 12);
                                        translate(p2) circle(r = 0.08, $fn = 12);
                                    }
                                translate([(p1[0] + p2[0]) / 2, (p1[1] + p2[1]) / 2, side_len / 2 + 0.12])
                                    linear_extrude(height = 0.12)
                                        text(str(i + 1), size = 0.75, halign = "center", valign = "center");
                            }
                        }
                    } else {
                        linear_extrude(height = side_len, center = true, convexity = 10)
                            offset(r = 0.36) offset(delta = -0.36) polygon(points = mb_snap_heavy_profile);
                    }
        difference() {
            union() {
                // base and bevel (flat sides on the X and Y axes)
                rotate(22.5) cylinder(h = 4.23, r = mb_snap_r, $fn = 8);
                translate([0, 0, 4.22]) rotate(22.5) cylinder(h = 1.97, r1 = mb_snap_r, r2 = 12.5125, $fn = 8);
                // bumpouts; holding_tolerance scales how far they stick out
                for (a = sides)
                    rotate(a) translate([mb_snap_r - 0.01, 2.5, 2.2335]) rotate([0, 90, 0])
                        translate([0, -1, -0.87]) scale([1, 1, holding_tolerance]) rotate([0, -90, 90])
                            linear_extrude(height = 3) polygon(mb_snap_bumpout_profile);
            }
            // L-shaped cutouts (from the bottom and from the outside) that let the bumpouts flex
            for (a = sides)
                rotate(a) {
                    translate([mb_snap_r - 2.39, -3.5805, -0.01]) cube([0.8, 7.161, 3.4]);
                    translate([mb_snap_r - 1.59, -3.5805, 2.39]) cube([0.8, 7.161, 1]);
                }
        }
    }
}

// --- MultiBoard Simplicity plate holes (measured from the official Medium and Large plates) ---
// A Simplicity plate is solid and 6.2 thick with two kinds of holes. Both profiles are symmetric
// around the middle of the plate, so either face can be the front. z = 0 is one face, z = 6.2 the other.
// Snap holes are on the grid (25 Medium, 50 Large); thread holes sit half a pitch away.
mb_plate_large = (multiboard_plate_grid == "large");
mb_plate_pitch = mb_plate_large ? 50 : 25;
mb_plate_snap_shift = mb_plate_large ? 12.5 : 0;  // a Large hole is a Medium hole with each quadrant moved out 12.5

// Irregular octagon (flat sides at f, diagonal sides at f + 1), each quadrant moved out by s.
function mb_hole_octagon(f, s = 0) = [for (p = mb_simplicity_octagon(f)) [p.x + sign(p.x) * s, p.y + sign(p.y) * s]];

module mb_simplicity_snap_hole(s = 0) {
    t = multiboard_simplicity_plate_thickness;
    // [z, flat-side distance]: 45 degree entry chamfers, narrowest part 19.0 flat-to-flat
    profile = [[-0.02, 10.7], [0, 10.68], [1.2, 9.5], [t - 1.2, 9.5], [t, 10.68], [t + 0.02, 10.7]];
    for (i = [0:len(profile) - 2])
        hull()
            for (r = [profile[i], profile[i + 1]])
                translate([0, 0, r[0]])
                    linear_extrude(height = 0.01)
                        polygon(mb_hole_octagon(r[1], s));
    // V-groove in the four flat sides (21.4 flat-to-flat at the bottom), where the snaps click in
    for (a = [0:90:270])
        rotate([0, 0, a])
            translate([s, 0, 0])
                rotate([90, 0, 0])
                    linear_extrude(height = 2 * (5.4 + s), center = true)  // 0.05 past the corner, so the faces do not touch
                        polygon([[9.0, 1.6], [9.5, 1.6], [10.7, 2.8], [10.7, 3.4], [9.5, 4.6], [9.0, 4.6]]);
    // corner pockets (4.0 wide, 1.2 deep) for the ribs of the hooked snaps
    for (q = [[1, 1], [-1, 1], [-1, -1], [1, -1]])
        translate([q.x * s, q.y * s, 0])
            rotate([0, 0, atan2(q.y, q.x)])
                rotate([90, 0, 0])
                    linear_extrude(height = 4, center = true)
                        polygon([[10, 1.7], [10.4, 1.7], [10.7, 2.0], [11.7, 2.0], [11.7, 4.2], [10.7, 4.2], [10.4, 4.5], [10, 4.5]]);
}

module mb_simplicity_thread_hole() {
    t = multiboard_simplicity_plate_thickness;
    $fn = 32;
    // 9.35 counterbore, 45 degree chamfer down to the 6.0 minor diameter
    rotate_extrude()
        polygon([[0, -0.02], [4.675, -0.02], [4.675, 0.3], [3.0, 1.975], [3.0, t - 1.975], [4.675, t - 0.3], [4.675, t + 0.02], [0, t + 0.02]]);
    // thread: 7.0 major diameter, pitch 3 (unchanged from the original plates)
    if (!$preview)
        intersection() {
            translate([0, 0, -0.02])
                cylinder(h = t + 0.04, r = 4);
            translate([0, 0, -1.25])
                multiboard_trapz_thread(7, 6, 0.77, 2.5, thread_len = t + 2.5, pitch = 3);
        }
}

// All holes of a plate whose center area is within [-half_x, half_x] x [-half_y, half_y].
module mb_simplicity_hole_grid(half_x, half_y) {
    snap_r = 12 + mb_plate_snap_shift;
    nx = ceil(half_x / mb_plate_pitch) + 1;
    ny = ceil(half_y / mb_plate_pitch) + 1;
    for (i = [-nx:nx], j = [-ny:ny]) {
        if (abs(i * mb_plate_pitch) < half_x + snap_r && abs(j * mb_plate_pitch) < half_y + snap_r)
            translate([i * mb_plate_pitch, j * mb_plate_pitch, 0])
                mb_simplicity_snap_hole(mb_plate_snap_shift);
        if (abs((i + 0.5) * mb_plate_pitch) < half_x + 5 && abs((j + 0.5) * mb_plate_pitch) < half_y + 5)
            translate([(i + 0.5) * mb_plate_pitch, (j + 0.5) * mb_plate_pitch, 0])
                mb_simplicity_thread_hole();
    }
}

// Plate holes clipped to a rectangle, in the plate frame (z = 0 to 6.2).
module mb_simplicity_holes_in_rect(half_x, half_y) {
    if (half_x > 0 && half_y > 0)
        intersection() {
            translate([-half_x, -half_y, -0.01])
                cube([2 * half_x, 2 * half_y, multiboard_simplicity_plate_thickness + 0.02]);
            mb_simplicity_hole_grid(half_x, half_y);
        }
}

// Simplicity MultiBoard bottom and walls: solid 6.2 plates with snap and thread holes, clipped to the pattern area.
module mb_simplicity_bottom_holes_negative() {
    difference() {
        mb_simplicity_holes_in_rect(multiboard_fill_half_x, multiboard_fill_half_y);
        if (notch_enabled && extend_notch)
            extended_notch_bottom_keepout_negative();
    }
}

// plate frame -> front wall: plate x = world Y, plate y = world Z, plate z = world X (into the bin)
module mb_simplicity_front_wall_holes_negative() {
    translate([outer_front_x, 0, bottom_thickness_safe + bin_inner_height / 2])
        multmatrix([[0, 0, 1, 0], [1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1]])
            mb_simplicity_holes_in_rect(front_multiboard_fill_half_y, front_multiboard_fill_half_z);
}

// plate frame -> side walls: plate x = world X, plate y = world Z, plate z = world Y
module mb_simplicity_side_wall_holes_negative(wall_y_min) {
    translate([side_rail_mid_x, wall_y_min, bottom_thickness_safe + bin_inner_height / 2])
        multmatrix([[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]])
            mb_simplicity_holes_in_rect(side_multiboard_fill_half_x, side_multiboard_fill_half_z);
}

module mb_simplicity_left_wall_holes_negative() {
    mb_simplicity_side_wall_holes_negative(-outer_width / 2);
}

module mb_simplicity_right_wall_holes_negative() {
    mb_simplicity_side_wall_holes_negative(outer_width / 2 - side_wall_thickness);
}

// --- MultiBoard Simplicity click snap (measured from the official Click Medium Snap 3017308) ---
// Built along +Z: z = 0 sits on the tray wall, z = 6 is the tip that enters the plate first.
// Local +Y is the print-up direction (the bore is a teardrop so it prints without support).
// Irregular octagon: flat sides at distance f from the center, diagonal sides at f + 1.
function mb_simplicity_octagon(f) = let(d = f + 1, c = d * sqrt(2) - f) [
    [f, -c], [f, c], [c, f], [-c, f], [-f, c], [-f, -c], [-c, -f], [c, -f]
];

module mb_simplicity_octagon_slice(f, z) {
    translate([0, 0, z]) linear_extrude(height = 0.01) polygon(mb_simplicity_octagon(f));
}

module mb_simplicity_click_snap(holding_tolerance = 1) {
    // [z, flat-side distance] of the snap body
    body_profile = [[0, 10.5], [1.1, 9.4], [3.1, 9.4], [5.8, 9.143], [5.99, 8.968]];
    bump_h = 0.268 * holding_tolerance;  // click bump height above the 9.4 flat side
    bump_width = 7;
    bump_profile = [[9.0, 1.62], [9.4, 1.62], [9.4 + bump_h, 1.62 + bump_h], [9.33, 3.95], [9.0, 3.95]];
    difference() {
        union() {
            for (i = [0:len(body_profile) - 2])
                hull() {
                    mb_simplicity_octagon_slice(body_profile[i][1], body_profile[i][0]);
                    mb_simplicity_octagon_slice(body_profile[i + 1][1], body_profile[i + 1][0]);
                }
            for (a = [0, 90, 180, 270])
                rotate([0, 0, a])
                    rotate([90, 0, 0])
                        linear_extrude(height = bump_width, center = true)
                            polygon(bump_profile);
        }
        // hollow center, like the official snap, so the walls can flex
        translate([0, 0, -0.01])
            linear_extrude(height = 6.1)
                teardrop2d(r = 7.6, ang = 45, cap_h = 7.7, $fn = 64);
    }
}

// --- MultiBoard Simplicity hooked snap (measured from the official Hooked Medium Snap 3015469) ---
// Same frame as mb_simplicity_click_snap. The hook is on local +Y (up): tilt the tray, hook the top in first,
// then push the bottom in. It carries the load downward, so only the top row of a tray can use it.
// Octagon from the distances of its 8 sides: [right, top-right, top, top-left, left, bottom-left, bottom, bottom-right].
function mb_line_cross(a1, d1, a2, d2) = let(det = cos(a1) * sin(a2) - sin(a1) * cos(a2))
    [(d1 * sin(a2) - d2 * sin(a1)) / det, (cos(a1) * d2 - cos(a2) * d1) / det];

function mb_octagon_from_sides(d) = [
    for (i = [0:7]) mb_line_cross(i * 45, d[i], ((i + 1) % 8) * 45, d[(i + 1) % 8])
];

module mb_simplicity_hooked_snap(holding_tolerance = 1) {
    // [z, side, top diagonal, top, bottom diagonal, bottom]
    body_profile = [
        [0,    10.5, 11.5,   10.5,  11.5,   10.5],
        [1.1,  9.4,  10.4,   9.4,   10.4,   9.4],
        [3.1,  9.4,  10.4,   9.4,   10.4,   9.4],
        [4.34, 9.4,  10.4,   9.4,   10.286, 9.4],
        [4.85, 9.4,  10.4,   9.4,   10.153, 9.158],
        [5.65, 9.4,  10.9,   10.15, 9.782,  8.778],
        [5.99, 9.05, 10.79,  10.1,  9.62,   8.61]
    ];
    hook_profile = [[9.3, 1.5], [9.4, 1.5], [10.6, 2.7], [10.6, 3.45], [9.4, 4.65], [9.3, 4.65]];
    hook_width = 10.62;
    rib_profile = [[10.3, 1.9], [10.4, 1.9], [11.03, 2.55], [11.03, 3.62], [10.4, 4.3], [10.3, 4.3]];
    rib_plan = [[10.3, -2], [10.4, -2], [11.03, -1.38], [11.03, 1.38], [10.4, 2], [10.3, 2]];
    bump_h = 0.47 * holding_tolerance;
    bump_profile = [[9.3, 1.5], [9.4, 1.5], [9.4 + bump_h, 1.5 + bump_h], [9.21 + bump_h, 3.82], [9.4, 4.25], [9.3, 4.25]];
    bump_width = 3;
    difference() {
        union() {
            for (i = [0:len(body_profile) - 2])
                hull()
                    for (r = [body_profile[i], body_profile[i + 1]])
                        translate([0, 0, r[0]])
                            linear_extrude(height = 0.01)
                                polygon(mb_octagon_from_sides([r[1], r[2], r[3], r[2], r[1], r[4], r[5], r[4]]));
            // hook on the top side
            rotate([0, 0, 90])
                rotate([90, 0, 0])
                    linear_extrude(height = hook_width, center = true)
                        polygon(hook_profile);
            // ribs on the top diagonals, into the corner pockets of the hole
            for (a = [45, 135])
                rotate([0, 0, a])
                    intersection() {
                        rotate([90, 0, 0]) linear_extrude(height = 4, center = true) polygon(rib_profile);
                        linear_extrude(height = 6) polygon(rib_plan);
                    }
            // click bump on the bottom side
            rotate([0, 0, -90])
                rotate([90, 0, 0])
                    linear_extrude(height = bump_width, center = true)
                        polygon(bump_profile);
        }
        translate([0, 0, -0.01])
            linear_extrude(height = 6.1)
                teardrop2d(r = 7.6, ang = 45, cap_h = 7.7, $fn = 64);
    }
}

// Rounded box with shave_edge chamfer on the top outer edge.
module chamfered_box(width, depth, height, chamfer_leg) {
    c = max(0.5, chamfer_leg);
    linear_extrude(height = height)
        polygon([
            [c,         0        ],
            [width - c, 0        ],
            [width,     c        ],
            [width,     depth - c],
            [width - c, depth    ],
            [c,         depth    ],
            [0,         depth - c],
            [0,         c        ]
        ]);
}

// Box from [0, 0, 0] to [size_x, size_y, height] with the two front corners (x = 0) rounded by
// r_front and the two back corners (x = size_x) by r_back; a radius of 0 gives a square corner.
module rounded_box_front_back(size_x, size_y, height, r_front, r_back) {
    hull()
        for (corner = [[0, 0, r_front], [0, 1, r_front], [1, 0, r_back], [1, 1, r_back]]) {
            r = corner[2];
            cx = corner[0] == 0 ? r : size_x - r;
            cy = corner[1] == 0 ? r : size_y - r;
            if (r > 0)
                translate([cx, cy, 0])
                    cylinder(r = r, h = height);
            else
                translate([corner[0] * (size_x - 0.01), corner[1] * (size_y - 0.01), 0])
                    cube([0.01, 0.01, height]);
        }
}

module rounded_box(width, depth, height, corner_radius, shave_edge = 0) {
    corner_radius = max(1, corner_radius);
    width = width - 2 * corner_radius;
    depth = depth - 2 * corner_radius;

    corners = [[0, 0, 0], [width, 0, 0], [0, depth, 0], [width, depth, 0]];
    translate([corner_radius, corner_radius, 0])
        hull() {
            for (corner = corners) {
                translate(corner)
                    if (shave_edge > 0) {
                        hull() {
                            cylinder(r = corner_radius, h = height - shave_edge);
                            cylinder(r = corner_radius - shave_edge, h = height);
                        }
                    } else {
                        cylinder(r = corner_radius, h = height);
                    }
            }
        }
}

module skadis_hook() {
    union() {
        translate([0, skadis_hook_depth, 0])
            rotate([90, 0, 0])
                rounded_box(width = skadis_hook_width, depth = skadis_hook_lower_height, height = skadis_hook_depth, corner_radius = 2);

        translate([0, skadis_hook_depth, skadis_hook_lower_height])
            rotate([-90, 0, 0])
                rounded_box(width = skadis_hook_width, depth = skadis_hook_upper_height, height = skadis_hook_depth, corner_radius = 2, shave_edge = skadis_hook_shave);
    }
}

// --- Pegs on the back face of the cube ---
module back_fittings() {
    if (mounting_system == "pegs_round") {
        // top J-hook peg row anchored to the top of the cube
        // top peg Z = cube_height - peg_d_base/2 - peg_offset
        // bottom peg Z = top peg Z - peg_spacing
        for (col = [0:peg_cols - 1]) {
            y_off = (col - (peg_cols - 1) / 2) * peg_spacing_x;
            difference() {
                translate([cube_x + cube_depth, y_off, cube_height - peg_d_base / 2 - peg_offset - peg_spacing_effective])
                    rotate([0, 90, 0])
                        cylinder(h = peg_length, d1 = peg_d_base, d2 = peg_d_tip, $fn = 32);
                cylinder(h = cube_height + 1, d = inner_diameter, $fn = 128);
            }
        }
        // top J-hook peg row
        for (col = [0:peg_cols - 1]) {
            y_off = (col - (peg_cols - 1) / 2) * peg_spacing_x;
            difference() {
                translate([cube_x + cube_depth, y_off, cube_height - peg_d_base / 2 - peg_offset])
                    j_hook();
                cylinder(h = cube_height + 1, d = inner_diameter, $fn = 128);
            }
        }
    } else if (mounting_system == "pegs_multiboard") {
        // one multiboard peg per column; anchored to the top of the cube
        // peg object bounding box Z [0.000, 34.950], so Z offset = cube_height - 34.950
        for (col = [0:peg_cols - 1]) {
            y_off = (col - (peg_cols - 1) / 2) * peg_spacing_x;
            difference() {
                if (multiboard_simplicity)
                    translate([cube_x + cube_depth, y_off, cube_height - 36.8])
                        multiboard_peg_pair(peg_spacing_effective) multiboard_pegclick_mount();
                else
                    translate([cube_x + cube_depth - 1, y_off + 9.664 - 13.4, cube_height - 34.950])
                        multiboard_peg_pair(peg_spacing_effective) multiboard_peg_mounts(1);
                cylinder(h = cube_height + 1, d = inner_diameter, $fn = 128);
            }
        }
    } else if (mounting_system == "push_fit_multiboard") {
        // push-fit pieces tiled on the cube wall using their 13.5 mm footprint
        for (col = [0:push_fit_cols - 1]) {
            y_off = (col - (push_fit_cols - 1) / 2) * push_fit_spacing_x;
            for (row = [0:push_fit_rows - 1]) {
                z_off = push_fit_row_start_z + row * push_fit_spacing_z;
                difference() {
                    translate([cube_x + cube_depth, y_off, z_off])
                        rotate([0, 90, 0])
                            rotate([0, 0, 90])
                                push_fit_object1(1);
                    cylinder(h = cube_height + 1, d = inner_diameter, $fn = 128);
                }
            }
        }
    } else if (mounting_system == "snaps_multiboard") {
        // multiboard snaps tiled on the cube wall
        for (col = [0:multiboard_snap_cols - 1]) {
            y_off = (col - (multiboard_snap_cols - 1) / 2) * multiboard_snap_spacing_x;
            for (row = [0:multiboard_snap_rows - 1]) {
                z_off = multiboard_snap_row_start_z + row * multiboard_snap_spacing_z;
                // Conditional snap type: use multiboard_snap_type only for top row if not normal, otherwise normal
                snap_type = (row == multiboard_snap_rows - 1 && multiboard_snap_type != "normal") ? multiboard_snap_type : "normal";
                difference() {
                    if (multiboard_simplicity)
                        translate([cube_x + cube_depth, y_off, z_off])
                            rotate([90, 0, 90])
                                if (row == multiboard_snap_rows - 1 && multiboard_simplicity_top_snap == "hooked")
                                    mb_simplicity_hooked_snap(holdingTolerance);
                                else
                                    mb_simplicity_click_snap(holdingTolerance);
                    else
                        translate([cube_x + cube_depth + multiboard_snap_depth / 2, y_off, z_off])
                            rotate([90, 0, 0])
                                rotate([0, -90, 0])
                                    mb_original_snap(holdingTolerance, snap_type, debug_heavy_fases);
                    cylinder(h = cube_height + 1, d = inner_diameter, $fn = 128);
                }
            }
        }
    } else if (mounting_system == "hooks_skadis") {
        // SKADIS hooks on peg_spacing grid, anchored from the cube top.
        for (col = [0:skadis_cols - 1]) {
            y_off = (col - (skadis_cols - 1) / 2) * skadis_spacing_x;
            for (row = [0:skadis_rows - 1]) {
                z_off = skadis_top_row_start_z - row * skadis_spacing_z;
                difference() {
                    translate([cube_x + cube_depth, y_off + skadis_hook_width / 2, z_off])
                        rotate([0, 0, -90])
                            skadis_hook();
                    cylinder(h = cube_height + 1, d = inner_diameter, $fn = 128);
                }
            }
        }
    } else if (mounting_system == "opengrid_snap") {
        // openGrid bare snaps tiled on the cube wall
        for (col = [0:opengrid_snap_cols - 1]) {
            y_off = (col - (opengrid_snap_cols - 1) / 2) * opengrid_snap_spacing_x;
            for (row = [0:opengrid_snap_rows - 1]) {
                z_off = opengrid_snap_row_start_z + row * opengrid_snap_spacing_z;
                // Conditional snap body type: Directional only for top row if requested, Symmetric for all others
                snap_body_type = (row == opengrid_snap_rows - 1 && opengrid_snap_body == "Directional") ? "Directional" : "Symmetric";
                difference() {
                    // The snap is authored with its wide corners at the top (z = thickness): that side goes
                    // against the wall, because the wide corners do not fit through the board.
                    translate([cube_x + cube_depth + opengrid_snap_thickness, y_off + og_snap_width / 2, z_off - 12.1])
                        rotate([0, 90, 180])
                            rotate([0, 0, 90])
                                opengrid_bare_snap(snap_body_type, opengrid_snap_fitment, opengrid_snap_thickness);
                    cylinder(h = cube_height + 1, d = inner_diameter, $fn = 128);
                }
            }
        }
    }
}

// --- Multiboard peg module (from mb-pegs.scad-v2.scad) ---
// The MultiBoard peg meshes hold two pegs 25 mm apart (lower peg Z 0..13, upper peg Z 25..37).
// Keep the upper peg in place and move the lower peg down so the pegs sit `spacing` apart.
multiboard_peg_pair_split_z = 18;
module multiboard_peg_pair(spacing) {
    intersection() {
        children();
        translate([-100, -100, multiboard_peg_pair_split_z]) cube([200, 200, 100]);
    }
    translate([0, 0, 25 - spacing])
        intersection() {
            children();
            translate([-100, -100, -100]) cube([200, 200, 100 + multiboard_peg_pair_split_z]);
        }
}

module multiboard_peg_mounts(scale) {polyhedron(
 points=[[7.911507606506348,4.374627590179443,32.69775390625],[7.911507606506348,2.9746339321136475,32.69775390625],[10.300423622131348,2.9746339321136475,34.6383056640625],
[7.911507606506348,4.374627590179443,32.69775390625],[10.300423622131348,2.9746339321136475,34.6383056640625],[10.300423622131348,4.374627590179443,34.6383056640625],
[1.9989088773727417,5.774636745452881,26.779541015625],[1.9989088773727417,6.574624538421631,28.1795654296875],[6.781380653381348,6.574609279632568,28.179443359375],
[1.9989088773727417,5.774636745452881,26.779541015625],[6.781380653381348,6.574609279632568,28.179443359375],[2.581184148788452,5.774636745452881,26.779541015625],
[1.9989088773727417,6.574624538421631,29.5794677734375],[1.9989088773727417,5.774636745452881,30.9794921875],[6.781380653381348,5.774636745452881,30.9794921875],
[1.9989088773727417,6.574624538421631,29.5794677734375],[6.781380653381348,5.774636745452881,30.9794921875],[6.781380653381348,6.574624538421631,29.5794677734375],
[10.151253700256348,4.374627590179443,28.7171630859375],[10.153695106506348,5.774636745452881,29.5191650390625],[10.299447059631348,5.774636745452881,29.6375732421875],
[10.151253700256348,4.374627590179443,28.7171630859375],[10.299447059631348,5.774636745452881,29.6375732421875],[10.300423622131348,4.374627590179443,28.83837890625],
[1.9989088773727417,6.574624538421631,28.1795654296875],[1.9989088773727417,6.574624538421631,29.5794677734375],[6.781380653381348,6.574624538421631,29.5794677734375],
[1.9989088773727417,6.574624538421631,28.1795654296875],[6.781380653381348,6.574624538421631,29.5794677734375],[6.781380653381348,6.574609279632568,28.179443359375],
[1.9989088773727417,1.57462477684021,30.9794921875],[1.9989088773727417,0.77463698387146,29.5794677734375],[6.781380653381348,0.77463698387146,29.5794677734375],
[1.9989088773727417,1.57462477684021,30.9794921875],[6.781380653381348,0.77463698387146,29.5794677734375],[6.781380653381348,1.57462477684021,30.9794921875],
[1.9989088773727417,0.77463698387146,29.5794677734375],[1.9989088773727417,0.77463698387146,28.1795654296875],[6.781380653381348,0.7746522426605225,28.179443359375],
[1.9989088773727417,0.77463698387146,29.5794677734375],[6.781380653381348,0.7746522426605225,28.179443359375],[6.781380653381348,0.77463698387146,29.5794677734375],
[10.151253700256348,2.9746339321136475,28.7171630859375],[10.151253700256348,4.374627590179443,28.7171630859375],[10.300423622131348,4.374627590179443,28.83837890625],
[10.151253700256348,2.9746339321136475,28.7171630859375],[10.300423622131348,4.374627590179443,28.83837890625],[10.300423622131348,2.9746339321136475,28.83837890625],
[11.705208778381348,0.77463698387146,32.1795654296875],[6.781380653381348,0.7746522426605225,28.179443359375],[10.153695106506348,1.57462477684021,29.5191650390625],
[10.153695106506348,1.57462477684021,29.5191650390625],[10.299447059631348,1.57462477684021,29.6375732421875],[10.468880653381348,1.568795919418335,29.785400390625],
[10.468880653381348,1.568795919418335,29.785400390625],[10.635872840881348,1.5513856410980225,29.9515380859375],[10.797982215881348,1.5226380825042725,30.1334228515625],
[10.797982215881348,1.5226380825042725,30.1334228515625],[10.952767372131348,1.4829957485198975,30.32861328125],[11.098031044006348,1.43302321434021,30.5340576171875],
[11.098031044006348,1.43302321434021,30.5340576171875],[11.231575965881348,1.3734376430511475,30.7469482421875],[11.351693153381348,1.305124044418335,30.9639892578125],
[11.351693153381348,1.305124044418335,30.9639892578125],[11.456185340881348,1.2290894985198975,31.18212890625],[11.544075965881348,1.1464173793792725,31.3980712890625],
[11.544075965881348,1.1464173793792725,31.3980712890625],[11.613656044006348,1.0583131313323975,31.60888671875],[11.664193153381348,0.9660890102386475,31.811279296875],
[11.664193153381348,0.9660890102386475,31.811279296875],[11.694954872131348,0.8710572719573975,32.00244140625],[11.705208778381348,0.77463698387146,32.1795654296875],
[11.705208778381348,0.77463698387146,32.1795654296875],[10.153695106506348,1.57462477684021,29.5191650390625],[10.468880653381348,1.568795919418335,29.785400390625],
[10.468880653381348,1.568795919418335,29.785400390625],[10.797982215881348,1.5226380825042725,30.1334228515625],[11.098031044006348,1.43302321434021,30.5340576171875],
[11.098031044006348,1.43302321434021,30.5340576171875],[11.351693153381348,1.305124044418335,30.9639892578125],[11.544075965881348,1.1464173793792725,31.3980712890625],
[11.544075965881348,1.1464173793792725,31.3980712890625],[11.664193153381348,0.9660890102386475,31.811279296875],[11.705208778381348,0.77463698387146,32.1795654296875],
[11.705208778381348,0.77463698387146,32.1795654296875],[10.468880653381348,1.568795919418335,29.785400390625],[11.098031044006348,1.43302321434021,30.5340576171875],
[11.098031044006348,1.43302321434021,30.5340576171875],[11.544075965881348,1.1464173793792725,31.3980712890625],[11.705208778381348,0.77463698387146,32.1795654296875],
[11.705208778381348,4.374627590179443,31.8887939453125],[11.705208778381348,4.374627590179443,32.1795654296875],[11.705208778381348,2.9746339321136475,32.1795654296875],
[11.705208778381348,4.374627590179443,31.8887939453125],[11.705208778381348,2.9746339321136475,32.1795654296875],[11.705208778381348,2.9746339321136475,31.8887939453125],
[10.300423622131348,2.9746339321136475,34.6383056640625],[7.911507606506348,2.9746339321136475,32.69775390625],[6.781380653381348,1.7102296352386475,31.0570068359375],
[6.781380653381348,1.7102296352386475,31.0570068359375],[6.781380653381348,1.57462477684021,30.9794921875],[10.299447059631348,1.57462477684021,33.8375244140625],
[6.781380653381348,1.7102296352386475,31.0570068359375],[10.299447059631348,1.57462477684021,33.8375244140625],[10.300423622131348,2.9746339321136475,34.6383056640625],
[1.9989088773727417,1.57462477684021,26.779541015625],[1.9989088773727417,2.9746339321136475,25.9794921875],[2.581184148788452,2.9746339321136475,25.9794921875],
[1.9989088773727417,1.57462477684021,26.779541015625],[2.581184148788452,2.9746339321136475,25.9794921875],[2.581184148788452,1.57462477684021,26.779541015625],
[11.705208778381348,2.9746339321136475,32.1795654296875],[11.705208778381348,2.9746339321136475,33.5794677734375],[11.705208778381348,0.77463698387146,33.5794677734375],
[11.705208778381348,2.9746339321136475,32.1795654296875],[11.705208778381348,0.77463698387146,33.5794677734375],[11.705208778381348,0.77463698387146,32.1795654296875],
[11.705208778381348,6.574624538421631,32.1795654296875],[11.705208778381348,6.574624538421631,33.5794677734375],[11.705208778381348,4.374627590179443,33.5794677734375],
[11.705208778381348,6.574624538421631,32.1795654296875],[11.705208778381348,4.374627590179443,33.5794677734375],[11.705208778381348,4.374627590179443,32.1795654296875],
[1.9989088773727417,6.574624538421631,28.1795654296875],[1.0219019651412964,6.574620723724365,28.642780303955078],[1.0219019651412964,6.574620723724365,29.084060668945312],
[1.9989088773727417,6.574624538421631,29.5794677734375],[1.9989088773727417,6.574624538421631,28.1795654296875],[1.0219019651412964,6.574620723724365,29.11625099182129],
[1.9989088773727417,6.574624538421631,28.1795654296875],[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,29.11625099182129],
[1.9989088773727417,1.57462477684021,5.979491233825684],[1.9989088773727417,0.77463698387146,4.579466819763184],[2.138068914413452,0.77463698387146,4.579466819763184],
[1.9989088773727417,1.57462477684021,5.979491233825684],[2.138068914413452,0.77463698387146,4.579466819763184],[2.138068914413452,1.57462477684021,5.979491233825684],
[11.705208778381348,4.374627590179443,32.1795654296875],[11.705208778381348,4.374627590179443,33.5794677734375],[11.705208778381348,2.9746339321136475,33.5794677734375],
[11.705208778381348,4.374627590179443,32.1795654296875],[11.705208778381348,2.9746339321136475,33.5794677734375],[11.705208778381348,2.9746339321136475,32.1795654296875],
[11.705208778381348,2.9746339321136475,33.5794677734375],[11.705208778381348,2.9746339321136475,33.8702392578125],[11.705208778381348,0.77463698387146,33.5794677734375],
[7.498909950256348,2.9746339321136475,0.2294912338256836],[7.498909950256348,4.374627590179443,0.2294912338256836],[9.499154090881348,4.374627590179443,1.32958984375],
[7.498909950256348,2.9746339321136475,0.2294912338256836],[9.499154090881348,4.374627590179443,1.32958984375],[9.498909950256348,2.9746339321136475,1.32958984375],
[1.9989088773727417,6.574624538421631,4.579466819763184],[1.9989088773727417,5.774636745452881,5.979491233825684],[2.138068914413452,5.774636745452881,5.979491233825684],
[1.9989088773727417,6.574624538421631,4.579466819763184],[2.138068914413452,5.774636745452881,5.979491233825684],[2.138068914413452,6.574624538421631,4.579466819763184],
[7.498909950256348,0.77463698387146,3.8294668197631836],[3.841193914413452,0.77463698387146,4.345580101013184],[2.998908758163452,0.77463698387146,3.7186269760131836],
[2.998908758163452,0.77463698387146,3.7186269760131836],[2.998908758163452,0.77463698387146,3.1795644760131836],[5.248909950256348,0.77463698387146,2.8045644760131836],
[2.998908758163452,0.77463698387146,3.7186269760131836],[5.248909950256348,0.77463698387146,2.8045644760131836],[7.498909950256348,0.77463698387146,3.8294668197631836],
[2.138068914413452,0.77463698387146,4.579466819763184],[1.9989088773727417,0.77463698387146,4.579466819763184],[1.9989088773727417,0.77463698387146,3.1795644760131836],
[1.9989088773727417,0.77463698387146,3.1795644760131836],[2.998908758163452,0.77463698387146,3.1795644760131836],[2.998908758163452,0.77463698387146,3.7186269760131836],
[1.9989088773727417,0.77463698387146,3.1795644760131836],[2.998908758163452,0.77463698387146,3.7186269760131836],[2.138068914413452,0.77463698387146,4.579466819763184],
[7.498909950256348,4.374627590179443,0.2294912338256836],[7.498909950256348,5.774636745452881,1.029541015625],[9.499154090881348,4.374627590179443,1.32958984375],
[7.498909950256348,6.574624538421631,3.8294668197631836],[7.498909950256348,5.774636745452881,5.229491233825684],[9.498909950256348,4.374627590179443,4.929564476013184],
[7.498909950256348,1.57462477684021,1.029541015625],[9.498909950256348,2.9746339321136475,1.32958984375],[7.498909950256348,0.77463698387146,2.0670156478881836],
[1.9989088773727417,0.77463698387146,4.579466819763184],[1.0219019651412964,0.7746407985687256,4.116250991821289],[1.0219019651412964,0.7746407985687256,3.6749706268310547],
[1.9989088773727417,0.77463698387146,3.1795644760131836],[1.9989088773727417,0.77463698387146,4.579466819763184],[1.0219019651412964,0.7746407985687256,3.642780303955078],
[1.9989088773727417,0.77463698387146,4.579466819763184],[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,3.642780303955078],
[1.9989088773727417,2.9746339321136475,25.9794921875],[1.9989088773727417,4.374627590179443,25.9794921875],[2.581184148788452,4.374627590179443,25.9794921875],
[1.9989088773727417,2.9746339321136475,25.9794921875],[2.581184148788452,4.374627590179443,25.9794921875],[2.581184148788452,2.9746339321136475,25.9794921875],
[1.9989088773727417,4.374627590179443,25.9794921875],[1.9989088773727417,5.774636745452881,26.779541015625],[2.581184148788452,5.774636745452881,26.779541015625],
[1.9989088773727417,4.374627590179443,25.9794921875],[2.581184148788452,5.774636745452881,26.779541015625],[2.581184148788452,4.374627590179443,25.9794921875],
[1.9989088773727417,4.374627590179443,6.779540061950684],[1.9989088773727417,2.9746339321136475,6.779540061950684],[2.138068914413452,2.9746339321136475,6.779540061950684],
[1.9989088773727417,4.374627590179443,6.779540061950684],[2.138068914413452,2.9746339321136475,6.779540061950684],[2.138068914413452,4.374627590179443,6.779540061950684],
[1.9989088773727417,5.774636745452881,5.979491233825684],[1.9989088773727417,4.374627590179443,6.779540061950684],[2.138068914413452,4.374627590179443,6.779540061950684],
[1.9989088773727417,5.774636745452881,5.979491233825684],[2.138068914413452,4.374627590179443,6.779540061950684],[2.138068914413452,5.774636745452881,5.979491233825684],
[10.299447059631348,5.774636745452881,33.8375244140625],[6.781380653381348,5.774636745452881,30.9794921875],[6.781380653381348,5.639031887054443,31.0570068359375],
[6.781380653381348,5.639031887054443,31.0570068359375],[7.911507606506348,4.374627590179443,32.69775390625],[10.300423622131348,4.374627590179443,34.6383056640625],
[6.781380653381348,5.639031887054443,31.0570068359375],[10.300423622131348,4.374627590179443,34.6383056640625],[10.299447059631348,5.774636745452881,33.8375244140625],
[11.705208778381348,6.574624538421631,32.1795654296875],[11.705208778381348,4.374627590179443,32.1795654296875],[11.705208778381348,4.374627590179443,31.8887939453125],
[1.9989088773727417,0.77463698387146,29.5794677734375],[1.0219019651412964,0.7746407985687256,29.11625099182129],[1.0219019651412964,0.7746407985687256,28.674970626831055],
[1.9989088773727417,0.77463698387146,28.1795654296875],[1.9989088773727417,0.77463698387146,29.5794677734375],[1.0219019651412964,0.7746407985687256,28.642780303955078],
[1.9989088773727417,0.77463698387146,29.5794677734375],[1.0219019651412964,0.7746407985687256,28.674970626831055],[1.0219019651412964,0.7746407985687256,28.642780303955078],
[6.781380653381348,5.774636745452881,30.9794921875],[1.9989088773727417,5.774636745452881,30.9794921875],[1.9989088773727417,4.374627590179443,31.779541015625],
[1.9989088773727417,4.374627590179443,31.779541015625],[5.325081825256348,4.374627590179443,31.779541015625],[6.781380653381348,5.639031887054443,31.0570068359375],
[1.9989088773727417,4.374627590179443,31.779541015625],[6.781380653381348,5.639031887054443,31.0570068359375],[6.781380653381348,5.774636745452881,30.9794921875],
[1.9989088773727417,0.77463698387146,28.1795654296875],[1.9989088773727417,1.57462477684021,26.779541015625],[2.581184148788452,1.57462477684021,26.779541015625],
[1.9989088773727417,0.77463698387146,28.1795654296875],[2.581184148788452,1.57462477684021,26.779541015625],[6.781380653381348,0.7746522426605225,28.179443359375],
[6.781380653381348,6.574609279632568,28.179443359375],[6.781380653381348,6.574624538421631,29.5794677734375],[11.705208778381348,6.574624538421631,33.5794677734375],
[6.781380653381348,6.574609279632568,28.179443359375],[11.705208778381348,6.574624538421631,33.5794677734375],[11.705208778381348,6.574624538421631,32.1795654296875],
[1.9989088773727417,6.574624538421631,3.1795644760131836],[1.0219019651412964,6.574620723724365,3.642780303955078],[1.0219019651412964,6.574620723724365,4.0840606689453125],
[1.9989088773727417,6.574624538421631,4.579466819763184],[1.9989088773727417,6.574624538421631,3.1795644760131836],[1.0219019651412964,6.574620723724365,4.116250991821289],
[1.9989088773727417,6.574624538421631,3.1795644760131836],[1.0219019651412964,6.574620723724365,4.0840606689453125],[1.0219019651412964,6.574620723724365,4.116250991821289],
[1.9989088773727417,6.574624538421631,28.1795654296875],[1.8783034086227417,6.574624538421631,28.170166015625],[1.0219019651412964,6.574620723724365,28.642780303955078],
[1.8783034086227417,6.574624538421631,28.170166015625],[1.0219019651412964,6.574620723724365,28.641040802001953],[1.0219019651412964,6.574620723724365,28.642780303955078],
[1.8783034086227417,6.574624538421631,28.170166015625],[1.7596510648727417,6.574624538421631,28.142333984375],[1.0219019651412964,6.574620723724365,28.641040802001953],
[1.7596510648727417,6.574624538421631,28.142333984375],[1.0219019651412964,6.574620723724365,28.638229370117188],[1.0219019651412964,6.574620723724365,28.641040802001953],
[1.7596510648727417,6.574624538421631,28.142333984375],[1.6444166898727417,6.574624538421631,28.096435546875],[1.0219019651412964,6.574620723724365,28.638229370117188],
[1.6444166898727417,6.574624538421631,28.096435546875],[1.0219019651412964,6.574620723724365,28.633840560913086],[1.0219019651412964,6.574620723724365,28.638229370117188],
[1.6444166898727417,6.574624538421631,28.096435546875],[1.5340651273727417,6.574624538421631,28.032958984375],[1.0219019651412964,6.574620723724365,28.633840560913086],
[1.5340651273727417,6.574624538421631,28.032958984375],[1.0219019651412964,6.574620723724365,28.62702178955078],[1.0219019651412964,6.574620723724365,28.633840560913086],
[1.0279616117477417,6.574624538421631,27.20654296875],[1.0219019651412964,6.574620723724365,27.164161682128906],[1.0219019651412964,6.574620723724365,27.508390426635742],
[1.0638502836227417,6.574624538421631,27.35400390625],[1.0279616117477417,6.574624538421631,27.20654296875],[1.0219019651412964,6.574620723724365,28.193531036376953],
[1.0279616117477417,6.574624538421631,27.20654296875],[1.0219019651412964,6.574620723724365,27.508390426635742],[1.0219019651412964,6.574620723724365,28.193531036376953],
[1.5340651273727417,6.574624538421631,28.032958984375],[1.4307936429977417,6.574624538421631,27.953125],[1.0219019651412964,6.574620723724365,28.62702178955078],
[1.4307936429977417,6.574624538421631,27.953125],[1.0219019651412964,6.574620723724365,28.616390228271484],[1.0219019651412964,6.574620723724365,28.62702178955078],
[1.4307936429977417,6.574624538421631,27.953125],[1.3358229398727417,6.574624538421631,27.8577880859375],[1.0219019651412964,6.574620723724365,28.616390228271484],
[1.3358229398727417,6.574624538421631,27.8577880859375],[1.0219019651412964,6.574620723724365,28.5993709564209],[1.0219019651412964,6.574620723724365,28.616390228271484],
[1.1134108304977417,6.574624538421631,27.494873046875],[1.0638502836227417,6.574624538421631,27.35400390625],[1.0219019651412964,6.574620723724365,28.420989990234375],
[1.0638502836227417,6.574624538421631,27.35400390625],[1.0219019651412964,6.574620723724365,28.193531036376953],[1.0219019651412964,6.574620723724365,28.420989990234375],
[1.1759108304977417,6.574624538421631,27.626953125],[1.1134108304977417,6.574624538421631,27.494873046875],[1.0219019651412964,6.574620723724365,28.520309448242188],
[1.1134108304977417,6.574624538421631,27.494873046875],[1.0219019651412964,6.574620723724365,28.420989990234375],[1.0219019651412964,6.574620723724365,28.520309448242188],
[1.3358229398727417,6.574624538421631,27.8577880859375],[1.2503737211227417,6.574624538421631,27.7486572265625],[1.0219019651412964,6.574620723724365,28.5993709564209],
[1.2503737211227417,6.574624538421631,27.7486572265625],[1.0219019651412964,6.574620723724365,28.57093048095703],[1.0219019651412964,6.574620723724365,28.5993709564209],
[1.2503737211227417,6.574624538421631,27.7486572265625],[1.1759108304977417,6.574624538421631,27.626953125],[1.0219019651412964,6.574620723724365,28.57093048095703],
[1.1759108304977417,6.574624538421631,27.626953125],[1.0219019651412964,6.574620723724365,28.520309448242188],[1.0219019651412964,6.574620723724365,28.57093048095703],
[1.0279616117477417,6.574624538421631,30.552490234375],[1.0219019651412964,6.574620723724365,30.54676055908203],[1.0219019651412964,6.574620723724365,30.594871520996094],
[1.9989088773727417,6.574624538421631,29.5794677734375],[1.0219019651412964,6.574620723724365,29.11625099182129],[1.0219019651412964,6.574620723724365,29.579471588134766],
[1.8783034086227417,6.574624538421631,29.5888671875],[1.9989088773727417,6.574624538421631,29.5794677734375],[1.0219019651412964,6.574620723724365,29.584579467773438],
[1.9989088773727417,6.574624538421631,29.5794677734375],[1.0219019651412964,6.574620723724365,29.579471588134766],[1.0219019651412964,6.574620723724365,29.584579467773438],
[1.0279616117477417,6.574624538421631,30.552490234375],[1.0638502836227417,6.574624538421631,30.405029296875],[1.0219019651412964,6.574620723724365,30.54676055908203],
[1.0638502836227417,6.574624538421631,30.405029296875],[1.0219019651412964,6.574620723724365,30.37251091003418],[1.0219019651412964,6.574620723724365,30.54676055908203],
[1.0638502836227417,6.574624538421631,30.405029296875],[1.1134108304977417,6.574624538421631,30.26416015625],[1.0219019651412964,6.574620723724365,30.37251091003418],
[1.1134108304977417,6.574624538421631,30.26416015625],[1.0219019651412964,6.574620723724365,30.20794105529785],[1.0219019651412964,6.574620723724365,30.37251091003418],
[1.7596510648727417,6.574624538421631,29.61669921875],[1.8783034086227417,6.574624538421631,29.5888671875],[1.0219019651412964,6.574620723724365,29.60110092163086],
[1.8783034086227417,6.574624538421631,29.5888671875],[1.0219019651412964,6.574620723724365,29.584579467773438],[1.0219019651412964,6.574620723724365,29.60110092163086],
[1.6444166898727417,6.574624538421631,29.66259765625],[1.7596510648727417,6.574624538421631,29.61669921875],[1.0219019651412964,6.574620723724365,29.63115119934082],
[1.7596510648727417,6.574624538421631,29.61669921875],[1.0219019651412964,6.574620723724365,29.60110092163086],[1.0219019651412964,6.574620723724365,29.63115119934082],
[1.1134108304977417,6.574624538421631,30.26416015625],[1.1759108304977417,6.574624538421631,30.132080078125],[1.0219019651412964,6.574620723724365,30.20794105529785],
[1.1759108304977417,6.574624538421631,30.132080078125],[1.0219019651412964,6.574620723724365,30.059770584106445],[1.0219019651412964,6.574620723724365,30.20794105529785],
[1.1759108304977417,6.574624538421631,30.132080078125],[1.2503737211227417,6.574624538421631,30.0103759765625],[1.0219019651412964,6.574620723724365,30.059770584106445],
[1.2503737211227417,6.574624538421631,30.0103759765625],[1.0219019651412964,6.574620723724365,29.931711196899414],[1.0219019651412964,6.574620723724365,30.059770584106445],
[1.5340651273727417,6.574624538421631,29.72607421875],[1.6444166898727417,6.574624538421631,29.66259765625],[1.0219019651412964,6.574620723724365,29.677160263061523],
[1.6444166898727417,6.574624538421631,29.66259765625],[1.0219019651412964,6.574620723724365,29.63115119934082],[1.0219019651412964,6.574620723724365,29.677160263061523],
[1.4307936429977417,6.574624538421631,29.805908203125],[1.5340651273727417,6.574624538421631,29.72607421875],[1.0219019651412964,6.574620723724365,29.741241455078125],
[1.5340651273727417,6.574624538421631,29.72607421875],[1.0219019651412964,6.574620723724365,29.677160263061523],[1.0219019651412964,6.574620723724365,29.741241455078125],
[1.2503737211227417,6.574624538421631,30.0103759765625],[1.3358229398727417,6.574624538421631,29.9012451171875],[1.0219019651412964,6.574620723724365,29.931711196899414],
[1.3358229398727417,6.574624538421631,29.9012451171875],[1.0219019651412964,6.574620723724365,29.82569122314453],[1.0219019651412964,6.574620723724365,29.931711196899414],
[1.3358229398727417,6.574624538421631,29.9012451171875],[1.4307936429977417,6.574624538421631,29.805908203125],[1.0219019651412964,6.574620723724365,29.82569122314453],
[1.4307936429977417,6.574624538421631,29.805908203125],[1.0219019651412964,6.574620723724365,29.741241455078125],[1.0219019651412964,6.574620723724365,29.82569122314453],
[1.9989088773727417,0.77463698387146,29.5794677734375],[1.8783034086227417,0.77463698387146,29.5888671875],[1.0219019651412964,0.7746407985687256,29.11625099182129],
[1.8783034086227417,0.77463698387146,29.5888671875],[1.0219019651412964,0.7746407985687256,29.117990493774414],[1.0219019651412964,0.7746407985687256,29.11625099182129],
[1.8783034086227417,0.77463698387146,29.5888671875],[1.7596510648727417,0.77463698387146,29.61669921875],[1.0219019651412964,0.7746407985687256,29.117990493774414],
[1.7596510648727417,0.77463698387146,29.61669921875],[1.0219019651412964,0.7746407985687256,29.120800018310547],[1.0219019651412964,0.7746407985687256,29.117990493774414],
[1.7596510648727417,0.77463698387146,29.61669921875],[1.6444166898727417,0.77463698387146,29.66259765625],[1.0219019651412964,0.7746407985687256,29.120800018310547],
[1.6444166898727417,0.77463698387146,29.66259765625],[1.0219019651412964,0.7746407985687256,29.12519073486328],[1.0219019651412964,0.7746407985687256,29.120800018310547],
[1.6444166898727417,0.77463698387146,29.66259765625],[1.5340651273727417,0.77463698387146,29.72607421875],[1.0219019651412964,0.7746407985687256,29.12519073486328],
[1.5340651273727417,0.77463698387146,29.72607421875],[1.0219019651412964,0.7746407985687256,29.13201141357422],[1.0219019651412964,0.7746407985687256,29.12519073486328],
[1.0279616117477417,0.77463698387146,30.552490234375],[1.0219019651412964,0.7746407985687256,30.594871520996094],[1.0219019651412964,0.7746407985687256,30.250640869140625],
[1.0638502836227417,0.77463698387146,30.405029296875],[1.0279616117477417,0.77463698387146,30.552490234375],[1.0219019651412964,0.7746407985687256,29.565500259399414],
[1.0279616117477417,0.77463698387146,30.552490234375],[1.0219019651412964,0.7746407985687256,30.250640869140625],[1.0219019651412964,0.7746407985687256,29.565500259399414],
[1.5340651273727417,0.77463698387146,29.72607421875],[1.4307936429977417,0.77463698387146,29.805908203125],[1.0219019651412964,0.7746407985687256,29.13201141357422],
[1.4307936429977417,0.77463698387146,29.805908203125],[1.0219019651412964,0.7746407985687256,29.142641067504883],[1.0219019651412964,0.7746407985687256,29.13201141357422],
[1.4307936429977417,0.77463698387146,29.805908203125],[1.3358229398727417,0.77463698387146,29.9012451171875],[1.0219019651412964,0.7746407985687256,29.142641067504883],
[1.3358229398727417,0.77463698387146,29.9012451171875],[1.0219019651412964,0.7746407985687256,29.15966033935547],[1.0219019651412964,0.7746407985687256,29.142641067504883],
[1.1134108304977417,0.77463698387146,30.26416015625],[1.0638502836227417,0.77463698387146,30.405029296875],[1.0219019651412964,0.7746407985687256,29.33803939819336],
[1.0638502836227417,0.77463698387146,30.405029296875],[1.0219019651412964,0.7746407985687256,29.565500259399414],[1.0219019651412964,0.7746407985687256,29.33803939819336],
[1.1759108304977417,0.77463698387146,30.132080078125],[1.1134108304977417,0.77463698387146,30.26416015625],[1.0219019651412964,0.7746407985687256,29.238719940185547],
[1.1134108304977417,0.77463698387146,30.26416015625],[1.0219019651412964,0.7746407985687256,29.33803939819336],[1.0219019651412964,0.7746407985687256,29.238719940185547],
[1.3358229398727417,0.77463698387146,29.9012451171875],[1.2503737211227417,0.77463698387146,30.0103759765625],[1.0219019651412964,0.7746407985687256,29.15966033935547],
[1.2503737211227417,0.77463698387146,30.0103759765625],[1.0219019651412964,0.7746407985687256,29.188100814819336],[1.0219019651412964,0.7746407985687256,29.15966033935547],
[1.2503737211227417,0.77463698387146,30.0103759765625],[1.1759108304977417,0.77463698387146,30.132080078125],[1.0219019651412964,0.7746407985687256,29.188100814819336],
[1.1759108304977417,0.77463698387146,30.132080078125],[1.0219019651412964,0.7746407985687256,29.238719940185547],[1.0219019651412964,0.7746407985687256,29.188100814819336],
[1.0279616117477417,0.77463698387146,27.20654296875],[1.0219019651412964,0.7746407985687256,27.212270736694336],[1.0219019651412964,0.7746407985687256,27.164161682128906],
[1.9989088773727417,0.77463698387146,28.1795654296875],[1.0219019651412964,0.7746407985687256,28.642780303955078],[1.0219019651412964,0.7746407985687256,28.179561614990234],
[1.8783034086227417,0.77463698387146,28.170166015625],[1.9989088773727417,0.77463698387146,28.1795654296875],[1.0219019651412964,0.7746407985687256,28.174449920654297],
[1.9989088773727417,0.77463698387146,28.1795654296875],[1.0219019651412964,0.7746407985687256,28.179561614990234],[1.0219019651412964,0.7746407985687256,28.174449920654297],
[1.0279616117477417,0.77463698387146,27.20654296875],[1.0638502836227417,0.77463698387146,27.35400390625],[1.0219019651412964,0.7746407985687256,27.212270736694336],
[1.0638502836227417,0.77463698387146,27.35400390625],[1.0219019651412964,0.7746407985687256,27.386520385742188],[1.0219019651412964,0.7746407985687256,27.212270736694336],
[1.0638502836227417,0.77463698387146,27.35400390625],[1.1134108304977417,0.77463698387146,27.494873046875],[1.0219019651412964,0.7746407985687256,27.386520385742188],
[1.1134108304977417,0.77463698387146,27.494873046875],[1.0219019651412964,0.7746407985687256,27.551090240478516],[1.0219019651412964,0.7746407985687256,27.386520385742188],
[1.7596510648727417,0.77463698387146,28.142333984375],[1.8783034086227417,0.77463698387146,28.170166015625],[1.0219019651412964,0.7746407985687256,28.157930374145508],
[1.8783034086227417,0.77463698387146,28.170166015625],[1.0219019651412964,0.7746407985687256,28.174449920654297],[1.0219019651412964,0.7746407985687256,28.157930374145508],
[1.6444166898727417,0.77463698387146,28.096435546875],[1.7596510648727417,0.77463698387146,28.142333984375],[1.0219019651412964,0.7746407985687256,28.127880096435547],
[1.7596510648727417,0.77463698387146,28.142333984375],[1.0219019651412964,0.7746407985687256,28.157930374145508],[1.0219019651412964,0.7746407985687256,28.127880096435547],
[1.1134108304977417,0.77463698387146,27.494873046875],[1.1759108304977417,0.77463698387146,27.626953125],[1.0219019651412964,0.7746407985687256,27.551090240478516],
[1.1759108304977417,0.77463698387146,27.626953125],[1.0219019651412964,0.7746407985687256,27.699260711669922],[1.0219019651412964,0.7746407985687256,27.551090240478516],
[1.1759108304977417,0.77463698387146,27.626953125],[1.2503737211227417,0.77463698387146,27.7486572265625],[1.0219019651412964,0.7746407985687256,27.699260711669922],
[1.2503737211227417,0.77463698387146,27.7486572265625],[1.0219019651412964,0.7746407985687256,27.827320098876953],[1.0219019651412964,0.7746407985687256,27.699260711669922],
[1.5340651273727417,0.77463698387146,28.032958984375],[1.6444166898727417,0.77463698387146,28.096435546875],[1.0219019651412964,0.7746407985687256,28.081871032714844],
[1.6444166898727417,0.77463698387146,28.096435546875],[1.0219019651412964,0.7746407985687256,28.127880096435547],[1.0219019651412964,0.7746407985687256,28.081871032714844],
[1.4307936429977417,0.77463698387146,27.953125],[1.5340651273727417,0.77463698387146,28.032958984375],[1.0219019651412964,0.7746407985687256,28.017791748046875],
[1.5340651273727417,0.77463698387146,28.032958984375],[1.0219019651412964,0.7746407985687256,28.081871032714844],[1.0219019651412964,0.7746407985687256,28.017791748046875],
[1.2503737211227417,0.77463698387146,27.7486572265625],[1.3358229398727417,0.77463698387146,27.8577880859375],[1.0219019651412964,0.7746407985687256,27.827320098876953],
[1.3358229398727417,0.77463698387146,27.8577880859375],[1.0219019651412964,0.7746407985687256,27.93334197998047],[1.0219019651412964,0.7746407985687256,27.827320098876953],
[1.3358229398727417,0.77463698387146,27.8577880859375],[1.4307936429977417,0.77463698387146,27.953125],[1.0219019651412964,0.7746407985687256,27.93334197998047],
[1.4307936429977417,0.77463698387146,27.953125],[1.0219019651412964,0.7746407985687256,28.017791748046875],[1.0219019651412964,0.7746407985687256,27.93334197998047],
[1.9989088773727417,6.574624538421631,3.1795644760131836],[1.8783034086227417,6.574624538421631,3.1701650619506836],[1.0219019651412964,6.574620723724365,3.642780303955078],
[1.8783034086227417,6.574624538421631,3.1701650619506836],[1.0219019651412964,6.574620723724365,3.641040802001953],[1.0219019651412964,6.574620723724365,3.642780303955078],
[1.8783034086227417,6.574624538421631,3.1701650619506836],[1.7596510648727417,6.574624538421631,3.1423330307006836],[1.0219019651412964,6.574620723724365,3.641040802001953],
[1.7596510648727417,6.574624538421631,3.1423330307006836],[1.0219019651412964,6.574620723724365,3.638230323791504],[1.0219019651412964,6.574620723724365,3.641040802001953],
[1.7596510648727417,6.574624538421631,3.1423330307006836],[1.6444166898727417,6.574624538421631,3.0964345932006836],[1.0219019651412964,6.574620723724365,3.638230323791504],
[1.6444166898727417,6.574624538421631,3.0964345932006836],[1.0219019651412964,6.574620723724365,3.633840560913086],[1.0219019651412964,6.574620723724365,3.638230323791504],
[1.6444166898727417,6.574624538421631,3.0964345932006836],[1.5340651273727417,6.574624538421631,3.0329580307006836],[1.0219019651412964,6.574620723724365,3.633840560913086],
[1.5340651273727417,6.574624538421631,3.0329580307006836],[1.0219019651412964,6.574620723724365,3.627020835876465],[1.0219019651412964,6.574620723724365,3.633840560913086],
[1.0279616117477417,6.574624538421631,2.2065420150756836],[1.0219019651412964,6.574620723724365,2.16416072845459],[1.0219019651412964,6.574620723724365,2.508390426635742],
[1.0638502836227417,6.574624538421631,2.3540029525756836],[1.0279616117477417,6.574624538421631,2.2065420150756836],[1.0219019651412964,6.574620723724365,3.193531036376953],
[1.0279616117477417,6.574624538421631,2.2065420150756836],[1.0219019651412964,6.574620723724365,2.508390426635742],[1.0219019651412964,6.574620723724365,3.193531036376953],
[1.5340651273727417,6.574624538421631,3.0329580307006836],[1.4307936429977417,6.574624538421631,2.9531240463256836],[1.0219019651412964,6.574620723724365,3.627020835876465],
[1.4307936429977417,6.574624538421631,2.9531240463256836],[1.0219019651412964,6.574620723724365,3.616391181945801],[1.0219019651412964,6.574620723724365,3.627020835876465],
[1.4307936429977417,6.574624538421631,2.9531240463256836],[1.3358229398727417,6.574624538421631,2.8577871322631836],[1.0219019651412964,6.574620723724365,3.616391181945801],
[1.3358229398727417,6.574624538421631,2.8577871322631836],[1.0219019651412964,6.574620723724365,3.5993709564208984],[1.0219019651412964,6.574620723724365,3.616391181945801],
[1.1134108304977417,6.574624538421631,2.4948720932006836],[1.0638502836227417,6.574624538421631,2.3540029525756836],[1.0219019651412964,6.574620723724365,3.4209909439086914],
[1.0638502836227417,6.574624538421631,2.3540029525756836],[1.0219019651412964,6.574620723724365,3.193531036376953],[1.0219019651412964,6.574620723724365,3.4209909439086914],
[1.1759108304977417,6.574624538421631,2.6269521713256836],[1.1134108304977417,6.574624538421631,2.4948720932006836],[1.0219019651412964,6.574620723724365,3.520310401916504],
[1.1134108304977417,6.574624538421631,2.4948720932006836],[1.0219019651412964,6.574620723724365,3.4209909439086914],[1.0219019651412964,6.574620723724365,3.520310401916504],
[1.3358229398727417,6.574624538421631,2.8577871322631836],[1.2503737211227417,6.574624538421631,2.7486562728881836],[1.0219019651412964,6.574620723724365,3.5993709564208984],
[1.2503737211227417,6.574624538421631,2.7486562728881836],[1.0219019651412964,6.574620723724365,3.5709304809570312],[1.0219019651412964,6.574620723724365,3.5993709564208984],
[1.2503737211227417,6.574624538421631,2.7486562728881836],[1.1759108304977417,6.574624538421631,2.6269521713256836],[1.0219019651412964,6.574620723724365,3.5709304809570312],
[1.1759108304977417,6.574624538421631,2.6269521713256836],[1.0219019651412964,6.574620723724365,3.520310401916504],[1.0219019651412964,6.574620723724365,3.5709304809570312],
[1.0279616117477417,6.574624538421631,5.552489280700684],[1.0219019651412964,6.574620723724365,5.546760559082031],[1.0219019651412964,6.574620723724365,5.594870567321777],
[1.9989088773727417,6.574624538421631,4.579466819763184],[1.0219019651412964,6.574620723724365,4.116250991821289],[1.0219019651412964,6.574620723724365,4.579470634460449],
[1.8783034086227417,6.574624538421631,4.588866233825684],[1.9989088773727417,6.574624538421631,4.579466819763184],[1.0219019651412964,6.574620723724365,4.584580421447754],
[1.9989088773727417,6.574624538421631,4.579466819763184],[1.0219019651412964,6.574620723724365,4.579470634460449],[1.0219019651412964,6.574620723724365,4.584580421447754],
[1.0279616117477417,6.574624538421631,5.552489280700684],[1.0638502836227417,6.574624538421631,5.405028343200684],[1.0219019651412964,6.574620723724365,5.546760559082031],
[1.0638502836227417,6.574624538421631,5.405028343200684],[1.0219019651412964,6.574620723724365,5.37251091003418],[1.0219019651412964,6.574620723724365,5.546760559082031],
[1.0638502836227417,6.574624538421631,5.405028343200684],[1.1134108304977417,6.574624538421631,5.264159202575684],[1.0219019651412964,6.574620723724365,5.37251091003418],
[1.1134108304977417,6.574624538421631,5.264159202575684],[1.0219019651412964,6.574620723724365,5.207941055297852],[1.0219019651412964,6.574620723724365,5.37251091003418],
[1.7596510648727417,6.574624538421631,4.616698265075684],[1.8783034086227417,6.574624538421631,4.588866233825684],[1.0219019651412964,6.574620723724365,4.601100921630859],
[1.8783034086227417,6.574624538421631,4.588866233825684],[1.0219019651412964,6.574620723724365,4.584580421447754],[1.0219019651412964,6.574620723724365,4.601100921630859],
[1.6444166898727417,6.574624538421631,4.662596702575684],[1.7596510648727417,6.574624538421631,4.616698265075684],[1.0219019651412964,6.574620723724365,4.63115119934082],
[1.7596510648727417,6.574624538421631,4.616698265075684],[1.0219019651412964,6.574620723724365,4.601100921630859],[1.0219019651412964,6.574620723724365,4.63115119934082],
[1.1134108304977417,6.574624538421631,5.264159202575684],[1.1759108304977417,6.574624538421631,5.132079124450684],[1.0219019651412964,6.574620723724365,5.207941055297852],
[1.1759108304977417,6.574624538421631,5.132079124450684],[1.0219019651412964,6.574620723724365,5.059770584106445],[1.0219019651412964,6.574620723724365,5.207941055297852],
[1.1759108304977417,6.574624538421631,5.132079124450684],[1.2503737211227417,6.574624538421631,5.010375022888184],[1.0219019651412964,6.574620723724365,5.059770584106445],
[1.2503737211227417,6.574624538421631,5.010375022888184],[1.0219019651412964,6.574620723724365,4.931711196899414],[1.0219019651412964,6.574620723724365,5.059770584106445],
[1.5340651273727417,6.574624538421631,4.726073265075684],[1.6444166898727417,6.574624538421631,4.662596702575684],[1.0219019651412964,6.574620723724365,4.677160263061523],
[1.6444166898727417,6.574624538421631,4.662596702575684],[1.0219019651412964,6.574620723724365,4.63115119934082],[1.0219019651412964,6.574620723724365,4.677160263061523],
[1.4307936429977417,6.574624538421631,4.805907249450684],[1.5340651273727417,6.574624538421631,4.726073265075684],[1.0219019651412964,6.574620723724365,4.741240501403809],
[1.5340651273727417,6.574624538421631,4.726073265075684],[1.0219019651412964,6.574620723724365,4.677160263061523],[1.0219019651412964,6.574620723724365,4.741240501403809],
[1.2503737211227417,6.574624538421631,5.010375022888184],[1.3358229398727417,6.574624538421631,4.901244163513184],[1.0219019651412964,6.574620723724365,4.931711196899414],
[1.3358229398727417,6.574624538421631,4.901244163513184],[1.0219019651412964,6.574620723724365,4.825690269470215],[1.0219019651412964,6.574620723724365,4.931711196899414],
[1.3358229398727417,6.574624538421631,4.901244163513184],[1.4307936429977417,6.574624538421631,4.805907249450684],[1.0219019651412964,6.574620723724365,4.825690269470215],
[1.4307936429977417,6.574624538421631,4.805907249450684],[1.0219019651412964,6.574620723724365,4.741240501403809],[1.0219019651412964,6.574620723724365,4.825690269470215],
[1.9989088773727417,0.77463698387146,4.579466819763184],[1.8783034086227417,0.77463698387146,4.588866233825684],[1.0219019651412964,0.7746407985687256,4.116250991821289],
[1.8783034086227417,0.77463698387146,4.588866233825684],[1.0219019651412964,0.7746407985687256,4.117990493774414],[1.0219019651412964,0.7746407985687256,4.116250991821289],
[1.8783034086227417,0.77463698387146,4.588866233825684],[1.7596510648727417,0.77463698387146,4.616698265075684],[1.0219019651412964,0.7746407985687256,4.117990493774414],
[1.7596510648727417,0.77463698387146,4.616698265075684],[1.0219019651412964,0.7746407985687256,4.120800971984863],[1.0219019651412964,0.7746407985687256,4.117990493774414],
[1.7596510648727417,0.77463698387146,4.616698265075684],[1.6444166898727417,0.77463698387146,4.662596702575684],[1.0219019651412964,0.7746407985687256,4.120800971984863],
[1.6444166898727417,0.77463698387146,4.662596702575684],[1.0219019651412964,0.7746407985687256,4.125190734863281],[1.0219019651412964,0.7746407985687256,4.120800971984863],
[1.6444166898727417,0.77463698387146,4.662596702575684],[1.5340651273727417,0.77463698387146,4.726073265075684],[1.0219019651412964,0.7746407985687256,4.125190734863281],
[1.5340651273727417,0.77463698387146,4.726073265075684],[1.0219019651412964,0.7746407985687256,4.132010459899902],[1.0219019651412964,0.7746407985687256,4.125190734863281],
[1.0279616117477417,0.77463698387146,5.552489280700684],[1.0219019651412964,0.7746407985687256,5.594870567321777],[1.0219019651412964,0.7746407985687256,5.250640869140625],
[1.0638502836227417,0.77463698387146,5.405028343200684],[1.0279616117477417,0.77463698387146,5.552489280700684],[1.0219019651412964,0.7746407985687256,4.565500259399414],
[1.0279616117477417,0.77463698387146,5.552489280700684],[1.0219019651412964,0.7746407985687256,5.250640869140625],[1.0219019651412964,0.7746407985687256,4.565500259399414],
[1.5340651273727417,0.77463698387146,4.726073265075684],[1.4307936429977417,0.77463698387146,4.805907249450684],[1.0219019651412964,0.7746407985687256,4.132010459899902],
[1.4307936429977417,0.77463698387146,4.805907249450684],[1.0219019651412964,0.7746407985687256,4.142641067504883],[1.0219019651412964,0.7746407985687256,4.132010459899902],
[1.4307936429977417,0.77463698387146,4.805907249450684],[1.3358229398727417,0.77463698387146,4.901244163513184],[1.0219019651412964,0.7746407985687256,4.142641067504883],
[1.3358229398727417,0.77463698387146,4.901244163513184],[1.0219019651412964,0.7746407985687256,4.159660339355469],[1.0219019651412964,0.7746407985687256,4.142641067504883],
[1.1134108304977417,0.77463698387146,5.264159202575684],[1.0638502836227417,0.77463698387146,5.405028343200684],[1.0219019651412964,0.7746407985687256,4.338040351867676],
[1.0638502836227417,0.77463698387146,5.405028343200684],[1.0219019651412964,0.7746407985687256,4.565500259399414],[1.0219019651412964,0.7746407985687256,4.338040351867676],
[1.1759108304977417,0.77463698387146,5.132079124450684],[1.1134108304977417,0.77463698387146,5.264159202575684],[1.0219019651412964,0.7746407985687256,4.238720893859863],
[1.1134108304977417,0.77463698387146,5.264159202575684],[1.0219019651412964,0.7746407985687256,4.338040351867676],[1.0219019651412964,0.7746407985687256,4.238720893859863],
[1.3358229398727417,0.77463698387146,4.901244163513184],[1.2503737211227417,0.77463698387146,5.010375022888184],[1.0219019651412964,0.7746407985687256,4.159660339355469],
[1.2503737211227417,0.77463698387146,5.010375022888184],[1.0219019651412964,0.7746407985687256,4.188100814819336],[1.0219019651412964,0.7746407985687256,4.159660339355469],
[1.2503737211227417,0.77463698387146,5.010375022888184],[1.1759108304977417,0.77463698387146,5.132079124450684],[1.0219019651412964,0.7746407985687256,4.188100814819336],
[1.1759108304977417,0.77463698387146,5.132079124450684],[1.0219019651412964,0.7746407985687256,4.238720893859863],[1.0219019651412964,0.7746407985687256,4.188100814819336],
[1.0279616117477417,0.77463698387146,2.2065420150756836],[1.0219019651412964,0.7746407985687256,2.212270736694336],[1.0219019651412964,0.7746407985687256,2.16416072845459],
[1.9989088773727417,0.77463698387146,3.1795644760131836],[1.0219019651412964,0.7746407985687256,3.642780303955078],[1.0219019651412964,0.7746407985687256,3.179560661315918],
[1.8783034086227417,0.77463698387146,3.1701650619506836],[1.9989088773727417,0.77463698387146,3.1795644760131836],[1.0219019651412964,0.7746407985687256,3.1744508743286133],
[1.9989088773727417,0.77463698387146,3.1795644760131836],[1.0219019651412964,0.7746407985687256,3.179560661315918],[1.0219019651412964,0.7746407985687256,3.1744508743286133],
[1.0279616117477417,0.77463698387146,2.2065420150756836],[1.0638502836227417,0.77463698387146,2.3540029525756836],[1.0219019651412964,0.7746407985687256,2.212270736694336],
[1.0638502836227417,0.77463698387146,2.3540029525756836],[1.0219019651412964,0.7746407985687256,2.3865203857421875],[1.0219019651412964,0.7746407985687256,2.212270736694336],
[1.0638502836227417,0.77463698387146,2.3540029525756836],[1.1134108304977417,0.77463698387146,2.4948720932006836],[1.0219019651412964,0.7746407985687256,2.3865203857421875],
[1.1134108304977417,0.77463698387146,2.4948720932006836],[1.0219019651412964,0.7746407985687256,2.551091194152832],[1.0219019651412964,0.7746407985687256,2.3865203857421875],
[1.7596510648727417,0.77463698387146,3.1423330307006836],[1.8783034086227417,0.77463698387146,3.1701650619506836],[1.0219019651412964,0.7746407985687256,3.157930374145508],
[1.8783034086227417,0.77463698387146,3.1701650619506836],[1.0219019651412964,0.7746407985687256,3.1744508743286133],[1.0219019651412964,0.7746407985687256,3.157930374145508],
[1.6444166898727417,0.77463698387146,3.0964345932006836],[1.7596510648727417,0.77463698387146,3.1423330307006836],[1.0219019651412964,0.7746407985687256,3.1278810501098633],
[1.7596510648727417,0.77463698387146,3.1423330307006836],[1.0219019651412964,0.7746407985687256,3.157930374145508],[1.0219019651412964,0.7746407985687256,3.1278810501098633],
[1.1134108304977417,0.77463698387146,2.4948720932006836],[1.1759108304977417,0.77463698387146,2.6269521713256836],[1.0219019651412964,0.7746407985687256,2.551091194152832],
[1.1759108304977417,0.77463698387146,2.6269521713256836],[1.0219019651412964,0.7746407985687256,2.699260711669922],[1.0219019651412964,0.7746407985687256,2.551091194152832],
[1.1759108304977417,0.77463698387146,2.6269521713256836],[1.2503737211227417,0.77463698387146,2.7486562728881836],[1.0219019651412964,0.7746407985687256,2.699260711669922],
[1.2503737211227417,0.77463698387146,2.7486562728881836],[1.0219019651412964,0.7746407985687256,2.8273210525512695],[1.0219019651412964,0.7746407985687256,2.699260711669922],
[1.5340651273727417,0.77463698387146,3.0329580307006836],[1.6444166898727417,0.77463698387146,3.0964345932006836],[1.0219019651412964,0.7746407985687256,3.0818710327148438],
[1.6444166898727417,0.77463698387146,3.0964345932006836],[1.0219019651412964,0.7746407985687256,3.1278810501098633],[1.0219019651412964,0.7746407985687256,3.0818710327148438],
[1.4307936429977417,0.77463698387146,2.9531240463256836],[1.5340651273727417,0.77463698387146,3.0329580307006836],[1.0219019651412964,0.7746407985687256,3.0177907943725586],
[1.5340651273727417,0.77463698387146,3.0329580307006836],[1.0219019651412964,0.7746407985687256,3.0818710327148438],[1.0219019651412964,0.7746407985687256,3.0177907943725586],
[1.2503737211227417,0.77463698387146,2.7486562728881836],[1.3358229398727417,0.77463698387146,2.8577871322631836],[1.0219019651412964,0.7746407985687256,2.8273210525512695],
[1.3358229398727417,0.77463698387146,2.8577871322631836],[1.0219019651412964,0.7746407985687256,2.9333410263061523],[1.0219019651412964,0.7746407985687256,2.8273210525512695],
[1.3358229398727417,0.77463698387146,2.8577871322631836],[1.4307936429977417,0.77463698387146,2.9531240463256836],[1.0219019651412964,0.7746407985687256,2.9333410263061523],
[1.4307936429977417,0.77463698387146,2.9531240463256836],[1.0219019651412964,0.7746407985687256,3.0177907943725586],[1.0219019651412964,0.7746407985687256,2.9333410263061523],
[1.0279616117477417,5.774636745452881,25.828857421875],[1.0219019651412964,5.384181022644043,25.56821060180664],[1.0219019651412964,5.7746405601501465,25.787460327148438],
[1.0279616117477417,5.774636745452881,25.828857421875],[1.0279616117477417,4.374627590179443,25.0408935546875],[1.0219019651412964,5.384181022644043,25.56821060180664],
[1.0279616117477417,4.374627590179443,25.0408935546875],[1.0219019651412964,4.374630928039551,25],[1.0219019651412964,5.384181022644043,25.56821060180664],
[1.0279616117477417,4.374627590179443,25.0408935546875],[1.0279616117477417,5.774636745452881,25.828857421875],[1.0638502836227417,5.774636745452881,25.9730224609375],
[1.0279616117477417,4.374627590179443,25.0408935546875],[1.0638502836227417,5.774636745452881,25.9730224609375],[1.0638502836227417,4.374627590179443,25.18310546875],
[1.0638502836227417,4.374627590179443,25.18310546875],[1.0638502836227417,5.774636745452881,25.9730224609375],[1.1134108304977417,5.774636745452881,26.110595703125],
[1.0638502836227417,4.374627590179443,25.18310546875],[1.1134108304977417,5.774636745452881,26.110595703125],[1.1134108304977417,4.374627590179443,25.3189697265625],
[1.1134108304977417,4.374627590179443,25.3189697265625],[1.1134108304977417,5.774636745452881,26.110595703125],[1.1759108304977417,5.774636745452881,26.23974609375],
[1.1134108304977417,4.374627590179443,25.3189697265625],[1.1759108304977417,5.774636745452881,26.23974609375],[1.1759108304977417,4.374627590179443,25.446533203125],
[1.1759108304977417,4.374627590179443,25.446533203125],[1.1759108304977417,5.774636745452881,26.23974609375],[1.2503737211227417,5.774636745452881,26.3585205078125],
[1.1759108304977417,4.374627590179443,25.446533203125],[1.2503737211227417,5.774636745452881,26.3585205078125],[1.2503737211227417,4.374627590179443,25.5638427734375],
[1.2503737211227417,4.374627590179443,25.5638427734375],[1.2503737211227417,5.774636745452881,26.3585205078125],[1.3358229398727417,5.774636745452881,26.4652099609375],
[1.2503737211227417,4.374627590179443,25.5638427734375],[1.3358229398727417,5.774636745452881,26.4652099609375],[1.3358229398727417,4.374627590179443,25.669189453125],
[1.3358229398727417,4.374627590179443,25.669189453125],[1.3358229398727417,5.774636745452881,26.4652099609375],[1.4307936429977417,5.774636745452881,26.558349609375],
[1.3358229398727417,4.374627590179443,25.669189453125],[1.4307936429977417,5.774636745452881,26.558349609375],[1.4307936429977417,4.374627590179443,25.7611083984375],
[1.4307936429977417,4.374627590179443,25.7611083984375],[1.4307936429977417,5.774636745452881,26.558349609375],[1.5340651273727417,5.774636745452881,26.6363525390625],
[1.4307936429977417,4.374627590179443,25.7611083984375],[1.5340651273727417,5.774636745452881,26.6363525390625],[1.5340651273727417,4.374627590179443,25.838134765625],
[1.5340651273727417,4.374627590179443,25.838134765625],[1.5340651273727417,5.774636745452881,26.6363525390625],[1.6444166898727417,5.774636745452881,26.6983642578125],
[1.5340651273727417,4.374627590179443,25.838134765625],[1.6444166898727417,5.774636745452881,26.6983642578125],[1.6444166898727417,4.374627590179443,25.8992919921875],
[1.6444166898727417,4.374627590179443,25.8992919921875],[1.6444166898727417,5.774636745452881,26.6983642578125],[1.7596510648727417,5.774636745452881,26.7431640625],
[1.6444166898727417,4.374627590179443,25.8992919921875],[1.7596510648727417,5.774636745452881,26.7431640625],[1.7596510648727417,4.374627590179443,25.943603515625],
[1.7596510648727417,4.374627590179443,25.943603515625],[1.7596510648727417,5.774636745452881,26.7431640625],[1.8783034086227417,5.774636745452881,26.7703857421875],
[1.7596510648727417,4.374627590179443,25.943603515625],[1.8783034086227417,5.774636745452881,26.7703857421875],[1.8783034086227417,4.374627590179443,25.970458984375],
[1.8783034086227417,4.374627590179443,25.970458984375],[1.8783034086227417,5.774636745452881,26.7703857421875],[1.9989088773727417,5.774636745452881,26.779541015625],
[1.8783034086227417,4.374627590179443,25.970458984375],[1.9989088773727417,5.774636745452881,26.779541015625],[1.9989088773727417,4.374627590179443,25.9794921875],
[1.0279616117477417,5.774636745452881,31.93017578125],[1.0219019651412964,5.997750759124756,31.588329315185547],[1.0219019651412964,5.7746405601501465,31.97157096862793],
[1.0279616117477417,5.774636745452881,31.93017578125],[1.0279616117477417,6.574624538421631,30.552490234375],[1.0219019651412964,5.997750759124756,31.588329315185547],
[1.0279616117477417,6.574624538421631,30.552490234375],[1.0219019651412964,6.574620723724365,30.594871520996094],[1.0219019651412964,5.997750759124756,31.588329315185547],
[1.0279616117477417,6.574624538421631,30.552490234375],[1.0279616117477417,5.774636745452881,31.93017578125],[1.0638502836227417,5.774636745452881,31.7860107421875],
[1.0279616117477417,6.574624538421631,30.552490234375],[1.0638502836227417,5.774636745452881,31.7860107421875],[1.0638502836227417,6.574624538421631,30.405029296875],
[1.0638502836227417,6.574624538421631,30.405029296875],[1.0638502836227417,5.774636745452881,31.7860107421875],[1.1134108304977417,5.774636745452881,31.6484375],
[1.0638502836227417,6.574624538421631,30.405029296875],[1.1134108304977417,5.774636745452881,31.6484375],[1.1134108304977417,6.574624538421631,30.26416015625],
[1.1134108304977417,6.574624538421631,30.26416015625],[1.1134108304977417,5.774636745452881,31.6484375],[1.1759108304977417,5.774636745452881,31.519287109375],
[1.1134108304977417,6.574624538421631,30.26416015625],[1.1759108304977417,5.774636745452881,31.519287109375],[1.1759108304977417,6.574624538421631,30.132080078125],
[1.1759108304977417,6.574624538421631,30.132080078125],[1.1759108304977417,5.774636745452881,31.519287109375],[1.2503737211227417,5.774636745452881,31.4005126953125],
[1.1759108304977417,6.574624538421631,30.132080078125],[1.2503737211227417,5.774636745452881,31.4005126953125],[1.2503737211227417,6.574624538421631,30.0103759765625],
[1.2503737211227417,6.574624538421631,30.0103759765625],[1.2503737211227417,5.774636745452881,31.4005126953125],[1.3358229398727417,5.774636745452881,31.2938232421875],
[1.2503737211227417,6.574624538421631,30.0103759765625],[1.3358229398727417,5.774636745452881,31.2938232421875],[1.3358229398727417,6.574624538421631,29.9012451171875],
[1.3358229398727417,6.574624538421631,29.9012451171875],[1.3358229398727417,5.774636745452881,31.2938232421875],[1.4307936429977417,5.774636745452881,31.20068359375],
[1.3358229398727417,6.574624538421631,29.9012451171875],[1.4307936429977417,5.774636745452881,31.20068359375],[1.4307936429977417,6.574624538421631,29.805908203125],
[1.4307936429977417,6.574624538421631,29.805908203125],[1.4307936429977417,5.774636745452881,31.20068359375],[1.5340651273727417,5.774636745452881,31.1226806640625],
[1.4307936429977417,6.574624538421631,29.805908203125],[1.5340651273727417,5.774636745452881,31.1226806640625],[1.5340651273727417,6.574624538421631,29.72607421875],
[1.5340651273727417,6.574624538421631,29.72607421875],[1.5340651273727417,5.774636745452881,31.1226806640625],[1.6444166898727417,5.774636745452881,31.0606689453125],
[1.5340651273727417,6.574624538421631,29.72607421875],[1.6444166898727417,5.774636745452881,31.0606689453125],[1.6444166898727417,6.574624538421631,29.66259765625],
[1.6444166898727417,6.574624538421631,29.66259765625],[1.6444166898727417,5.774636745452881,31.0606689453125],[1.7596510648727417,5.774636745452881,31.015869140625],
[1.6444166898727417,6.574624538421631,29.66259765625],[1.7596510648727417,5.774636745452881,31.015869140625],[1.7596510648727417,6.574624538421631,29.61669921875],
[1.7596510648727417,6.574624538421631,29.61669921875],[1.7596510648727417,5.774636745452881,31.015869140625],[1.8783034086227417,5.774636745452881,30.9886474609375],
[1.7596510648727417,6.574624538421631,29.61669921875],[1.8783034086227417,5.774636745452881,30.9886474609375],[1.8783034086227417,6.574624538421631,29.5888671875],
[1.8783034086227417,6.574624538421631,29.5888671875],[1.8783034086227417,5.774636745452881,30.9886474609375],[1.9989088773727417,5.774636745452881,30.9794921875],
[1.8783034086227417,6.574624538421631,29.5888671875],[1.9989088773727417,5.774636745452881,30.9794921875],[1.9989088773727417,6.574624538421631,29.5794677734375],
[1.0279616117477417,1.57462477684021,31.93017578125],[1.0219019651412964,1.9650808572769165,32.190818786621094],[1.0219019651412964,1.5746209621429443,31.97157096862793],
[1.0279616117477417,1.57462477684021,31.93017578125],[1.0279616117477417,2.9746339321136475,32.7181396484375],[1.0219019651412964,1.9650808572769165,32.190818786621094],
[1.0279616117477417,2.9746339321136475,32.7181396484375],[1.0219019651412964,2.974630832672119,32.759029388427734],[1.0219019651412964,1.9650808572769165,32.190818786621094],
[1.0279616117477417,2.9746339321136475,32.7181396484375],[1.0279616117477417,1.57462477684021,31.93017578125],[1.0638502836227417,1.57462477684021,31.7860107421875],
[1.0279616117477417,2.9746339321136475,32.7181396484375],[1.0638502836227417,1.57462477684021,31.7860107421875],[1.0638502836227417,2.9746339321136475,32.575927734375],
[1.0638502836227417,2.9746339321136475,32.575927734375],[1.0638502836227417,1.57462477684021,31.7860107421875],[1.1134108304977417,1.57462477684021,31.6484375],
[1.0638502836227417,2.9746339321136475,32.575927734375],[1.1134108304977417,1.57462477684021,31.6484375],[1.1134108304977417,2.9746339321136475,32.4400634765625],
[1.1134108304977417,2.9746339321136475,32.4400634765625],[1.1134108304977417,1.57462477684021,31.6484375],[1.1759108304977417,1.57462477684021,31.519287109375],
[1.1134108304977417,2.9746339321136475,32.4400634765625],[1.1759108304977417,1.57462477684021,31.519287109375],[1.1759108304977417,2.9746339321136475,32.3125],
[1.1759108304977417,2.9746339321136475,32.3125],[1.1759108304977417,1.57462477684021,31.519287109375],[1.2503737211227417,1.57462477684021,31.4005126953125],
[1.1759108304977417,2.9746339321136475,32.3125],[1.2503737211227417,1.57462477684021,31.4005126953125],[1.2503737211227417,2.9746339321136475,32.1951904296875],
[1.2503737211227417,2.9746339321136475,32.1951904296875],[1.2503737211227417,1.57462477684021,31.4005126953125],[1.3358229398727417,1.57462477684021,31.2938232421875],
[1.2503737211227417,2.9746339321136475,32.1951904296875],[1.3358229398727417,1.57462477684021,31.2938232421875],[1.3358229398727417,2.9746339321136475,32.08984375],
[1.3358229398727417,2.9746339321136475,32.08984375],[1.3358229398727417,1.57462477684021,31.2938232421875],[1.4307936429977417,1.57462477684021,31.20068359375],
[1.3358229398727417,2.9746339321136475,32.08984375],[1.4307936429977417,1.57462477684021,31.20068359375],[1.4307936429977417,2.9746339321136475,31.9979248046875],
[1.4307936429977417,2.9746339321136475,31.9979248046875],[1.4307936429977417,1.57462477684021,31.20068359375],[1.5340651273727417,1.57462477684021,31.1226806640625],
[1.4307936429977417,2.9746339321136475,31.9979248046875],[1.5340651273727417,1.57462477684021,31.1226806640625],[1.5340651273727417,2.9746339321136475,31.9208984375],
[1.5340651273727417,2.9746339321136475,31.9208984375],[1.5340651273727417,1.57462477684021,31.1226806640625],[1.6444166898727417,1.57462477684021,31.0606689453125],
[1.5340651273727417,2.9746339321136475,31.9208984375],[1.6444166898727417,1.57462477684021,31.0606689453125],[1.6444166898727417,2.9746339321136475,31.8597412109375],
[1.6444166898727417,2.9746339321136475,31.8597412109375],[1.6444166898727417,1.57462477684021,31.0606689453125],[1.7596510648727417,1.57462477684021,31.015869140625],
[1.6444166898727417,2.9746339321136475,31.8597412109375],[1.7596510648727417,1.57462477684021,31.015869140625],[1.7596510648727417,2.9746339321136475,31.8154296875],
[1.7596510648727417,2.9746339321136475,31.8154296875],[1.7596510648727417,1.57462477684021,31.015869140625],[1.8783034086227417,1.57462477684021,30.9886474609375],
[1.7596510648727417,2.9746339321136475,31.8154296875],[1.8783034086227417,1.57462477684021,30.9886474609375],[1.8783034086227417,2.9746339321136475,31.78857421875],
[1.8783034086227417,2.9746339321136475,31.78857421875],[1.8783034086227417,1.57462477684021,30.9886474609375],[1.9989088773727417,1.57462477684021,30.9794921875],
[1.8783034086227417,2.9746339321136475,31.78857421875],[1.9989088773727417,1.57462477684021,30.9794921875],[1.9989088773727417,2.9746339321136475,31.779541015625],
[1.0279616117477417,1.57462477684021,25.828857421875],[1.0219019651412964,1.351510763168335,26.170700073242188],[1.0219019651412964,1.5746209621429443,25.787460327148438],
[1.0279616117477417,1.57462477684021,25.828857421875],[1.0279616117477417,0.77463698387146,27.20654296875],[1.0219019651412964,1.351510763168335,26.170700073242188],
[1.0279616117477417,0.77463698387146,27.20654296875],[1.0219019651412964,0.7746407985687256,27.164161682128906],[1.0219019651412964,1.351510763168335,26.170700073242188],
[1.0279616117477417,0.77463698387146,27.20654296875],[1.0279616117477417,1.57462477684021,25.828857421875],[1.0638502836227417,1.57462477684021,25.9730224609375],
[1.0279616117477417,0.77463698387146,27.20654296875],[1.0638502836227417,1.57462477684021,25.9730224609375],[1.0638502836227417,0.77463698387146,27.35400390625],
[1.0638502836227417,0.77463698387146,27.35400390625],[1.0638502836227417,1.57462477684021,25.9730224609375],[1.1134108304977417,1.57462477684021,26.110595703125],
[1.0638502836227417,0.77463698387146,27.35400390625],[1.1134108304977417,1.57462477684021,26.110595703125],[1.1134108304977417,0.77463698387146,27.494873046875],
[1.1134108304977417,0.77463698387146,27.494873046875],[1.1134108304977417,1.57462477684021,26.110595703125],[1.1759108304977417,1.57462477684021,26.23974609375],
[1.1134108304977417,0.77463698387146,27.494873046875],[1.1759108304977417,1.57462477684021,26.23974609375],[1.1759108304977417,0.77463698387146,27.626953125],
[1.1759108304977417,0.77463698387146,27.626953125],[1.1759108304977417,1.57462477684021,26.23974609375],[1.2503737211227417,1.57462477684021,26.3585205078125],
[1.1759108304977417,0.77463698387146,27.626953125],[1.2503737211227417,1.57462477684021,26.3585205078125],[1.2503737211227417,0.77463698387146,27.7486572265625],
[1.2503737211227417,0.77463698387146,27.7486572265625],[1.2503737211227417,1.57462477684021,26.3585205078125],[1.3358229398727417,1.57462477684021,26.4652099609375],
[1.2503737211227417,0.77463698387146,27.7486572265625],[1.3358229398727417,1.57462477684021,26.4652099609375],[1.3358229398727417,0.77463698387146,27.8577880859375],
[1.3358229398727417,0.77463698387146,27.8577880859375],[1.3358229398727417,1.57462477684021,26.4652099609375],[1.4307936429977417,1.57462477684021,26.558349609375],
[1.3358229398727417,0.77463698387146,27.8577880859375],[1.4307936429977417,1.57462477684021,26.558349609375],[1.4307936429977417,0.77463698387146,27.953125],
[1.4307936429977417,0.77463698387146,27.953125],[1.4307936429977417,1.57462477684021,26.558349609375],[1.5340651273727417,1.57462477684021,26.6363525390625],
[1.4307936429977417,0.77463698387146,27.953125],[1.5340651273727417,1.57462477684021,26.6363525390625],[1.5340651273727417,0.77463698387146,28.032958984375],
[1.5340651273727417,0.77463698387146,28.032958984375],[1.5340651273727417,1.57462477684021,26.6363525390625],[1.6444166898727417,1.57462477684021,26.6983642578125],
[1.5340651273727417,0.77463698387146,28.032958984375],[1.6444166898727417,1.57462477684021,26.6983642578125],[1.6444166898727417,0.77463698387146,28.096435546875],
[1.6444166898727417,0.77463698387146,28.096435546875],[1.6444166898727417,1.57462477684021,26.6983642578125],[1.7596510648727417,1.57462477684021,26.7431640625],
[1.6444166898727417,0.77463698387146,28.096435546875],[1.7596510648727417,1.57462477684021,26.7431640625],[1.7596510648727417,0.77463698387146,28.142333984375],
[1.7596510648727417,0.77463698387146,28.142333984375],[1.7596510648727417,1.57462477684021,26.7431640625],[1.8783034086227417,1.57462477684021,26.7703857421875],
[1.7596510648727417,0.77463698387146,28.142333984375],[1.8783034086227417,1.57462477684021,26.7703857421875],[1.8783034086227417,0.77463698387146,28.170166015625],
[1.8783034086227417,0.77463698387146,28.170166015625],[1.8783034086227417,1.57462477684021,26.7703857421875],[1.9989088773727417,1.57462477684021,26.779541015625],
[1.8783034086227417,0.77463698387146,28.170166015625],[1.9989088773727417,1.57462477684021,26.779541015625],[1.9989088773727417,0.77463698387146,28.1795654296875],
[1.0279616117477417,6.574624538421631,27.20654296875],[1.0219019651412964,6.351510524749756,26.780921936035156],[1.0219019651412964,6.574620723724365,27.164161682128906],
[1.0279616117477417,6.574624538421631,27.20654296875],[1.0279616117477417,5.774636745452881,25.828857421875],[1.0219019651412964,6.351510524749756,26.780921936035156],
[1.0279616117477417,5.774636745452881,25.828857421875],[1.0219019651412964,5.7746405601501465,25.787460327148438],[1.0219019651412964,6.351510524749756,26.780921936035156],
[1.0279616117477417,5.774636745452881,25.828857421875],[1.0279616117477417,6.574624538421631,27.20654296875],[1.0638502836227417,6.574624538421631,27.35400390625],
[1.0279616117477417,5.774636745452881,25.828857421875],[1.0638502836227417,6.574624538421631,27.35400390625],[1.0638502836227417,5.774636745452881,25.9730224609375],
[1.0638502836227417,5.774636745452881,25.9730224609375],[1.0638502836227417,6.574624538421631,27.35400390625],[1.1134108304977417,6.574624538421631,27.494873046875],
[1.0638502836227417,5.774636745452881,25.9730224609375],[1.1134108304977417,6.574624538421631,27.494873046875],[1.1134108304977417,5.774636745452881,26.110595703125],
[1.1134108304977417,5.774636745452881,26.110595703125],[1.1134108304977417,6.574624538421631,27.494873046875],[1.1759108304977417,6.574624538421631,27.626953125],
[1.1134108304977417,5.774636745452881,26.110595703125],[1.1759108304977417,6.574624538421631,27.626953125],[1.1759108304977417,5.774636745452881,26.23974609375],
[1.1759108304977417,5.774636745452881,26.23974609375],[1.1759108304977417,6.574624538421631,27.626953125],[1.2503737211227417,6.574624538421631,27.7486572265625],
[1.1759108304977417,5.774636745452881,26.23974609375],[1.2503737211227417,6.574624538421631,27.7486572265625],[1.2503737211227417,5.774636745452881,26.3585205078125],
[1.2503737211227417,5.774636745452881,26.3585205078125],[1.2503737211227417,6.574624538421631,27.7486572265625],[1.3358229398727417,6.574624538421631,27.8577880859375],
[1.2503737211227417,5.774636745452881,26.3585205078125],[1.3358229398727417,6.574624538421631,27.8577880859375],[1.3358229398727417,5.774636745452881,26.4652099609375],
[1.3358229398727417,5.774636745452881,26.4652099609375],[1.3358229398727417,6.574624538421631,27.8577880859375],[1.4307936429977417,6.574624538421631,27.953125],
[1.3358229398727417,5.774636745452881,26.4652099609375],[1.4307936429977417,6.574624538421631,27.953125],[1.4307936429977417,5.774636745452881,26.558349609375],
[1.4307936429977417,5.774636745452881,26.558349609375],[1.4307936429977417,6.574624538421631,27.953125],[1.5340651273727417,6.574624538421631,28.032958984375],
[1.4307936429977417,5.774636745452881,26.558349609375],[1.5340651273727417,6.574624538421631,28.032958984375],[1.5340651273727417,5.774636745452881,26.6363525390625],
[1.5340651273727417,5.774636745452881,26.6363525390625],[1.5340651273727417,6.574624538421631,28.032958984375],[1.6444166898727417,6.574624538421631,28.096435546875],
[1.5340651273727417,5.774636745452881,26.6363525390625],[1.6444166898727417,6.574624538421631,28.096435546875],[1.6444166898727417,5.774636745452881,26.6983642578125],
[1.6444166898727417,5.774636745452881,26.6983642578125],[1.6444166898727417,6.574624538421631,28.096435546875],[1.7596510648727417,6.574624538421631,28.142333984375],
[1.6444166898727417,5.774636745452881,26.6983642578125],[1.7596510648727417,6.574624538421631,28.142333984375],[1.7596510648727417,5.774636745452881,26.7431640625],
[1.7596510648727417,5.774636745452881,26.7431640625],[1.7596510648727417,6.574624538421631,28.142333984375],[1.8783034086227417,6.574624538421631,28.170166015625],
[1.7596510648727417,5.774636745452881,26.7431640625],[1.8783034086227417,6.574624538421631,28.170166015625],[1.8783034086227417,5.774636745452881,26.7703857421875],
[1.8783034086227417,5.774636745452881,26.7703857421875],[1.8783034086227417,6.574624538421631,28.170166015625],[1.9989088773727417,6.574624538421631,28.1795654296875],
[1.8783034086227417,5.774636745452881,26.7703857421875],[1.9989088773727417,6.574624538421631,28.1795654296875],[1.9989088773727417,5.774636745452881,26.779541015625],
[1.0279616117477417,0.77463698387146,30.552490234375],[1.0219019651412964,0.997750997543335,30.978111267089844],[1.0219019651412964,0.7746407985687256,30.594871520996094],
[1.0279616117477417,0.77463698387146,30.552490234375],[1.0279616117477417,1.57462477684021,31.93017578125],[1.0219019651412964,0.997750997543335,30.978111267089844],
[1.0279616117477417,1.57462477684021,31.93017578125],[1.0219019651412964,1.5746209621429443,31.97157096862793],[1.0219019651412964,0.997750997543335,30.978111267089844],
[1.0279616117477417,1.57462477684021,31.93017578125],[1.0279616117477417,0.77463698387146,30.552490234375],[1.0638502836227417,0.77463698387146,30.405029296875],
[1.0279616117477417,1.57462477684021,31.93017578125],[1.0638502836227417,0.77463698387146,30.405029296875],[1.0638502836227417,1.57462477684021,31.7860107421875],
[1.0638502836227417,1.57462477684021,31.7860107421875],[1.0638502836227417,0.77463698387146,30.405029296875],[1.1134108304977417,0.77463698387146,30.26416015625],
[1.0638502836227417,1.57462477684021,31.7860107421875],[1.1134108304977417,0.77463698387146,30.26416015625],[1.1134108304977417,1.57462477684021,31.6484375],
[1.1134108304977417,1.57462477684021,31.6484375],[1.1134108304977417,0.77463698387146,30.26416015625],[1.1759108304977417,0.77463698387146,30.132080078125],
[1.1134108304977417,1.57462477684021,31.6484375],[1.1759108304977417,0.77463698387146,30.132080078125],[1.1759108304977417,1.57462477684021,31.519287109375],
[1.1759108304977417,1.57462477684021,31.519287109375],[1.1759108304977417,0.77463698387146,30.132080078125],[1.2503737211227417,0.77463698387146,30.0103759765625],
[1.1759108304977417,1.57462477684021,31.519287109375],[1.2503737211227417,0.77463698387146,30.0103759765625],[1.2503737211227417,1.57462477684021,31.4005126953125],
[1.2503737211227417,1.57462477684021,31.4005126953125],[1.2503737211227417,0.77463698387146,30.0103759765625],[1.3358229398727417,0.77463698387146,29.9012451171875],
[1.2503737211227417,1.57462477684021,31.4005126953125],[1.3358229398727417,0.77463698387146,29.9012451171875],[1.3358229398727417,1.57462477684021,31.2938232421875],
[1.3358229398727417,1.57462477684021,31.2938232421875],[1.3358229398727417,0.77463698387146,29.9012451171875],[1.4307936429977417,0.77463698387146,29.805908203125],
[1.3358229398727417,1.57462477684021,31.2938232421875],[1.4307936429977417,0.77463698387146,29.805908203125],[1.4307936429977417,1.57462477684021,31.20068359375],
[1.4307936429977417,1.57462477684021,31.20068359375],[1.4307936429977417,0.77463698387146,29.805908203125],[1.5340651273727417,0.77463698387146,29.72607421875],
[1.4307936429977417,1.57462477684021,31.20068359375],[1.5340651273727417,0.77463698387146,29.72607421875],[1.5340651273727417,1.57462477684021,31.1226806640625],
[1.5340651273727417,1.57462477684021,31.1226806640625],[1.5340651273727417,0.77463698387146,29.72607421875],[1.6444166898727417,0.77463698387146,29.66259765625],
[1.5340651273727417,1.57462477684021,31.1226806640625],[1.6444166898727417,0.77463698387146,29.66259765625],[1.6444166898727417,1.57462477684021,31.0606689453125],
[1.6444166898727417,1.57462477684021,31.0606689453125],[1.6444166898727417,0.77463698387146,29.66259765625],[1.7596510648727417,0.77463698387146,29.61669921875],
[1.6444166898727417,1.57462477684021,31.0606689453125],[1.7596510648727417,0.77463698387146,29.61669921875],[1.7596510648727417,1.57462477684021,31.015869140625],
[1.7596510648727417,1.57462477684021,31.015869140625],[1.7596510648727417,0.77463698387146,29.61669921875],[1.8783034086227417,0.77463698387146,29.5888671875],
[1.7596510648727417,1.57462477684021,31.015869140625],[1.8783034086227417,0.77463698387146,29.5888671875],[1.8783034086227417,1.57462477684021,30.9886474609375],
[1.8783034086227417,1.57462477684021,30.9886474609375],[1.8783034086227417,0.77463698387146,29.5888671875],[1.9989088773727417,0.77463698387146,29.5794677734375],
[1.8783034086227417,1.57462477684021,30.9886474609375],[1.9989088773727417,0.77463698387146,29.5794677734375],[1.9989088773727417,1.57462477684021,30.9794921875],
[1.0279616117477417,2.9746339321136475,25.0408935546875],[1.0219019651412964,2.5841808319091797,25.219249725341797],[1.0219019651412964,2.974630832672119,25],
[1.0279616117477417,2.9746339321136475,25.0408935546875],[1.0279616117477417,1.57462477684021,25.828857421875],[1.0219019651412964,2.5841808319091797,25.219249725341797],
[1.0279616117477417,1.57462477684021,25.828857421875],[1.0219019651412964,1.5746209621429443,25.787460327148438],[1.0219019651412964,2.5841808319091797,25.219249725341797],
[1.0279616117477417,1.57462477684021,25.828857421875],[1.0279616117477417,2.9746339321136475,25.0408935546875],[1.0638502836227417,2.9746339321136475,25.18310546875],
[1.0279616117477417,1.57462477684021,25.828857421875],[1.0638502836227417,2.9746339321136475,25.18310546875],[1.0638502836227417,1.57462477684021,25.9730224609375],
[1.0638502836227417,1.57462477684021,25.9730224609375],[1.0638502836227417,2.9746339321136475,25.18310546875],[1.1134108304977417,2.9746339321136475,25.3189697265625],
[1.0638502836227417,1.57462477684021,25.9730224609375],[1.1134108304977417,2.9746339321136475,25.3189697265625],[1.1134108304977417,1.57462477684021,26.110595703125],
[1.1134108304977417,1.57462477684021,26.110595703125],[1.1134108304977417,2.9746339321136475,25.3189697265625],[1.1759108304977417,2.9746339321136475,25.446533203125],
[1.1134108304977417,1.57462477684021,26.110595703125],[1.1759108304977417,2.9746339321136475,25.446533203125],[1.1759108304977417,1.57462477684021,26.23974609375],
[1.1759108304977417,1.57462477684021,26.23974609375],[1.1759108304977417,2.9746339321136475,25.446533203125],[1.2503737211227417,2.9746339321136475,25.5638427734375],
[1.1759108304977417,1.57462477684021,26.23974609375],[1.2503737211227417,2.9746339321136475,25.5638427734375],[1.2503737211227417,1.57462477684021,26.3585205078125],
[1.2503737211227417,1.57462477684021,26.3585205078125],[1.2503737211227417,2.9746339321136475,25.5638427734375],[1.3358229398727417,2.9746339321136475,25.669189453125],
[1.2503737211227417,1.57462477684021,26.3585205078125],[1.3358229398727417,2.9746339321136475,25.669189453125],[1.3358229398727417,1.57462477684021,26.4652099609375],
[1.3358229398727417,1.57462477684021,26.4652099609375],[1.3358229398727417,2.9746339321136475,25.669189453125],[1.4307936429977417,2.9746339321136475,25.7611083984375],
[1.3358229398727417,1.57462477684021,26.4652099609375],[1.4307936429977417,2.9746339321136475,25.7611083984375],[1.4307936429977417,1.57462477684021,26.558349609375],
[1.4307936429977417,1.57462477684021,26.558349609375],[1.4307936429977417,2.9746339321136475,25.7611083984375],[1.5340651273727417,2.9746339321136475,25.838134765625],
[1.4307936429977417,1.57462477684021,26.558349609375],[1.5340651273727417,2.9746339321136475,25.838134765625],[1.5340651273727417,1.57462477684021,26.6363525390625],
[1.5340651273727417,1.57462477684021,26.6363525390625],[1.5340651273727417,2.9746339321136475,25.838134765625],[1.6444166898727417,2.9746339321136475,25.8992919921875],
[1.5340651273727417,1.57462477684021,26.6363525390625],[1.6444166898727417,2.9746339321136475,25.8992919921875],[1.6444166898727417,1.57462477684021,26.6983642578125],
[1.6444166898727417,1.57462477684021,26.6983642578125],[1.6444166898727417,2.9746339321136475,25.8992919921875],[1.7596510648727417,2.9746339321136475,25.943603515625],
[1.6444166898727417,1.57462477684021,26.6983642578125],[1.7596510648727417,2.9746339321136475,25.943603515625],[1.7596510648727417,1.57462477684021,26.7431640625],
[1.7596510648727417,1.57462477684021,26.7431640625],[1.7596510648727417,2.9746339321136475,25.943603515625],[1.8783034086227417,2.9746339321136475,25.970458984375],
[1.7596510648727417,1.57462477684021,26.7431640625],[1.8783034086227417,2.9746339321136475,25.970458984375],[1.8783034086227417,1.57462477684021,26.7703857421875],
[1.8783034086227417,1.57462477684021,26.7703857421875],[1.8783034086227417,2.9746339321136475,25.970458984375],[1.9989088773727417,2.9746339321136475,25.9794921875],
[1.8783034086227417,1.57462477684021,26.7703857421875],[1.9989088773727417,2.9746339321136475,25.9794921875],[1.9989088773727417,1.57462477684021,26.779541015625],
[1.0279616117477417,4.374627590179443,25.0408935546875],[1.0219019651412964,3.9841809272766113,25],[1.0219019651412964,4.374630928039551,25],
[1.0279616117477417,4.374627590179443,25.0408935546875],[1.0279616117477417,2.9746339321136475,25.0408935546875],[1.0219019651412964,3.9841809272766113,25],
[1.0279616117477417,2.9746339321136475,25.0408935546875],[1.0219019651412964,2.974630832672119,25],[1.0219019651412964,3.9841809272766113,25],
[1.0279616117477417,2.9746339321136475,25.0408935546875],[1.0279616117477417,4.374627590179443,25.0408935546875],[1.0638502836227417,4.374627590179443,25.18310546875],
[1.0279616117477417,2.9746339321136475,25.0408935546875],[1.0638502836227417,4.374627590179443,25.18310546875],[1.0638502836227417,2.9746339321136475,25.18310546875],
[1.0638502836227417,2.9746339321136475,25.18310546875],[1.0638502836227417,4.374627590179443,25.18310546875],[1.1134108304977417,4.374627590179443,25.3189697265625],
[1.0638502836227417,2.9746339321136475,25.18310546875],[1.1134108304977417,4.374627590179443,25.3189697265625],[1.1134108304977417,2.9746339321136475,25.3189697265625],
[1.1134108304977417,2.9746339321136475,25.3189697265625],[1.1134108304977417,4.374627590179443,25.3189697265625],[1.1759108304977417,4.374627590179443,25.446533203125],
[1.1134108304977417,2.9746339321136475,25.3189697265625],[1.1759108304977417,4.374627590179443,25.446533203125],[1.1759108304977417,2.9746339321136475,25.446533203125],
[1.1759108304977417,2.9746339321136475,25.446533203125],[1.1759108304977417,4.374627590179443,25.446533203125],[1.2503737211227417,4.374627590179443,25.5638427734375],
[1.1759108304977417,2.9746339321136475,25.446533203125],[1.2503737211227417,4.374627590179443,25.5638427734375],[1.2503737211227417,2.9746339321136475,25.5638427734375],
[1.2503737211227417,2.9746339321136475,25.5638427734375],[1.2503737211227417,4.374627590179443,25.5638427734375],[1.3358229398727417,4.374627590179443,25.669189453125],
[1.2503737211227417,2.9746339321136475,25.5638427734375],[1.3358229398727417,4.374627590179443,25.669189453125],[1.3358229398727417,2.9746339321136475,25.669189453125],
[1.3358229398727417,2.9746339321136475,25.669189453125],[1.3358229398727417,4.374627590179443,25.669189453125],[1.4307936429977417,4.374627590179443,25.7611083984375],
[1.3358229398727417,2.9746339321136475,25.669189453125],[1.4307936429977417,4.374627590179443,25.7611083984375],[1.4307936429977417,2.9746339321136475,25.7611083984375],
[1.4307936429977417,2.9746339321136475,25.7611083984375],[1.4307936429977417,4.374627590179443,25.7611083984375],[1.5340651273727417,4.374627590179443,25.838134765625],
[1.4307936429977417,2.9746339321136475,25.7611083984375],[1.5340651273727417,4.374627590179443,25.838134765625],[1.5340651273727417,2.9746339321136475,25.838134765625],
[1.5340651273727417,2.9746339321136475,25.838134765625],[1.5340651273727417,4.374627590179443,25.838134765625],[1.6444166898727417,4.374627590179443,25.8992919921875],
[1.5340651273727417,2.9746339321136475,25.838134765625],[1.6444166898727417,4.374627590179443,25.8992919921875],[1.6444166898727417,2.9746339321136475,25.8992919921875],
[1.6444166898727417,2.9746339321136475,25.8992919921875],[1.6444166898727417,4.374627590179443,25.8992919921875],[1.7596510648727417,4.374627590179443,25.943603515625],
[1.6444166898727417,2.9746339321136475,25.8992919921875],[1.7596510648727417,4.374627590179443,25.943603515625],[1.7596510648727417,2.9746339321136475,25.943603515625],
[1.7596510648727417,2.9746339321136475,25.943603515625],[1.7596510648727417,4.374627590179443,25.943603515625],[1.8783034086227417,4.374627590179443,25.970458984375],
[1.7596510648727417,2.9746339321136475,25.943603515625],[1.8783034086227417,4.374627590179443,25.970458984375],[1.8783034086227417,2.9746339321136475,25.970458984375],
[1.8783034086227417,2.9746339321136475,25.970458984375],[1.8783034086227417,4.374627590179443,25.970458984375],[1.9989088773727417,4.374627590179443,25.9794921875],
[1.8783034086227417,2.9746339321136475,25.970458984375],[1.9989088773727417,4.374627590179443,25.9794921875],[1.9989088773727417,2.9746339321136475,25.9794921875],
[1.0279616117477417,4.374627590179443,32.7181396484375],[1.0219019651412964,4.76508092880249,32.53977966308594],[1.0219019651412964,4.374630928039551,32.759029388427734],
[1.0279616117477417,4.374627590179443,32.7181396484375],[1.0279616117477417,5.774636745452881,31.93017578125],[1.0219019651412964,4.76508092880249,32.53977966308594],
[1.0279616117477417,5.774636745452881,31.93017578125],[1.0219019651412964,5.7746405601501465,31.97157096862793],[1.0219019651412964,4.76508092880249,32.53977966308594],
[1.0279616117477417,5.774636745452881,31.93017578125],[1.0279616117477417,4.374627590179443,32.7181396484375],[1.0638502836227417,4.374627590179443,32.575927734375],
[1.0279616117477417,5.774636745452881,31.93017578125],[1.0638502836227417,4.374627590179443,32.575927734375],[1.0638502836227417,5.774636745452881,31.7860107421875],
[1.0638502836227417,5.774636745452881,31.7860107421875],[1.0638502836227417,4.374627590179443,32.575927734375],[1.1134108304977417,4.374627590179443,32.4400634765625],
[1.0638502836227417,5.774636745452881,31.7860107421875],[1.1134108304977417,4.374627590179443,32.4400634765625],[1.1134108304977417,5.774636745452881,31.6484375],
[1.1134108304977417,5.774636745452881,31.6484375],[1.1134108304977417,4.374627590179443,32.4400634765625],[1.1759108304977417,4.374627590179443,32.3125],
[1.1134108304977417,5.774636745452881,31.6484375],[1.1759108304977417,4.374627590179443,32.3125],[1.1759108304977417,5.774636745452881,31.519287109375],
[1.1759108304977417,5.774636745452881,31.519287109375],[1.1759108304977417,4.374627590179443,32.3125],[1.2503737211227417,4.374627590179443,32.1951904296875],
[1.1759108304977417,5.774636745452881,31.519287109375],[1.2503737211227417,4.374627590179443,32.1951904296875],[1.2503737211227417,5.774636745452881,31.4005126953125],
[1.2503737211227417,5.774636745452881,31.4005126953125],[1.2503737211227417,4.374627590179443,32.1951904296875],[1.3358229398727417,4.374627590179443,32.08984375],
[1.2503737211227417,5.774636745452881,31.4005126953125],[1.3358229398727417,4.374627590179443,32.08984375],[1.3358229398727417,5.774636745452881,31.2938232421875],
[1.3358229398727417,5.774636745452881,31.2938232421875],[1.3358229398727417,4.374627590179443,32.08984375],[1.4307936429977417,4.374627590179443,31.9979248046875],
[1.3358229398727417,5.774636745452881,31.2938232421875],[1.4307936429977417,4.374627590179443,31.9979248046875],[1.4307936429977417,5.774636745452881,31.20068359375],
[1.4307936429977417,5.774636745452881,31.20068359375],[1.4307936429977417,4.374627590179443,31.9979248046875],[1.5340651273727417,4.374627590179443,31.9208984375],
[1.4307936429977417,5.774636745452881,31.20068359375],[1.5340651273727417,4.374627590179443,31.9208984375],[1.5340651273727417,5.774636745452881,31.1226806640625],
[1.5340651273727417,5.774636745452881,31.1226806640625],[1.5340651273727417,4.374627590179443,31.9208984375],[1.6444166898727417,4.374627590179443,31.8597412109375],
[1.5340651273727417,5.774636745452881,31.1226806640625],[1.6444166898727417,4.374627590179443,31.8597412109375],[1.6444166898727417,5.774636745452881,31.0606689453125],
[1.6444166898727417,5.774636745452881,31.0606689453125],[1.6444166898727417,4.374627590179443,31.8597412109375],[1.7596510648727417,4.374627590179443,31.8154296875],
[1.6444166898727417,5.774636745452881,31.0606689453125],[1.7596510648727417,4.374627590179443,31.8154296875],[1.7596510648727417,5.774636745452881,31.015869140625],
[1.7596510648727417,5.774636745452881,31.015869140625],[1.7596510648727417,4.374627590179443,31.8154296875],[1.8783034086227417,4.374627590179443,31.78857421875],
[1.7596510648727417,5.774636745452881,31.015869140625],[1.8783034086227417,4.374627590179443,31.78857421875],[1.8783034086227417,5.774636745452881,30.9886474609375],
[1.8783034086227417,5.774636745452881,30.9886474609375],[1.8783034086227417,4.374627590179443,31.78857421875],[1.9989088773727417,4.374627590179443,31.779541015625],
[1.8783034086227417,5.774636745452881,30.9886474609375],[1.9989088773727417,4.374627590179443,31.779541015625],[1.9989088773727417,5.774636745452881,30.9794921875],
[1.0279616117477417,2.9746339321136475,32.7181396484375],[1.0219019651412964,3.3650808334350586,32.759029388427734],[1.0219019651412964,2.974630832672119,32.759029388427734],
[1.0279616117477417,2.9746339321136475,32.7181396484375],[1.0279616117477417,4.374627590179443,32.7181396484375],[1.0219019651412964,3.3650808334350586,32.759029388427734],
[1.0279616117477417,4.374627590179443,32.7181396484375],[1.0219019651412964,4.374630928039551,32.759029388427734],[1.0219019651412964,3.3650808334350586,32.759029388427734],
[1.0279616117477417,4.374627590179443,32.7181396484375],[1.0279616117477417,2.9746339321136475,32.7181396484375],[1.0638502836227417,2.9746339321136475,32.575927734375],
[1.0279616117477417,4.374627590179443,32.7181396484375],[1.0638502836227417,2.9746339321136475,32.575927734375],[1.0638502836227417,4.374627590179443,32.575927734375],
[1.0638502836227417,4.374627590179443,32.575927734375],[1.0638502836227417,2.9746339321136475,32.575927734375],[1.1134108304977417,2.9746339321136475,32.4400634765625],
[1.0638502836227417,4.374627590179443,32.575927734375],[1.1134108304977417,2.9746339321136475,32.4400634765625],[1.1134108304977417,4.374627590179443,32.4400634765625],
[1.1134108304977417,4.374627590179443,32.4400634765625],[1.1134108304977417,2.9746339321136475,32.4400634765625],[1.1759108304977417,2.9746339321136475,32.3125],
[1.1134108304977417,4.374627590179443,32.4400634765625],[1.1759108304977417,2.9746339321136475,32.3125],[1.1759108304977417,4.374627590179443,32.3125],
[1.1759108304977417,4.374627590179443,32.3125],[1.1759108304977417,2.9746339321136475,32.3125],[1.2503737211227417,2.9746339321136475,32.1951904296875],
[1.1759108304977417,4.374627590179443,32.3125],[1.2503737211227417,2.9746339321136475,32.1951904296875],[1.2503737211227417,4.374627590179443,32.1951904296875],
[1.2503737211227417,4.374627590179443,32.1951904296875],[1.2503737211227417,2.9746339321136475,32.1951904296875],[1.3358229398727417,2.9746339321136475,32.08984375],
[1.2503737211227417,4.374627590179443,32.1951904296875],[1.3358229398727417,2.9746339321136475,32.08984375],[1.3358229398727417,4.374627590179443,32.08984375],
[1.3358229398727417,4.374627590179443,32.08984375],[1.3358229398727417,2.9746339321136475,32.08984375],[1.4307936429977417,2.9746339321136475,31.9979248046875],
[1.3358229398727417,4.374627590179443,32.08984375],[1.4307936429977417,2.9746339321136475,31.9979248046875],[1.4307936429977417,4.374627590179443,31.9979248046875],
[1.4307936429977417,4.374627590179443,31.9979248046875],[1.4307936429977417,2.9746339321136475,31.9979248046875],[1.5340651273727417,2.9746339321136475,31.9208984375],
[1.4307936429977417,4.374627590179443,31.9979248046875],[1.5340651273727417,2.9746339321136475,31.9208984375],[1.5340651273727417,4.374627590179443,31.9208984375],
[1.5340651273727417,4.374627590179443,31.9208984375],[1.5340651273727417,2.9746339321136475,31.9208984375],[1.6444166898727417,2.9746339321136475,31.8597412109375],
[1.5340651273727417,4.374627590179443,31.9208984375],[1.6444166898727417,2.9746339321136475,31.8597412109375],[1.6444166898727417,4.374627590179443,31.8597412109375],
[1.6444166898727417,4.374627590179443,31.8597412109375],[1.6444166898727417,2.9746339321136475,31.8597412109375],[1.7596510648727417,2.9746339321136475,31.8154296875],
[1.6444166898727417,4.374627590179443,31.8597412109375],[1.7596510648727417,2.9746339321136475,31.8154296875],[1.7596510648727417,4.374627590179443,31.8154296875],
[1.7596510648727417,4.374627590179443,31.8154296875],[1.7596510648727417,2.9746339321136475,31.8154296875],[1.8783034086227417,2.9746339321136475,31.78857421875],
[1.7596510648727417,4.374627590179443,31.8154296875],[1.8783034086227417,2.9746339321136475,31.78857421875],[1.8783034086227417,4.374627590179443,31.78857421875],
[1.8783034086227417,4.374627590179443,31.78857421875],[1.8783034086227417,2.9746339321136475,31.78857421875],[1.9989088773727417,2.9746339321136475,31.779541015625],
[1.8783034086227417,4.374627590179443,31.78857421875],[1.9989088773727417,2.9746339321136475,31.779541015625],[1.9989088773727417,4.374627590179443,31.779541015625],
[1.0279616117477417,5.774636745452881,0.828857421875],[1.0219019651412964,5.384181022644043,0.5682106018066406],[1.0219019651412964,5.7746405601501465,0.7874603271484375],
[1.0279616117477417,5.774636745452881,0.828857421875],[1.0279616117477417,4.374627590179443,0.040892601013183594],[1.0219019651412964,5.384181022644043,0.5682106018066406],
[1.0279616117477417,4.374627590179443,0.040892601013183594],[1.0219019651412964,4.374630928039551,-9.5367431640625e-7],[1.0219019651412964,5.384181022644043,0.5682106018066406],
[1.0279616117477417,4.374627590179443,0.040892601013183594],[1.0279616117477417,5.774636745452881,0.828857421875],[1.0638502836227417,5.774636745452881,0.9730224609375],
[1.0279616117477417,4.374627590179443,0.040892601013183594],[1.0638502836227417,5.774636745452881,0.9730224609375],[1.0638502836227417,4.374627590179443,0.1831045150756836],
[1.0638502836227417,4.374627590179443,0.1831045150756836],[1.0638502836227417,5.774636745452881,0.9730224609375],[1.1134108304977417,5.774636745452881,1.110595703125],
[1.0638502836227417,4.374627590179443,0.1831045150756836],[1.1134108304977417,5.774636745452881,1.110595703125],[1.1134108304977417,4.374627590179443,0.3189687728881836],
[1.1134108304977417,4.374627590179443,0.3189687728881836],[1.1134108304977417,5.774636745452881,1.110595703125],[1.1759108304977417,5.774636745452881,1.23974609375],
[1.1134108304977417,4.374627590179443,0.3189687728881836],[1.1759108304977417,5.774636745452881,1.23974609375],[1.1759108304977417,4.374627590179443,0.4465322494506836],
[1.1759108304977417,4.374627590179443,0.4465322494506836],[1.1759108304977417,5.774636745452881,1.23974609375],[1.2503737211227417,5.774636745452881,1.3585205078125],
[1.1759108304977417,4.374627590179443,0.4465322494506836],[1.2503737211227417,5.774636745452881,1.3585205078125],[1.2503737211227417,4.374627590179443,0.5638427734375],
[1.2503737211227417,4.374627590179443,0.5638427734375],[1.2503737211227417,5.774636745452881,1.3585205078125],[1.3358229398727417,5.774636745452881,1.4652099609375],
[1.2503737211227417,4.374627590179443,0.5638427734375],[1.3358229398727417,5.774636745452881,1.4652099609375],[1.3358229398727417,4.374627590179443,0.669189453125],
[1.3358229398727417,4.374627590179443,0.669189453125],[1.3358229398727417,5.774636745452881,1.4652099609375],[1.4307936429977417,5.774636745452881,1.5583486557006836],
[1.3358229398727417,4.374627590179443,0.669189453125],[1.4307936429977417,5.774636745452881,1.5583486557006836],[1.4307936429977417,4.374627590179443,0.7611083984375],
[1.4307936429977417,4.374627590179443,0.7611083984375],[1.4307936429977417,5.774636745452881,1.5583486557006836],[1.5340651273727417,5.774636745452881,1.6363515853881836],
[1.4307936429977417,4.374627590179443,0.7611083984375],[1.5340651273727417,5.774636745452881,1.6363515853881836],[1.5340651273727417,4.374627590179443,0.838134765625],
[1.5340651273727417,4.374627590179443,0.838134765625],[1.5340651273727417,5.774636745452881,1.6363515853881836],[1.6444166898727417,5.774636745452881,1.6983633041381836],
[1.5340651273727417,4.374627590179443,0.838134765625],[1.6444166898727417,5.774636745452881,1.6983633041381836],[1.6444166898727417,4.374627590179443,0.8992919921875],
[1.6444166898727417,4.374627590179443,0.8992919921875],[1.6444166898727417,5.774636745452881,1.6983633041381836],[1.7596510648727417,5.774636745452881,1.7431631088256836],
[1.6444166898727417,4.374627590179443,0.8992919921875],[1.7596510648727417,5.774636745452881,1.7431631088256836],[1.7596510648727417,4.374627590179443,0.943603515625],
[1.7596510648727417,4.374627590179443,0.943603515625],[1.7596510648727417,5.774636745452881,1.7431631088256836],[1.8783034086227417,5.774636745452881,1.7703847885131836],
[1.7596510648727417,4.374627590179443,0.943603515625],[1.8783034086227417,5.774636745452881,1.7703847885131836],[1.8783034086227417,4.374627590179443,0.970458984375],
[1.8783034086227417,4.374627590179443,0.970458984375],[1.8783034086227417,5.774636745452881,1.7703847885131836],[1.9989088773727417,5.774636745452881,1.7795400619506836],
[1.8783034086227417,4.374627590179443,0.970458984375],[1.9989088773727417,5.774636745452881,1.7795400619506836],[1.9989088773727417,4.374627590179443,0.9794921875],
[1.0279616117477417,5.774636745452881,6.930174827575684],[1.0219019651412964,5.997750759124756,6.588330268859863],[1.0219019651412964,5.7746405601501465,6.97157096862793],
[1.0279616117477417,5.774636745452881,6.930174827575684],[1.0279616117477417,6.574624538421631,5.552489280700684],[1.0219019651412964,5.997750759124756,6.588330268859863],
[1.0279616117477417,6.574624538421631,5.552489280700684],[1.0219019651412964,6.574620723724365,5.594870567321777],[1.0219019651412964,5.997750759124756,6.588330268859863],
[1.0279616117477417,6.574624538421631,5.552489280700684],[1.0279616117477417,5.774636745452881,6.930174827575684],[1.0638502836227417,5.774636745452881,6.786009788513184],
[1.0279616117477417,6.574624538421631,5.552489280700684],[1.0638502836227417,5.774636745452881,6.786009788513184],[1.0638502836227417,6.574624538421631,5.405028343200684],
[1.0638502836227417,6.574624538421631,5.405028343200684],[1.0638502836227417,5.774636745452881,6.786009788513184],[1.1134108304977417,5.774636745452881,6.648436546325684],
[1.0638502836227417,6.574624538421631,5.405028343200684],[1.1134108304977417,5.774636745452881,6.648436546325684],[1.1134108304977417,6.574624538421631,5.264159202575684],
[1.1134108304977417,6.574624538421631,5.264159202575684],[1.1134108304977417,5.774636745452881,6.648436546325684],[1.1759108304977417,5.774636745452881,6.519286155700684],
[1.1134108304977417,6.574624538421631,5.264159202575684],[1.1759108304977417,5.774636745452881,6.519286155700684],[1.1759108304977417,6.574624538421631,5.132079124450684],
[1.1759108304977417,6.574624538421631,5.132079124450684],[1.1759108304977417,5.774636745452881,6.519286155700684],[1.2503737211227417,5.774636745452881,6.400511741638184],
[1.1759108304977417,6.574624538421631,5.132079124450684],[1.2503737211227417,5.774636745452881,6.400511741638184],[1.2503737211227417,6.574624538421631,5.010375022888184],
[1.2503737211227417,6.574624538421631,5.010375022888184],[1.2503737211227417,5.774636745452881,6.400511741638184],[1.3358229398727417,5.774636745452881,6.293822288513184],
[1.2503737211227417,6.574624538421631,5.010375022888184],[1.3358229398727417,5.774636745452881,6.293822288513184],[1.3358229398727417,6.574624538421631,4.901244163513184],
[1.3358229398727417,6.574624538421631,4.901244163513184],[1.3358229398727417,5.774636745452881,6.293822288513184],[1.4307936429977417,5.774636745452881,6.200682640075684],
[1.3358229398727417,6.574624538421631,4.901244163513184],[1.4307936429977417,5.774636745452881,6.200682640075684],[1.4307936429977417,6.574624538421631,4.805907249450684],
[1.4307936429977417,6.574624538421631,4.805907249450684],[1.4307936429977417,5.774636745452881,6.200682640075684],[1.5340651273727417,5.774636745452881,6.122679710388184],
[1.4307936429977417,6.574624538421631,4.805907249450684],[1.5340651273727417,5.774636745452881,6.122679710388184],[1.5340651273727417,6.574624538421631,4.726073265075684],
[1.5340651273727417,6.574624538421631,4.726073265075684],[1.5340651273727417,5.774636745452881,6.122679710388184],[1.6444166898727417,5.774636745452881,6.060667991638184],
[1.5340651273727417,6.574624538421631,4.726073265075684],[1.6444166898727417,5.774636745452881,6.060667991638184],[1.6444166898727417,6.574624538421631,4.662596702575684],
[1.6444166898727417,6.574624538421631,4.662596702575684],[1.6444166898727417,5.774636745452881,6.060667991638184],[1.7596510648727417,5.774636745452881,6.015868186950684],
[1.6444166898727417,6.574624538421631,4.662596702575684],[1.7596510648727417,5.774636745452881,6.015868186950684],[1.7596510648727417,6.574624538421631,4.616698265075684],
[1.7596510648727417,6.574624538421631,4.616698265075684],[1.7596510648727417,5.774636745452881,6.015868186950684],[1.8783034086227417,5.774636745452881,5.988646507263184],
[1.7596510648727417,6.574624538421631,4.616698265075684],[1.8783034086227417,5.774636745452881,5.988646507263184],[1.8783034086227417,6.574624538421631,4.588866233825684],
[1.8783034086227417,6.574624538421631,4.588866233825684],[1.8783034086227417,5.774636745452881,5.988646507263184],[1.9989088773727417,5.774636745452881,5.979491233825684],
[1.8783034086227417,6.574624538421631,4.588866233825684],[1.9989088773727417,5.774636745452881,5.979491233825684],[1.9989088773727417,6.574624538421631,4.579466819763184],
[1.0279616117477417,1.57462477684021,6.930174827575684],[1.0219019651412964,1.9650808572769165,7.190820693969727],[1.0219019651412964,1.5746209621429443,6.97157096862793],
[1.0279616117477417,1.57462477684021,6.930174827575684],[1.0279616117477417,2.9746339321136475,7.718138694763184],[1.0219019651412964,1.9650808572769165,7.190820693969727],
[1.0279616117477417,2.9746339321136475,7.718138694763184],[1.0219019651412964,2.974630832672119,7.759030342102051],[1.0219019651412964,1.9650808572769165,7.190820693969727],
[1.0279616117477417,2.9746339321136475,7.718138694763184],[1.0279616117477417,1.57462477684021,6.930174827575684],[1.0638502836227417,1.57462477684021,6.786009788513184],
[1.0279616117477417,2.9746339321136475,7.718138694763184],[1.0638502836227417,1.57462477684021,6.786009788513184],[1.0638502836227417,2.9746339321136475,7.575926780700684],
[1.0638502836227417,2.9746339321136475,7.575926780700684],[1.0638502836227417,1.57462477684021,6.786009788513184],[1.1134108304977417,1.57462477684021,6.648436546325684],
[1.0638502836227417,2.9746339321136475,7.575926780700684],[1.1134108304977417,1.57462477684021,6.648436546325684],[1.1134108304977417,2.9746339321136475,7.440062522888184],
[1.1134108304977417,2.9746339321136475,7.440062522888184],[1.1134108304977417,1.57462477684021,6.648436546325684],[1.1759108304977417,1.57462477684021,6.519286155700684],
[1.1134108304977417,2.9746339321136475,7.440062522888184],[1.1759108304977417,1.57462477684021,6.519286155700684],[1.1759108304977417,2.9746339321136475,7.312499046325684],
[1.1759108304977417,2.9746339321136475,7.312499046325684],[1.1759108304977417,1.57462477684021,6.519286155700684],[1.2503737211227417,1.57462477684021,6.400511741638184],
[1.1759108304977417,2.9746339321136475,7.312499046325684],[1.2503737211227417,1.57462477684021,6.400511741638184],[1.2503737211227417,2.9746339321136475,7.195189476013184],
[1.2503737211227417,2.9746339321136475,7.195189476013184],[1.2503737211227417,1.57462477684021,6.400511741638184],[1.3358229398727417,1.57462477684021,6.293822288513184],
[1.2503737211227417,2.9746339321136475,7.195189476013184],[1.3358229398727417,1.57462477684021,6.293822288513184],[1.3358229398727417,2.9746339321136475,7.089842796325684],
[1.3358229398727417,2.9746339321136475,7.089842796325684],[1.3358229398727417,1.57462477684021,6.293822288513184],[1.4307936429977417,1.57462477684021,6.200682640075684],
[1.3358229398727417,2.9746339321136475,7.089842796325684],[1.4307936429977417,1.57462477684021,6.200682640075684],[1.4307936429977417,2.9746339321136475,6.997923851013184],
[1.4307936429977417,2.9746339321136475,6.997923851013184],[1.4307936429977417,1.57462477684021,6.200682640075684],[1.5340651273727417,1.57462477684021,6.122679710388184],
[1.4307936429977417,2.9746339321136475,6.997923851013184],[1.5340651273727417,1.57462477684021,6.122679710388184],[1.5340651273727417,2.9746339321136475,6.920897483825684],
[1.5340651273727417,2.9746339321136475,6.920897483825684],[1.5340651273727417,1.57462477684021,6.122679710388184],[1.6444166898727417,1.57462477684021,6.060667991638184],
[1.5340651273727417,2.9746339321136475,6.920897483825684],[1.6444166898727417,1.57462477684021,6.060667991638184],[1.6444166898727417,2.9746339321136475,6.859740257263184],
[1.6444166898727417,2.9746339321136475,6.859740257263184],[1.6444166898727417,1.57462477684021,6.060667991638184],[1.7596510648727417,1.57462477684021,6.015868186950684],
[1.6444166898727417,2.9746339321136475,6.859740257263184],[1.7596510648727417,1.57462477684021,6.015868186950684],[1.7596510648727417,2.9746339321136475,6.815428733825684],
[1.7596510648727417,2.9746339321136475,6.815428733825684],[1.7596510648727417,1.57462477684021,6.015868186950684],[1.8783034086227417,1.57462477684021,5.988646507263184],
[1.7596510648727417,2.9746339321136475,6.815428733825684],[1.8783034086227417,1.57462477684021,5.988646507263184],[1.8783034086227417,2.9746339321136475,6.788573265075684],
[1.8783034086227417,2.9746339321136475,6.788573265075684],[1.8783034086227417,1.57462477684021,5.988646507263184],[1.9989088773727417,1.57462477684021,5.979491233825684],
[1.8783034086227417,2.9746339321136475,6.788573265075684],[1.9989088773727417,1.57462477684021,5.979491233825684],[1.9989088773727417,2.9746339321136475,6.779540061950684],
[1.0279616117477417,1.57462477684021,0.828857421875],[1.0219019651412964,1.351510763168335,1.1707000732421875],[1.0219019651412964,1.5746209621429443,0.7874603271484375],
[1.0279616117477417,1.57462477684021,0.828857421875],[1.0279616117477417,0.77463698387146,2.2065420150756836],[1.0219019651412964,1.351510763168335,1.1707000732421875],
[1.0279616117477417,0.77463698387146,2.2065420150756836],[1.0219019651412964,0.7746407985687256,2.16416072845459],[1.0219019651412964,1.351510763168335,1.1707000732421875],
[1.0279616117477417,0.77463698387146,2.2065420150756836],[1.0279616117477417,1.57462477684021,0.828857421875],[1.0638502836227417,1.57462477684021,0.9730224609375],
[1.0279616117477417,0.77463698387146,2.2065420150756836],[1.0638502836227417,1.57462477684021,0.9730224609375],[1.0638502836227417,0.77463698387146,2.3540029525756836],
[1.0638502836227417,0.77463698387146,2.3540029525756836],[1.0638502836227417,1.57462477684021,0.9730224609375],[1.1134108304977417,1.57462477684021,1.110595703125],
[1.0638502836227417,0.77463698387146,2.3540029525756836],[1.1134108304977417,1.57462477684021,1.110595703125],[1.1134108304977417,0.77463698387146,2.4948720932006836],
[1.1134108304977417,0.77463698387146,2.4948720932006836],[1.1134108304977417,1.57462477684021,1.110595703125],[1.1759108304977417,1.57462477684021,1.23974609375],
[1.1134108304977417,0.77463698387146,2.4948720932006836],[1.1759108304977417,1.57462477684021,1.23974609375],[1.1759108304977417,0.77463698387146,2.6269521713256836],
[1.1759108304977417,0.77463698387146,2.6269521713256836],[1.1759108304977417,1.57462477684021,1.23974609375],[1.2503737211227417,1.57462477684021,1.3585205078125],
[1.1759108304977417,0.77463698387146,2.6269521713256836],[1.2503737211227417,1.57462477684021,1.3585205078125],[1.2503737211227417,0.77463698387146,2.7486562728881836],
[1.2503737211227417,0.77463698387146,2.7486562728881836],[1.2503737211227417,1.57462477684021,1.3585205078125],[1.3358229398727417,1.57462477684021,1.4652099609375],
[1.2503737211227417,0.77463698387146,2.7486562728881836],[1.3358229398727417,1.57462477684021,1.4652099609375],[1.3358229398727417,0.77463698387146,2.8577871322631836],
[1.3358229398727417,0.77463698387146,2.8577871322631836],[1.3358229398727417,1.57462477684021,1.4652099609375],[1.4307936429977417,1.57462477684021,1.5583486557006836],
[1.3358229398727417,0.77463698387146,2.8577871322631836],[1.4307936429977417,1.57462477684021,1.5583486557006836],[1.4307936429977417,0.77463698387146,2.9531240463256836],
[1.4307936429977417,0.77463698387146,2.9531240463256836],[1.4307936429977417,1.57462477684021,1.5583486557006836],[1.5340651273727417,1.57462477684021,1.6363515853881836],
[1.4307936429977417,0.77463698387146,2.9531240463256836],[1.5340651273727417,1.57462477684021,1.6363515853881836],[1.5340651273727417,0.77463698387146,3.0329580307006836],
[1.5340651273727417,0.77463698387146,3.0329580307006836],[1.5340651273727417,1.57462477684021,1.6363515853881836],[1.6444166898727417,1.57462477684021,1.6983633041381836],
[1.5340651273727417,0.77463698387146,3.0329580307006836],[1.6444166898727417,1.57462477684021,1.6983633041381836],[1.6444166898727417,0.77463698387146,3.0964345932006836],
[1.6444166898727417,0.77463698387146,3.0964345932006836],[1.6444166898727417,1.57462477684021,1.6983633041381836],[1.7596510648727417,1.57462477684021,1.7431631088256836],
[1.6444166898727417,0.77463698387146,3.0964345932006836],[1.7596510648727417,1.57462477684021,1.7431631088256836],[1.7596510648727417,0.77463698387146,3.1423330307006836],
[1.7596510648727417,0.77463698387146,3.1423330307006836],[1.7596510648727417,1.57462477684021,1.7431631088256836],[1.8783034086227417,1.57462477684021,1.7703847885131836],
[1.7596510648727417,0.77463698387146,3.1423330307006836],[1.8783034086227417,1.57462477684021,1.7703847885131836],[1.8783034086227417,0.77463698387146,3.1701650619506836],
[1.8783034086227417,0.77463698387146,3.1701650619506836],[1.8783034086227417,1.57462477684021,1.7703847885131836],[1.9989088773727417,1.57462477684021,1.7795400619506836],
[1.8783034086227417,0.77463698387146,3.1701650619506836],[1.9989088773727417,1.57462477684021,1.7795400619506836],[1.9989088773727417,0.77463698387146,3.1795644760131836],
[1.0279616117477417,6.574624538421631,2.2065420150756836],[1.0219019651412964,6.351510524749756,1.7809209823608398],[1.0219019651412964,6.574620723724365,2.16416072845459],
[1.0279616117477417,6.574624538421631,2.2065420150756836],[1.0279616117477417,5.774636745452881,0.828857421875],[1.0219019651412964,6.351510524749756,1.7809209823608398],
[1.0279616117477417,5.774636745452881,0.828857421875],[1.0219019651412964,5.7746405601501465,0.7874603271484375],[1.0219019651412964,6.351510524749756,1.7809209823608398],
[1.0279616117477417,5.774636745452881,0.828857421875],[1.0279616117477417,6.574624538421631,2.2065420150756836],[1.0638502836227417,6.574624538421631,2.3540029525756836],
[1.0279616117477417,5.774636745452881,0.828857421875],[1.0638502836227417,6.574624538421631,2.3540029525756836],[1.0638502836227417,5.774636745452881,0.9730224609375],
[1.0638502836227417,5.774636745452881,0.9730224609375],[1.0638502836227417,6.574624538421631,2.3540029525756836],[1.1134108304977417,6.574624538421631,2.4948720932006836],
[1.0638502836227417,5.774636745452881,0.9730224609375],[1.1134108304977417,6.574624538421631,2.4948720932006836],[1.1134108304977417,5.774636745452881,1.110595703125],
[1.1134108304977417,5.774636745452881,1.110595703125],[1.1134108304977417,6.574624538421631,2.4948720932006836],[1.1759108304977417,6.574624538421631,2.6269521713256836],
[1.1134108304977417,5.774636745452881,1.110595703125],[1.1759108304977417,6.574624538421631,2.6269521713256836],[1.1759108304977417,5.774636745452881,1.23974609375],
[1.1759108304977417,5.774636745452881,1.23974609375],[1.1759108304977417,6.574624538421631,2.6269521713256836],[1.2503737211227417,6.574624538421631,2.7486562728881836],
[1.1759108304977417,5.774636745452881,1.23974609375],[1.2503737211227417,6.574624538421631,2.7486562728881836],[1.2503737211227417,5.774636745452881,1.3585205078125],
[1.2503737211227417,5.774636745452881,1.3585205078125],[1.2503737211227417,6.574624538421631,2.7486562728881836],[1.3358229398727417,6.574624538421631,2.8577871322631836],
[1.2503737211227417,5.774636745452881,1.3585205078125],[1.3358229398727417,6.574624538421631,2.8577871322631836],[1.3358229398727417,5.774636745452881,1.4652099609375],
[1.3358229398727417,5.774636745452881,1.4652099609375],[1.3358229398727417,6.574624538421631,2.8577871322631836],[1.4307936429977417,6.574624538421631,2.9531240463256836],
[1.3358229398727417,5.774636745452881,1.4652099609375],[1.4307936429977417,6.574624538421631,2.9531240463256836],[1.4307936429977417,5.774636745452881,1.5583486557006836],
[1.4307936429977417,5.774636745452881,1.5583486557006836],[1.4307936429977417,6.574624538421631,2.9531240463256836],[1.5340651273727417,6.574624538421631,3.0329580307006836],
[1.4307936429977417,5.774636745452881,1.5583486557006836],[1.5340651273727417,6.574624538421631,3.0329580307006836],[1.5340651273727417,5.774636745452881,1.6363515853881836],
[1.5340651273727417,5.774636745452881,1.6363515853881836],[1.5340651273727417,6.574624538421631,3.0329580307006836],[1.6444166898727417,6.574624538421631,3.0964345932006836],
[1.5340651273727417,5.774636745452881,1.6363515853881836],[1.6444166898727417,6.574624538421631,3.0964345932006836],[1.6444166898727417,5.774636745452881,1.6983633041381836],
[1.6444166898727417,5.774636745452881,1.6983633041381836],[1.6444166898727417,6.574624538421631,3.0964345932006836],[1.7596510648727417,6.574624538421631,3.1423330307006836],
[1.6444166898727417,5.774636745452881,1.6983633041381836],[1.7596510648727417,6.574624538421631,3.1423330307006836],[1.7596510648727417,5.774636745452881,1.7431631088256836],
[1.7596510648727417,5.774636745452881,1.7431631088256836],[1.7596510648727417,6.574624538421631,3.1423330307006836],[1.8783034086227417,6.574624538421631,3.1701650619506836],
[1.7596510648727417,5.774636745452881,1.7431631088256836],[1.8783034086227417,6.574624538421631,3.1701650619506836],[1.8783034086227417,5.774636745452881,1.7703847885131836],
[1.8783034086227417,5.774636745452881,1.7703847885131836],[1.8783034086227417,6.574624538421631,3.1701650619506836],[1.9989088773727417,6.574624538421631,3.1795644760131836],
[1.8783034086227417,5.774636745452881,1.7703847885131836],[1.9989088773727417,6.574624538421631,3.1795644760131836],[1.9989088773727417,5.774636745452881,1.7795400619506836],
[1.0279616117477417,0.77463698387146,5.552489280700684],[1.0219019651412964,0.997750997543335,5.978110313415527],[1.0219019651412964,0.7746407985687256,5.594870567321777],
[1.0279616117477417,0.77463698387146,5.552489280700684],[1.0279616117477417,1.57462477684021,6.930174827575684],[1.0219019651412964,0.997750997543335,5.978110313415527],
[1.0279616117477417,1.57462477684021,6.930174827575684],[1.0219019651412964,1.5746209621429443,6.97157096862793],[1.0219019651412964,0.997750997543335,5.978110313415527],
[1.0279616117477417,1.57462477684021,6.930174827575684],[1.0279616117477417,0.77463698387146,5.552489280700684],[1.0638502836227417,0.77463698387146,5.405028343200684],
[1.0279616117477417,1.57462477684021,6.930174827575684],[1.0638502836227417,0.77463698387146,5.405028343200684],[1.0638502836227417,1.57462477684021,6.786009788513184],
[1.0638502836227417,1.57462477684021,6.786009788513184],[1.0638502836227417,0.77463698387146,5.405028343200684],[1.1134108304977417,0.77463698387146,5.264159202575684],
[1.0638502836227417,1.57462477684021,6.786009788513184],[1.1134108304977417,0.77463698387146,5.264159202575684],[1.1134108304977417,1.57462477684021,6.648436546325684],
[1.1134108304977417,1.57462477684021,6.648436546325684],[1.1134108304977417,0.77463698387146,5.264159202575684],[1.1759108304977417,0.77463698387146,5.132079124450684],
[1.1134108304977417,1.57462477684021,6.648436546325684],[1.1759108304977417,0.77463698387146,5.132079124450684],[1.1759108304977417,1.57462477684021,6.519286155700684],
[1.1759108304977417,1.57462477684021,6.519286155700684],[1.1759108304977417,0.77463698387146,5.132079124450684],[1.2503737211227417,0.77463698387146,5.010375022888184],
[1.1759108304977417,1.57462477684021,6.519286155700684],[1.2503737211227417,0.77463698387146,5.010375022888184],[1.2503737211227417,1.57462477684021,6.400511741638184],
[1.2503737211227417,1.57462477684021,6.400511741638184],[1.2503737211227417,0.77463698387146,5.010375022888184],[1.3358229398727417,0.77463698387146,4.901244163513184],
[1.2503737211227417,1.57462477684021,6.400511741638184],[1.3358229398727417,0.77463698387146,4.901244163513184],[1.3358229398727417,1.57462477684021,6.293822288513184],
[1.3358229398727417,1.57462477684021,6.293822288513184],[1.3358229398727417,0.77463698387146,4.901244163513184],[1.4307936429977417,0.77463698387146,4.805907249450684],
[1.3358229398727417,1.57462477684021,6.293822288513184],[1.4307936429977417,0.77463698387146,4.805907249450684],[1.4307936429977417,1.57462477684021,6.200682640075684],
[1.4307936429977417,1.57462477684021,6.200682640075684],[1.4307936429977417,0.77463698387146,4.805907249450684],[1.5340651273727417,0.77463698387146,4.726073265075684],
[1.4307936429977417,1.57462477684021,6.200682640075684],[1.5340651273727417,0.77463698387146,4.726073265075684],[1.5340651273727417,1.57462477684021,6.122679710388184],
[1.5340651273727417,1.57462477684021,6.122679710388184],[1.5340651273727417,0.77463698387146,4.726073265075684],[1.6444166898727417,0.77463698387146,4.662596702575684],
[1.5340651273727417,1.57462477684021,6.122679710388184],[1.6444166898727417,0.77463698387146,4.662596702575684],[1.6444166898727417,1.57462477684021,6.060667991638184],
[1.6444166898727417,1.57462477684021,6.060667991638184],[1.6444166898727417,0.77463698387146,4.662596702575684],[1.7596510648727417,0.77463698387146,4.616698265075684],
[1.6444166898727417,1.57462477684021,6.060667991638184],[1.7596510648727417,0.77463698387146,4.616698265075684],[1.7596510648727417,1.57462477684021,6.015868186950684],
[1.7596510648727417,1.57462477684021,6.015868186950684],[1.7596510648727417,0.77463698387146,4.616698265075684],[1.8783034086227417,0.77463698387146,4.588866233825684],
[1.7596510648727417,1.57462477684021,6.015868186950684],[1.8783034086227417,0.77463698387146,4.588866233825684],[1.8783034086227417,1.57462477684021,5.988646507263184],
[1.8783034086227417,1.57462477684021,5.988646507263184],[1.8783034086227417,0.77463698387146,4.588866233825684],[1.9989088773727417,0.77463698387146,4.579466819763184],
[1.8783034086227417,1.57462477684021,5.988646507263184],[1.9989088773727417,0.77463698387146,4.579466819763184],[1.9989088773727417,1.57462477684021,5.979491233825684],
[1.0279616117477417,2.9746339321136475,0.040892601013183594],[1.0219019651412964,2.5841808319091797,0.21924877166748047],[1.0219019651412964,2.974630832672119,-9.5367431640625e-7],
[1.0279616117477417,2.9746339321136475,0.040892601013183594],[1.0279616117477417,1.57462477684021,0.828857421875],[1.0219019651412964,2.5841808319091797,0.21924877166748047],
[1.0279616117477417,1.57462477684021,0.828857421875],[1.0219019651412964,1.5746209621429443,0.7874603271484375],[1.0219019651412964,2.5841808319091797,0.21924877166748047],
[1.0279616117477417,1.57462477684021,0.828857421875],[1.0279616117477417,2.9746339321136475,0.040892601013183594],[1.0638502836227417,2.9746339321136475,0.1831045150756836],
[1.0279616117477417,1.57462477684021,0.828857421875],[1.0638502836227417,2.9746339321136475,0.1831045150756836],[1.0638502836227417,1.57462477684021,0.9730224609375],
[1.0638502836227417,1.57462477684021,0.9730224609375],[1.0638502836227417,2.9746339321136475,0.1831045150756836],[1.1134108304977417,2.9746339321136475,0.3189687728881836],
[1.0638502836227417,1.57462477684021,0.9730224609375],[1.1134108304977417,2.9746339321136475,0.3189687728881836],[1.1134108304977417,1.57462477684021,1.110595703125],
[1.1134108304977417,1.57462477684021,1.110595703125],[1.1134108304977417,2.9746339321136475,0.3189687728881836],[1.1759108304977417,2.9746339321136475,0.4465322494506836],
[1.1134108304977417,1.57462477684021,1.110595703125],[1.1759108304977417,2.9746339321136475,0.4465322494506836],[1.1759108304977417,1.57462477684021,1.23974609375],
[1.1759108304977417,1.57462477684021,1.23974609375],[1.1759108304977417,2.9746339321136475,0.4465322494506836],[1.2503737211227417,2.9746339321136475,0.5638427734375],
[1.1759108304977417,1.57462477684021,1.23974609375],[1.2503737211227417,2.9746339321136475,0.5638427734375],[1.2503737211227417,1.57462477684021,1.3585205078125],
[1.2503737211227417,1.57462477684021,1.3585205078125],[1.2503737211227417,2.9746339321136475,0.5638427734375],[1.3358229398727417,2.9746339321136475,0.669189453125],
[1.2503737211227417,1.57462477684021,1.3585205078125],[1.3358229398727417,2.9746339321136475,0.669189453125],[1.3358229398727417,1.57462477684021,1.4652099609375],
[1.3358229398727417,1.57462477684021,1.4652099609375],[1.3358229398727417,2.9746339321136475,0.669189453125],[1.4307936429977417,2.9746339321136475,0.7611083984375],
[1.3358229398727417,1.57462477684021,1.4652099609375],[1.4307936429977417,2.9746339321136475,0.7611083984375],[1.4307936429977417,1.57462477684021,1.5583486557006836],
[1.4307936429977417,1.57462477684021,1.5583486557006836],[1.4307936429977417,2.9746339321136475,0.7611083984375],[1.5340651273727417,2.9746339321136475,0.838134765625],
[1.4307936429977417,1.57462477684021,1.5583486557006836],[1.5340651273727417,2.9746339321136475,0.838134765625],[1.5340651273727417,1.57462477684021,1.6363515853881836],
[1.5340651273727417,1.57462477684021,1.6363515853881836],[1.5340651273727417,2.9746339321136475,0.838134765625],[1.6444166898727417,2.9746339321136475,0.8992919921875],
[1.5340651273727417,1.57462477684021,1.6363515853881836],[1.6444166898727417,2.9746339321136475,0.8992919921875],[1.6444166898727417,1.57462477684021,1.6983633041381836],
[1.6444166898727417,1.57462477684021,1.6983633041381836],[1.6444166898727417,2.9746339321136475,0.8992919921875],[1.7596510648727417,2.9746339321136475,0.943603515625],
[1.6444166898727417,1.57462477684021,1.6983633041381836],[1.7596510648727417,2.9746339321136475,0.943603515625],[1.7596510648727417,1.57462477684021,1.7431631088256836],
[1.7596510648727417,1.57462477684021,1.7431631088256836],[1.7596510648727417,2.9746339321136475,0.943603515625],[1.8783034086227417,2.9746339321136475,0.970458984375],
[1.7596510648727417,1.57462477684021,1.7431631088256836],[1.8783034086227417,2.9746339321136475,0.970458984375],[1.8783034086227417,1.57462477684021,1.7703847885131836],
[1.8783034086227417,1.57462477684021,1.7703847885131836],[1.8783034086227417,2.9746339321136475,0.970458984375],[1.9989088773727417,2.9746339321136475,0.9794921875],
[1.8783034086227417,1.57462477684021,1.7703847885131836],[1.9989088773727417,2.9746339321136475,0.9794921875],[1.9989088773727417,1.57462477684021,1.7795400619506836],
[1.0279616117477417,4.374627590179443,0.040892601013183594],[1.0219019651412964,3.9841809272766113,-9.5367431640625e-7],[1.0219019651412964,4.374630928039551,-9.5367431640625e-7],
[1.0279616117477417,4.374627590179443,0.040892601013183594],[1.0279616117477417,2.9746339321136475,0.040892601013183594],[1.0219019651412964,3.9841809272766113,-9.5367431640625e-7],
[1.0279616117477417,2.9746339321136475,0.040892601013183594],[1.0219019651412964,2.974630832672119,-9.5367431640625e-7],[1.0219019651412964,3.9841809272766113,-9.5367431640625e-7],
[1.0279616117477417,2.9746339321136475,0.040892601013183594],[1.0279616117477417,4.374627590179443,0.040892601013183594],[1.0638502836227417,4.374627590179443,0.1831045150756836],
[1.0279616117477417,2.9746339321136475,0.040892601013183594],[1.0638502836227417,4.374627590179443,0.1831045150756836],[1.0638502836227417,2.9746339321136475,0.1831045150756836],
[1.0638502836227417,2.9746339321136475,0.1831045150756836],[1.0638502836227417,4.374627590179443,0.1831045150756836],[1.1134108304977417,4.374627590179443,0.3189687728881836],
[1.0638502836227417,2.9746339321136475,0.1831045150756836],[1.1134108304977417,4.374627590179443,0.3189687728881836],[1.1134108304977417,2.9746339321136475,0.3189687728881836],
[1.1134108304977417,2.9746339321136475,0.3189687728881836],[1.1134108304977417,4.374627590179443,0.3189687728881836],[1.1759108304977417,4.374627590179443,0.4465322494506836],
[1.1134108304977417,2.9746339321136475,0.3189687728881836],[1.1759108304977417,4.374627590179443,0.4465322494506836],[1.1759108304977417,2.9746339321136475,0.4465322494506836],
[1.1759108304977417,2.9746339321136475,0.4465322494506836],[1.1759108304977417,4.374627590179443,0.4465322494506836],[1.2503737211227417,4.374627590179443,0.5638427734375],
[1.1759108304977417,2.9746339321136475,0.4465322494506836],[1.2503737211227417,4.374627590179443,0.5638427734375],[1.2503737211227417,2.9746339321136475,0.5638427734375],
[1.2503737211227417,2.9746339321136475,0.5638427734375],[1.2503737211227417,4.374627590179443,0.5638427734375],[1.3358229398727417,4.374627590179443,0.669189453125],
[1.2503737211227417,2.9746339321136475,0.5638427734375],[1.3358229398727417,4.374627590179443,0.669189453125],[1.3358229398727417,2.9746339321136475,0.669189453125],
[1.3358229398727417,2.9746339321136475,0.669189453125],[1.3358229398727417,4.374627590179443,0.669189453125],[1.4307936429977417,4.374627590179443,0.7611083984375],
[1.3358229398727417,2.9746339321136475,0.669189453125],[1.4307936429977417,4.374627590179443,0.7611083984375],[1.4307936429977417,2.9746339321136475,0.7611083984375],
[1.4307936429977417,2.9746339321136475,0.7611083984375],[1.4307936429977417,4.374627590179443,0.7611083984375],[1.5340651273727417,4.374627590179443,0.838134765625],
[1.4307936429977417,2.9746339321136475,0.7611083984375],[1.5340651273727417,4.374627590179443,0.838134765625],[1.5340651273727417,2.9746339321136475,0.838134765625],
[1.5340651273727417,2.9746339321136475,0.838134765625],[1.5340651273727417,4.374627590179443,0.838134765625],[1.6444166898727417,4.374627590179443,0.8992919921875],
[1.5340651273727417,2.9746339321136475,0.838134765625],[1.6444166898727417,4.374627590179443,0.8992919921875],[1.6444166898727417,2.9746339321136475,0.8992919921875],
[1.6444166898727417,2.9746339321136475,0.8992919921875],[1.6444166898727417,4.374627590179443,0.8992919921875],[1.7596510648727417,4.374627590179443,0.943603515625],
[1.6444166898727417,2.9746339321136475,0.8992919921875],[1.7596510648727417,4.374627590179443,0.943603515625],[1.7596510648727417,2.9746339321136475,0.943603515625],
[1.7596510648727417,2.9746339321136475,0.943603515625],[1.7596510648727417,4.374627590179443,0.943603515625],[1.8783034086227417,4.374627590179443,0.970458984375],
[1.7596510648727417,2.9746339321136475,0.943603515625],[1.8783034086227417,4.374627590179443,0.970458984375],[1.8783034086227417,2.9746339321136475,0.970458984375],
[1.8783034086227417,2.9746339321136475,0.970458984375],[1.8783034086227417,4.374627590179443,0.970458984375],[1.9989088773727417,4.374627590179443,0.9794921875],
[1.8783034086227417,2.9746339321136475,0.970458984375],[1.9989088773727417,4.374627590179443,0.9794921875],[1.9989088773727417,2.9746339321136475,0.9794921875],
[1.0279616117477417,4.374627590179443,7.718138694763184],[1.0219019651412964,4.76508092880249,7.539780616760254],[1.0219019651412964,4.374630928039551,7.759030342102051],
[1.0279616117477417,4.374627590179443,7.718138694763184],[1.0279616117477417,5.774636745452881,6.930174827575684],[1.0219019651412964,4.76508092880249,7.539780616760254],
[1.0279616117477417,5.774636745452881,6.930174827575684],[1.0219019651412964,5.7746405601501465,6.97157096862793],[1.0219019651412964,4.76508092880249,7.539780616760254],
[1.0279616117477417,5.774636745452881,6.930174827575684],[1.0279616117477417,4.374627590179443,7.718138694763184],[1.0638502836227417,4.374627590179443,7.575926780700684],
[1.0279616117477417,5.774636745452881,6.930174827575684],[1.0638502836227417,4.374627590179443,7.575926780700684],[1.0638502836227417,5.774636745452881,6.786009788513184],
[1.0638502836227417,5.774636745452881,6.786009788513184],[1.0638502836227417,4.374627590179443,7.575926780700684],[1.1134108304977417,4.374627590179443,7.440062522888184],
[1.0638502836227417,5.774636745452881,6.786009788513184],[1.1134108304977417,4.374627590179443,7.440062522888184],[1.1134108304977417,5.774636745452881,6.648436546325684],
[1.1134108304977417,5.774636745452881,6.648436546325684],[1.1134108304977417,4.374627590179443,7.440062522888184],[1.1759108304977417,4.374627590179443,7.312499046325684],
[1.1134108304977417,5.774636745452881,6.648436546325684],[1.1759108304977417,4.374627590179443,7.312499046325684],[1.1759108304977417,5.774636745452881,6.519286155700684],
[1.1759108304977417,5.774636745452881,6.519286155700684],[1.1759108304977417,4.374627590179443,7.312499046325684],[1.2503737211227417,4.374627590179443,7.195189476013184],
[1.1759108304977417,5.774636745452881,6.519286155700684],[1.2503737211227417,4.374627590179443,7.195189476013184],[1.2503737211227417,5.774636745452881,6.400511741638184],
[1.2503737211227417,5.774636745452881,6.400511741638184],[1.2503737211227417,4.374627590179443,7.195189476013184],[1.3358229398727417,4.374627590179443,7.089842796325684],
[1.2503737211227417,5.774636745452881,6.400511741638184],[1.3358229398727417,4.374627590179443,7.089842796325684],[1.3358229398727417,5.774636745452881,6.293822288513184],
[1.3358229398727417,5.774636745452881,6.293822288513184],[1.3358229398727417,4.374627590179443,7.089842796325684],[1.4307936429977417,4.374627590179443,6.997923851013184],
[1.3358229398727417,5.774636745452881,6.293822288513184],[1.4307936429977417,4.374627590179443,6.997923851013184],[1.4307936429977417,5.774636745452881,6.200682640075684],
[1.4307936429977417,5.774636745452881,6.200682640075684],[1.4307936429977417,4.374627590179443,6.997923851013184],[1.5340651273727417,4.374627590179443,6.920897483825684],
[1.4307936429977417,5.774636745452881,6.200682640075684],[1.5340651273727417,4.374627590179443,6.920897483825684],[1.5340651273727417,5.774636745452881,6.122679710388184],
[1.5340651273727417,5.774636745452881,6.122679710388184],[1.5340651273727417,4.374627590179443,6.920897483825684],[1.6444166898727417,4.374627590179443,6.859740257263184],
[1.5340651273727417,5.774636745452881,6.122679710388184],[1.6444166898727417,4.374627590179443,6.859740257263184],[1.6444166898727417,5.774636745452881,6.060667991638184],
[1.6444166898727417,5.774636745452881,6.060667991638184],[1.6444166898727417,4.374627590179443,6.859740257263184],[1.7596510648727417,4.374627590179443,6.815428733825684],
[1.6444166898727417,5.774636745452881,6.060667991638184],[1.7596510648727417,4.374627590179443,6.815428733825684],[1.7596510648727417,5.774636745452881,6.015868186950684],
[1.7596510648727417,5.774636745452881,6.015868186950684],[1.7596510648727417,4.374627590179443,6.815428733825684],[1.8783034086227417,4.374627590179443,6.788573265075684],
[1.7596510648727417,5.774636745452881,6.015868186950684],[1.8783034086227417,4.374627590179443,6.788573265075684],[1.8783034086227417,5.774636745452881,5.988646507263184],
[1.8783034086227417,5.774636745452881,5.988646507263184],[1.8783034086227417,4.374627590179443,6.788573265075684],[1.9989088773727417,4.374627590179443,6.779540061950684],
[1.8783034086227417,5.774636745452881,5.988646507263184],[1.9989088773727417,4.374627590179443,6.779540061950684],[1.9989088773727417,5.774636745452881,5.979491233825684],
[1.0279616117477417,2.9746339321136475,7.718138694763184],[1.0219019651412964,3.3650808334350586,7.759030342102051],[1.0219019651412964,2.974630832672119,7.759030342102051],
[1.0279616117477417,2.9746339321136475,7.718138694763184],[1.0279616117477417,4.374627590179443,7.718138694763184],[1.0219019651412964,3.3650808334350586,7.759030342102051],
[1.0279616117477417,4.374627590179443,7.718138694763184],[1.0219019651412964,4.374630928039551,7.759030342102051],[1.0219019651412964,3.3650808334350586,7.759030342102051],
[1.0279616117477417,4.374627590179443,7.718138694763184],[1.0279616117477417,2.9746339321136475,7.718138694763184],[1.0638502836227417,2.9746339321136475,7.575926780700684],
[1.0279616117477417,4.374627590179443,7.718138694763184],[1.0638502836227417,2.9746339321136475,7.575926780700684],[1.0638502836227417,4.374627590179443,7.575926780700684],
[1.0638502836227417,4.374627590179443,7.575926780700684],[1.0638502836227417,2.9746339321136475,7.575926780700684],[1.1134108304977417,2.9746339321136475,7.440062522888184],
[1.0638502836227417,4.374627590179443,7.575926780700684],[1.1134108304977417,2.9746339321136475,7.440062522888184],[1.1134108304977417,4.374627590179443,7.440062522888184],
[1.1134108304977417,4.374627590179443,7.440062522888184],[1.1134108304977417,2.9746339321136475,7.440062522888184],[1.1759108304977417,2.9746339321136475,7.312499046325684],
[1.1134108304977417,4.374627590179443,7.440062522888184],[1.1759108304977417,2.9746339321136475,7.312499046325684],[1.1759108304977417,4.374627590179443,7.312499046325684],
[1.1759108304977417,4.374627590179443,7.312499046325684],[1.1759108304977417,2.9746339321136475,7.312499046325684],[1.2503737211227417,2.9746339321136475,7.195189476013184],
[1.1759108304977417,4.374627590179443,7.312499046325684],[1.2503737211227417,2.9746339321136475,7.195189476013184],[1.2503737211227417,4.374627590179443,7.195189476013184],
[1.2503737211227417,4.374627590179443,7.195189476013184],[1.2503737211227417,2.9746339321136475,7.195189476013184],[1.3358229398727417,2.9746339321136475,7.089842796325684],
[1.2503737211227417,4.374627590179443,7.195189476013184],[1.3358229398727417,2.9746339321136475,7.089842796325684],[1.3358229398727417,4.374627590179443,7.089842796325684],
[1.3358229398727417,4.374627590179443,7.089842796325684],[1.3358229398727417,2.9746339321136475,7.089842796325684],[1.4307936429977417,2.9746339321136475,6.997923851013184],
[1.3358229398727417,4.374627590179443,7.089842796325684],[1.4307936429977417,2.9746339321136475,6.997923851013184],[1.4307936429977417,4.374627590179443,6.997923851013184],
[1.4307936429977417,4.374627590179443,6.997923851013184],[1.4307936429977417,2.9746339321136475,6.997923851013184],[1.5340651273727417,2.9746339321136475,6.920897483825684],
[1.4307936429977417,4.374627590179443,6.997923851013184],[1.5340651273727417,2.9746339321136475,6.920897483825684],[1.5340651273727417,4.374627590179443,6.920897483825684],
[1.5340651273727417,4.374627590179443,6.920897483825684],[1.5340651273727417,2.9746339321136475,6.920897483825684],[1.6444166898727417,2.9746339321136475,6.859740257263184],
[1.5340651273727417,4.374627590179443,6.920897483825684],[1.6444166898727417,2.9746339321136475,6.859740257263184],[1.6444166898727417,4.374627590179443,6.859740257263184],
[1.6444166898727417,4.374627590179443,6.859740257263184],[1.6444166898727417,2.9746339321136475,6.859740257263184],[1.7596510648727417,2.9746339321136475,6.815428733825684],
[1.6444166898727417,4.374627590179443,6.859740257263184],[1.7596510648727417,2.9746339321136475,6.815428733825684],[1.7596510648727417,4.374627590179443,6.815428733825684],
[1.7596510648727417,4.374627590179443,6.815428733825684],[1.7596510648727417,2.9746339321136475,6.815428733825684],[1.8783034086227417,2.9746339321136475,6.788573265075684],
[1.7596510648727417,4.374627590179443,6.815428733825684],[1.8783034086227417,2.9746339321136475,6.788573265075684],[1.8783034086227417,4.374627590179443,6.788573265075684],
[1.8783034086227417,4.374627590179443,6.788573265075684],[1.8783034086227417,2.9746339321136475,6.788573265075684],[1.9989088773727417,2.9746339321136475,6.779540061950684],
[1.8783034086227417,4.374627590179443,6.788573265075684],[1.9989088773727417,2.9746339321136475,6.779540061950684],[1.9989088773727417,4.374627590179443,6.779540061950684],
[10.299447059631348,1.57462477684021,33.8375244140625],[6.781380653381348,1.57462477684021,30.9794921875],[6.781380653381348,0.77463698387146,29.5794677734375],
[6.781380653381348,0.77463698387146,29.5794677734375],[11.705208778381348,0.77463698387146,33.5794677734375],[11.694954872131348,0.8710572719573975,33.739990234375],
[11.694954872131348,0.8710572719573975,33.739990234375],[11.664193153381348,0.9660890102386475,33.88134765625],[11.613656044006348,1.0583131313323975,34.001708984375],
[11.613656044006348,1.0583131313323975,34.001708984375],[11.544075965881348,1.14640212059021,34.099365234375],[11.456185340881348,1.2290894985198975,34.172607421875],
[11.456185340881348,1.2290894985198975,34.172607421875],[11.351693153381348,1.305124044418335,34.220703125],[11.231575965881348,1.3734376430511475,34.24267578125],
[11.231575965881348,1.3734376430511475,34.24267578125],[11.098031044006348,1.43302321434021,34.2384033203125],[10.952767372131348,1.4829957485198975,34.2078857421875],
[10.952767372131348,1.4829957485198975,34.2078857421875],[10.797982215881348,1.5226380825042725,34.1514892578125],[10.635872840881348,1.5513856410980225,34.0701904296875],
[10.635872840881348,1.5513856410980225,34.0701904296875],[10.468880653381348,1.568795919418335,33.9649658203125],[10.299447059631348,1.57462477684021,33.8375244140625],
[10.299447059631348,1.57462477684021,33.8375244140625],[6.781380653381348,0.77463698387146,29.5794677734375],[11.694954872131348,0.8710572719573975,33.739990234375],
[11.694954872131348,0.8710572719573975,33.739990234375],[11.613656044006348,1.0583131313323975,34.001708984375],[11.456185340881348,1.2290894985198975,34.172607421875],
[11.456185340881348,1.2290894985198975,34.172607421875],[11.231575965881348,1.3734376430511475,34.24267578125],[10.952767372131348,1.4829957485198975,34.2078857421875],
[10.952767372131348,1.4829957485198975,34.2078857421875],[10.635872840881348,1.5513856410980225,34.0701904296875],[10.299447059631348,1.57462477684021,33.8375244140625],
[10.299447059631348,1.57462477684021,33.8375244140625],[11.694954872131348,0.8710572719573975,33.739990234375],[11.456185340881348,1.2290894985198975,34.172607421875],
[11.456185340881348,1.2290894985198975,34.172607421875],[10.952767372131348,1.4829957485198975,34.2078857421875],[10.299447059631348,1.57462477684021,33.8375244140625],
[6.781380653381348,0.77463698387146,29.5794677734375],[6.781380653381348,0.7746522426605225,28.179443359375],[11.705208778381348,0.77463698387146,32.1795654296875],
[6.781380653381348,0.77463698387146,29.5794677734375],[11.705208778381348,0.77463698387146,32.1795654296875],[11.705208778381348,0.77463698387146,33.5794677734375],
[1.9989088773727417,4.374627590179443,31.779541015625],[1.9989088773727417,2.9746339321136475,31.779541015625],[5.325081825256348,2.9746339321136475,31.779541015625],
[1.9989088773727417,4.374627590179443,31.779541015625],[5.325081825256348,2.9746339321136475,31.779541015625],[5.325081825256348,4.374627590179443,31.779541015625],
[10.153695106506348,1.57462477684021,29.5191650390625],[10.151253700256348,2.9746339321136475,28.7171630859375],[10.300423622131348,2.9746339321136475,28.83837890625],
[10.153695106506348,1.57462477684021,29.5191650390625],[10.300423622131348,2.9746339321136475,28.83837890625],[10.299447059631348,1.57462477684021,29.6375732421875],
[5.325081825256348,2.9746339321136475,31.779541015625],[1.9989088773727417,2.9746339321136475,31.779541015625],[1.9989088773727417,1.57462477684021,30.9794921875],
[1.9989088773727417,1.57462477684021,30.9794921875],[6.781380653381348,1.57462477684021,30.9794921875],[6.781380653381348,1.7102296352386475,31.0570068359375],
[1.9989088773727417,1.57462477684021,30.9794921875],[6.781380653381348,1.7102296352386475,31.0570068359375],[5.325081825256348,2.9746339321136475,31.779541015625],
[11.705208778381348,6.574624538421631,33.5794677734375],[6.781380653381348,6.574624538421631,29.5794677734375],[6.781380653381348,5.774636745452881,30.9794921875],
[6.781380653381348,5.774636745452881,30.9794921875],[10.299447059631348,5.774636745452881,33.8375244140625],[10.468880653381348,5.780465602874756,33.9649658203125],
[10.468880653381348,5.780465602874756,33.9649658203125],[10.635872840881348,5.797875881195068,34.0701904296875],[10.797982215881348,5.826623439788818,34.1514892578125],
[10.797982215881348,5.826623439788818,34.1514892578125],[10.952767372131348,5.866265773773193,34.2078857421875],[11.098031044006348,5.916238307952881,34.2384033203125],
[11.098031044006348,5.916238307952881,34.2384033203125],[11.231575965881348,5.975823879241943,34.24267578125],[11.351693153381348,6.044137477874756,34.220703125],
[11.351693153381348,6.044137477874756,34.220703125],[11.456185340881348,6.120187282562256,34.172607421875],[11.544075965881348,6.202859401702881,34.099365234375],
[11.544075965881348,6.202859401702881,34.099365234375],[11.613656044006348,6.290948390960693,34.001708984375],[11.664193153381348,6.383172512054443,33.88134765625],
[11.664193153381348,6.383172512054443,33.88134765625],[11.694954872131348,6.478204250335693,33.739990234375],[11.705208778381348,6.574624538421631,33.5794677734375],
[11.705208778381348,6.574624538421631,33.5794677734375],[6.781380653381348,5.774636745452881,30.9794921875],[10.468880653381348,5.780465602874756,33.9649658203125],
[10.468880653381348,5.780465602874756,33.9649658203125],[10.797982215881348,5.826623439788818,34.1514892578125],[11.098031044006348,5.916238307952881,34.2384033203125],
[11.098031044006348,5.916238307952881,34.2384033203125],[11.351693153381348,6.044137477874756,34.220703125],[11.544075965881348,6.202859401702881,34.099365234375],
[11.544075965881348,6.202859401702881,34.099365234375],[11.664193153381348,6.383172512054443,33.88134765625],[11.705208778381348,6.574624538421631,33.5794677734375],
[11.705208778381348,6.574624538421631,33.5794677734375],[10.468880653381348,5.780465602874756,33.9649658203125],[11.098031044006348,5.916238307952881,34.2384033203125],
[11.098031044006348,5.916238307952881,34.2384033203125],[11.544075965881348,6.202859401702881,34.099365234375],[11.705208778381348,6.574624538421631,33.5794677734375],
[11.705208778381348,2.9746339321136475,31.8887939453125],[11.705208778381348,2.9746339321136475,32.1795654296875],[11.705208778381348,0.77463698387146,32.1795654296875],
[7.911507606506348,2.9746339321136475,32.69775390625],[7.764779090881348,2.9746339321136475,32.5870361328125],[6.781380653381348,1.7102296352386475,31.0570068359375],
[7.764779090881348,2.9746339321136475,32.5870361328125],[7.598763465881348,2.9746339321136475,32.47802734375],[6.781380653381348,1.7102296352386475,31.0570068359375],
[7.598763465881348,2.9746339321136475,32.47802734375],[7.416146278381348,2.9746339321136475,32.3721923828125],[6.781380653381348,1.7102296352386475,31.0570068359375],
[7.416146278381348,2.9746339321136475,32.3721923828125],[7.219613075256348,2.9746339321136475,32.27099609375],[6.781380653381348,1.7102296352386475,31.0570068359375],
[7.219613075256348,2.9746339321136475,32.27099609375],[7.011849403381348,2.9746339321136475,32.1761474609375],[6.781380653381348,1.7102296352386475,31.0570068359375],
[7.011849403381348,2.9746339321136475,32.1761474609375],[6.795784950256348,2.9746339321136475,32.0888671875],[6.781380653381348,1.7102296352386475,31.0570068359375],
[6.795784950256348,2.9746339321136475,32.0888671875],[6.575081825256348,2.9746339321136475,32.010498046875],[6.781380653381348,1.7102296352386475,31.0570068359375],
[6.575081825256348,2.9746339321136475,32.010498046875],[6.352425575256348,2.9746339321136475,31.9420166015625],[6.781380653381348,1.7102296352386475,31.0570068359375],
[6.352425575256348,2.9746339321136475,31.9420166015625],[6.131234169006348,2.9746339321136475,31.8846435546875],[6.781380653381348,1.7102296352386475,31.0570068359375],
[6.131234169006348,2.9746339321136475,31.8846435546875],[5.914925575256348,2.9746339321136475,31.8392333984375],[6.781380653381348,1.7102296352386475,31.0570068359375],
[5.914925575256348,2.9746339321136475,31.8392333984375],[5.706429481506348,2.9746339321136475,31.80615234375],[6.781380653381348,1.7102296352386475,31.0570068359375],
[5.706429481506348,2.9746339321136475,31.80615234375],[5.508675575256348,2.9746339321136475,31.7862548828125],[6.781380653381348,1.7102296352386475,31.0570068359375],
[5.508675575256348,2.9746339321136475,31.7862548828125],[5.325081825256348,2.9746339321136475,31.779541015625],[6.781380653381348,1.7102296352386475,31.0570068359375],
[5.325081825256348,4.374627590179443,31.779541015625],[5.508675575256348,4.374627590179443,31.7862548828125],[6.781380653381348,5.639031887054443,31.0570068359375],
[5.508675575256348,4.374627590179443,31.7862548828125],[5.706429481506348,4.374627590179443,31.80615234375],[6.781380653381348,5.639031887054443,31.0570068359375],
[5.706429481506348,4.374627590179443,31.80615234375],[5.914925575256348,4.374627590179443,31.8392333984375],[6.781380653381348,5.639031887054443,31.0570068359375],
[5.914925575256348,4.374627590179443,31.8392333984375],[6.131234169006348,4.374627590179443,31.8846435546875],[6.781380653381348,5.639031887054443,31.0570068359375],
[6.131234169006348,4.374627590179443,31.8846435546875],[6.352425575256348,4.374627590179443,31.9420166015625],[6.781380653381348,5.639031887054443,31.0570068359375],
[6.352425575256348,4.374627590179443,31.9420166015625],[6.575081825256348,4.374627590179443,32.010498046875],[6.781380653381348,5.639031887054443,31.0570068359375],
[6.575081825256348,4.374627590179443,32.010498046875],[6.795784950256348,4.374627590179443,32.0888671875],[6.781380653381348,5.639031887054443,31.0570068359375],
[6.795784950256348,4.374627590179443,32.0888671875],[7.011849403381348,4.374627590179443,32.1761474609375],[6.781380653381348,5.639031887054443,31.0570068359375],
[7.011849403381348,4.374627590179443,32.1761474609375],[7.219613075256348,4.374627590179443,32.27099609375],[6.781380653381348,5.639031887054443,31.0570068359375],
[7.219613075256348,4.374627590179443,32.27099609375],[7.416146278381348,4.374627590179443,32.3721923828125],[6.781380653381348,5.639031887054443,31.0570068359375],
[7.416146278381348,4.374627590179443,32.3721923828125],[7.598763465881348,4.374627590179443,32.47802734375],[6.781380653381348,5.639031887054443,31.0570068359375],
[7.598763465881348,4.374627590179443,32.47802734375],[7.764779090881348,4.374627590179443,32.5870361328125],[6.781380653381348,5.639031887054443,31.0570068359375],
[7.764779090881348,4.374627590179443,32.5870361328125],[7.911507606506348,4.374627590179443,32.69775390625],[6.781380653381348,5.639031887054443,31.0570068359375],
[5.325081825256348,4.374627590179443,31.779541015625],[5.325081825256348,2.9746339321136475,31.779541015625],[5.508675575256348,2.9746339321136475,31.7862548828125],
[5.325081825256348,4.374627590179443,31.779541015625],[5.508675575256348,2.9746339321136475,31.7862548828125],[5.508675575256348,4.374627590179443,31.7862548828125],
[5.508675575256348,4.374627590179443,31.7862548828125],[5.508675575256348,2.9746339321136475,31.7862548828125],[5.706429481506348,2.9746339321136475,31.80615234375],
[5.508675575256348,4.374627590179443,31.7862548828125],[5.706429481506348,2.9746339321136475,31.80615234375],[5.706429481506348,4.374627590179443,31.80615234375],
[5.706429481506348,4.374627590179443,31.80615234375],[5.706429481506348,2.9746339321136475,31.80615234375],[5.914925575256348,2.9746339321136475,31.8392333984375],
[5.706429481506348,4.374627590179443,31.80615234375],[5.914925575256348,2.9746339321136475,31.8392333984375],[5.914925575256348,4.374627590179443,31.8392333984375],
[5.914925575256348,4.374627590179443,31.8392333984375],[5.914925575256348,2.9746339321136475,31.8392333984375],[6.131234169006348,2.9746339321136475,31.8846435546875],
[5.914925575256348,4.374627590179443,31.8392333984375],[6.131234169006348,2.9746339321136475,31.8846435546875],[6.131234169006348,4.374627590179443,31.8846435546875],
[6.131234169006348,4.374627590179443,31.8846435546875],[6.131234169006348,2.9746339321136475,31.8846435546875],[6.352425575256348,2.9746339321136475,31.9420166015625],
[6.131234169006348,4.374627590179443,31.8846435546875],[6.352425575256348,2.9746339321136475,31.9420166015625],[6.352425575256348,4.374627590179443,31.9420166015625],
[6.352425575256348,4.374627590179443,31.9420166015625],[6.352425575256348,2.9746339321136475,31.9420166015625],[6.575081825256348,2.9746339321136475,32.010498046875],
[6.352425575256348,4.374627590179443,31.9420166015625],[6.575081825256348,2.9746339321136475,32.010498046875],[6.575081825256348,4.374627590179443,32.010498046875],
[6.575081825256348,4.374627590179443,32.010498046875],[6.575081825256348,2.9746339321136475,32.010498046875],[6.795784950256348,2.9746339321136475,32.0888671875],
[6.575081825256348,4.374627590179443,32.010498046875],[6.795784950256348,2.9746339321136475,32.0888671875],[6.795784950256348,4.374627590179443,32.0888671875],
[6.795784950256348,4.374627590179443,32.0888671875],[6.795784950256348,2.9746339321136475,32.0888671875],[7.011849403381348,2.9746339321136475,32.1761474609375],
[6.795784950256348,4.374627590179443,32.0888671875],[7.011849403381348,2.9746339321136475,32.1761474609375],[7.011849403381348,4.374627590179443,32.1761474609375],
[7.011849403381348,4.374627590179443,32.1761474609375],[7.011849403381348,2.9746339321136475,32.1761474609375],[7.219613075256348,2.9746339321136475,32.27099609375],
[7.011849403381348,4.374627590179443,32.1761474609375],[7.219613075256348,2.9746339321136475,32.27099609375],[7.219613075256348,4.374627590179443,32.27099609375],
[7.219613075256348,4.374627590179443,32.27099609375],[7.219613075256348,2.9746339321136475,32.27099609375],[7.416146278381348,2.9746339321136475,32.3721923828125],
[7.219613075256348,4.374627590179443,32.27099609375],[7.416146278381348,2.9746339321136475,32.3721923828125],[7.416146278381348,4.374627590179443,32.3721923828125],
[7.416146278381348,4.374627590179443,32.3721923828125],[7.416146278381348,2.9746339321136475,32.3721923828125],[7.598763465881348,2.9746339321136475,32.47802734375],
[7.416146278381348,4.374627590179443,32.3721923828125],[7.598763465881348,2.9746339321136475,32.47802734375],[7.598763465881348,4.374627590179443,32.47802734375],
[7.598763465881348,4.374627590179443,32.47802734375],[7.598763465881348,2.9746339321136475,32.47802734375],[7.764779090881348,2.9746339321136475,32.5870361328125],
[7.598763465881348,4.374627590179443,32.47802734375],[7.764779090881348,2.9746339321136475,32.5870361328125],[7.764779090881348,4.374627590179443,32.5870361328125],
[7.764779090881348,4.374627590179443,32.5870361328125],[7.764779090881348,2.9746339321136475,32.5870361328125],[7.911507606506348,2.9746339321136475,32.69775390625],
[7.764779090881348,4.374627590179443,32.5870361328125],[7.911507606506348,2.9746339321136475,32.69775390625],[7.911507606506348,4.374627590179443,32.69775390625],
[11.705208778381348,6.574624538421631,33.5794677734375],[11.705208778381348,4.374627590179443,33.8702392578125],[11.705208778381348,4.374627590179443,33.5794677734375],
[10.300423622131348,4.374627590179443,34.6383056640625],[10.300423622131348,2.9746339321136475,34.6383056640625],[10.469613075256348,2.9746339321136475,34.761962890625],
[10.300423622131348,4.374627590179443,34.6383056640625],[10.469613075256348,2.9746339321136475,34.761962890625],[10.469613075256348,4.374627590179443,34.761962890625],
[10.469613075256348,4.374627590179443,34.761962890625],[10.469613075256348,2.9746339321136475,34.761962890625],[10.636605262756348,2.9746339321136475,34.85595703125],
[10.469613075256348,4.374627590179443,34.761962890625],[10.636605262756348,2.9746339321136475,34.85595703125],[10.636605262756348,4.374627590179443,34.85595703125],
[10.636605262756348,4.374627590179443,34.85595703125],[10.636605262756348,2.9746339321136475,34.85595703125],[10.798470497131348,2.9746339321136475,34.9189453125],
[10.636605262756348,4.374627590179443,34.85595703125],[10.798470497131348,2.9746339321136475,34.9189453125],[10.798470497131348,4.374627590179443,34.9189453125],
[10.798470497131348,4.374627590179443,34.9189453125],[10.798470497131348,2.9746339321136475,34.9189453125],[10.953255653381348,2.9746339321136475,34.949951171875],
[10.798470497131348,4.374627590179443,34.9189453125],[10.953255653381348,2.9746339321136475,34.949951171875],[10.953255653381348,4.374627590179443,34.949951171875],
[10.953255653381348,4.374627590179443,34.949951171875],[10.953255653381348,2.9746339321136475,34.949951171875],[11.098275184631348,2.9746339321136475,34.9486083984375],
[10.953255653381348,4.374627590179443,34.949951171875],[11.098275184631348,2.9746339321136475,34.9486083984375],[11.098275184631348,4.374627590179443,34.9486083984375],
[11.098275184631348,4.374627590179443,34.9486083984375],[11.098275184631348,2.9746339321136475,34.9486083984375],[11.231820106506348,2.9746339321136475,34.9149169921875],
[11.098275184631348,4.374627590179443,34.9486083984375],[11.231820106506348,2.9746339321136475,34.9149169921875],[11.231820106506348,4.374627590179443,34.9149169921875],
[11.231820106506348,4.374627590179443,34.9149169921875],[11.231820106506348,2.9746339321136475,34.9149169921875],[11.351937294006348,2.9746339321136475,34.849365234375],
[11.231820106506348,4.374627590179443,34.9149169921875],[11.351937294006348,2.9746339321136475,34.849365234375],[11.351937294006348,4.374627590179443,34.849365234375],
[11.351937294006348,4.374627590179443,34.849365234375],[11.351937294006348,2.9746339321136475,34.849365234375],[11.456429481506348,2.9746339321136475,34.7528076171875],
[11.351937294006348,4.374627590179443,34.849365234375],[11.456429481506348,2.9746339321136475,34.7528076171875],[11.456429481506348,4.374627590179443,34.7528076171875],
[11.456429481506348,4.374627590179443,34.7528076171875],[11.456429481506348,2.9746339321136475,34.7528076171875],[11.544320106506348,2.9746339321136475,34.6268310546875],
[11.456429481506348,4.374627590179443,34.7528076171875],[11.544320106506348,2.9746339321136475,34.6268310546875],[11.544320106506348,4.374627590179443,34.6268310546875],
[11.544320106506348,4.374627590179443,34.6268310546875],[11.544320106506348,2.9746339321136475,34.6268310546875],[11.613900184631348,2.9746339321136475,34.47314453125],
[11.544320106506348,4.374627590179443,34.6268310546875],[11.613900184631348,2.9746339321136475,34.47314453125],[11.613900184631348,4.374627590179443,34.47314453125],
[11.613900184631348,4.374627590179443,34.47314453125],[11.613900184631348,2.9746339321136475,34.47314453125],[11.664193153381348,2.9746339321136475,34.2940673828125],
[11.613900184631348,4.374627590179443,34.47314453125],[11.664193153381348,2.9746339321136475,34.2940673828125],[11.664193153381348,4.374627590179443,34.2940673828125],
[11.664193153381348,4.374627590179443,34.2940673828125],[11.664193153381348,2.9746339321136475,34.2940673828125],[11.694954872131348,2.9746339321136475,34.092041015625],
[11.664193153381348,4.374627590179443,34.2940673828125],[11.694954872131348,2.9746339321136475,34.092041015625],[11.694954872131348,4.374627590179443,34.092041015625],
[11.694954872131348,4.374627590179443,34.092041015625],[11.694954872131348,2.9746339321136475,34.092041015625],[11.705208778381348,2.9746339321136475,33.8702392578125],
[11.694954872131348,4.374627590179443,34.092041015625],[11.705208778381348,2.9746339321136475,33.8702392578125],[11.705208778381348,4.374627590179443,33.8702392578125],
[10.299447059631348,5.774636745452881,33.8375244140625],[10.300423622131348,4.374627590179443,34.6383056640625],[10.469613075256348,4.374627590179443,34.761962890625],
[10.299447059631348,5.774636745452881,33.8375244140625],[10.469613075256348,4.374627590179443,34.761962890625],[10.468880653381348,5.780465602874756,33.9649658203125],
[10.468880653381348,5.780465602874756,33.9649658203125],[10.469613075256348,4.374627590179443,34.761962890625],[10.636605262756348,4.374627590179443,34.85595703125],
[10.468880653381348,5.780465602874756,33.9649658203125],[10.636605262756348,4.374627590179443,34.85595703125],[10.635872840881348,5.797875881195068,34.0701904296875],
[10.635872840881348,5.797875881195068,34.0701904296875],[10.636605262756348,4.374627590179443,34.85595703125],[10.798470497131348,4.374627590179443,34.9189453125],
[10.635872840881348,5.797875881195068,34.0701904296875],[10.798470497131348,4.374627590179443,34.9189453125],[10.797982215881348,5.826623439788818,34.1514892578125],
[10.797982215881348,5.826623439788818,34.1514892578125],[10.798470497131348,4.374627590179443,34.9189453125],[10.953255653381348,4.374627590179443,34.949951171875],
[10.797982215881348,5.826623439788818,34.1514892578125],[10.953255653381348,4.374627590179443,34.949951171875],[10.952767372131348,5.866265773773193,34.2078857421875],
[10.952767372131348,5.866265773773193,34.2078857421875],[10.953255653381348,4.374627590179443,34.949951171875],[11.098275184631348,4.374627590179443,34.9486083984375],
[10.952767372131348,5.866265773773193,34.2078857421875],[11.098275184631348,4.374627590179443,34.9486083984375],[11.098031044006348,5.916238307952881,34.2384033203125],
[11.098031044006348,5.916238307952881,34.2384033203125],[11.098275184631348,4.374627590179443,34.9486083984375],[11.231820106506348,4.374627590179443,34.9149169921875],
[11.098031044006348,5.916238307952881,34.2384033203125],[11.231820106506348,4.374627590179443,34.9149169921875],[11.231575965881348,5.975823879241943,34.24267578125],
[11.231575965881348,5.975823879241943,34.24267578125],[11.231820106506348,4.374627590179443,34.9149169921875],[11.351937294006348,4.374627590179443,34.849365234375],
[11.231575965881348,5.975823879241943,34.24267578125],[11.351937294006348,4.374627590179443,34.849365234375],[11.351693153381348,6.044137477874756,34.220703125],
[11.351693153381348,6.044137477874756,34.220703125],[11.351937294006348,4.374627590179443,34.849365234375],[11.456429481506348,4.374627590179443,34.7528076171875],
[11.351693153381348,6.044137477874756,34.220703125],[11.456429481506348,4.374627590179443,34.7528076171875],[11.456185340881348,6.120187282562256,34.172607421875],
[11.456185340881348,6.120187282562256,34.172607421875],[11.456429481506348,4.374627590179443,34.7528076171875],[11.544320106506348,4.374627590179443,34.6268310546875],
[11.456185340881348,6.120187282562256,34.172607421875],[11.544320106506348,4.374627590179443,34.6268310546875],[11.544075965881348,6.202859401702881,34.099365234375],
[11.544075965881348,6.202859401702881,34.099365234375],[11.544320106506348,4.374627590179443,34.6268310546875],[11.613900184631348,4.374627590179443,34.47314453125],
[11.544075965881348,6.202859401702881,34.099365234375],[11.613900184631348,4.374627590179443,34.47314453125],[11.613656044006348,6.290948390960693,34.001708984375],
[11.613656044006348,6.290948390960693,34.001708984375],[11.613900184631348,4.374627590179443,34.47314453125],[11.664193153381348,4.374627590179443,34.2940673828125],
[11.613656044006348,6.290948390960693,34.001708984375],[11.664193153381348,4.374627590179443,34.2940673828125],[11.664193153381348,6.383172512054443,33.88134765625],
[11.664193153381348,6.383172512054443,33.88134765625],[11.664193153381348,4.374627590179443,34.2940673828125],[11.694954872131348,4.374627590179443,34.092041015625],
[11.664193153381348,6.383172512054443,33.88134765625],[11.694954872131348,4.374627590179443,34.092041015625],[11.694954872131348,6.478204250335693,33.739990234375],
[11.694954872131348,6.478204250335693,33.739990234375],[11.694954872131348,4.374627590179443,34.092041015625],[11.705208778381348,4.374627590179443,33.8702392578125],
[11.694954872131348,6.478204250335693,33.739990234375],[11.705208778381348,4.374627590179443,33.8702392578125],[11.705208778381348,6.574624538421631,33.5794677734375],
[10.300423622131348,4.374627590179443,28.83837890625],[10.299447059631348,5.774636745452881,29.6375732421875],[10.468880653381348,5.780465602874756,29.785400390625],
[10.300423622131348,4.374627590179443,28.83837890625],[10.468880653381348,5.780465602874756,29.785400390625],[10.469613075256348,4.374627590179443,28.9898681640625],
[10.469613075256348,4.374627590179443,28.9898681640625],[10.468880653381348,5.780465602874756,29.785400390625],[10.635872840881348,5.797875881195068,29.9515380859375],
[10.469613075256348,4.374627590179443,28.9898681640625],[10.635872840881348,5.797875881195068,29.9515380859375],[10.636605262756348,4.374627590179443,29.1668701171875],
[10.636605262756348,4.374627590179443,29.1668701171875],[10.635872840881348,5.797875881195068,29.9515380859375],[10.797982215881348,5.826623439788818,30.1334228515625],
[10.636605262756348,4.374627590179443,29.1668701171875],[10.797982215881348,5.826623439788818,30.1334228515625],[10.798470497131348,4.374627590179443,29.3670654296875],
[10.798470497131348,4.374627590179443,29.3670654296875],[10.797982215881348,5.826623439788818,30.1334228515625],[10.952767372131348,5.866265773773193,30.32861328125],
[10.798470497131348,4.374627590179443,29.3670654296875],[10.952767372131348,5.866265773773193,30.32861328125],[10.953255653381348,4.374627590179443,29.58740234375],
[10.953255653381348,4.374627590179443,29.58740234375],[10.952767372131348,5.866265773773193,30.32861328125],[11.098031044006348,5.916238307952881,30.5340576171875],
[10.953255653381348,4.374627590179443,29.58740234375],[11.098031044006348,5.916238307952881,30.5340576171875],[11.098275184631348,4.374627590179443,29.8245849609375],
[11.098275184631348,4.374627590179443,29.8245849609375],[11.098031044006348,5.916238307952881,30.5340576171875],[11.231575965881348,5.975823879241943,30.7469482421875],
[11.098275184631348,4.374627590179443,29.8245849609375],[11.231575965881348,5.975823879241943,30.7469482421875],[11.231820106506348,4.374627590179443,30.0751953125],
[11.231820106506348,4.374627590179443,30.0751953125],[11.231575965881348,5.975823879241943,30.7469482421875],[11.351693153381348,6.044137477874756,30.9639892578125],
[11.231820106506348,4.374627590179443,30.0751953125],[11.351693153381348,6.044137477874756,30.9639892578125],[11.351937294006348,4.374627590179443,30.335693359375],
[11.351937294006348,4.374627590179443,30.335693359375],[11.351693153381348,6.044137477874756,30.9639892578125],[11.456185340881348,6.120172023773193,31.18212890625],
[11.351937294006348,4.374627590179443,30.335693359375],[11.456185340881348,6.120172023773193,31.18212890625],[11.456429481506348,4.374627590179443,30.6021728515625],
[11.456429481506348,4.374627590179443,30.6021728515625],[11.456185340881348,6.120172023773193,31.18212890625],[11.544075965881348,6.202844142913818,31.3980712890625],
[11.456429481506348,4.374627590179443,30.6021728515625],[11.544075965881348,6.202844142913818,31.3980712890625],[11.544320106506348,4.374627590179443,30.8707275390625],
[11.544320106506348,4.374627590179443,30.8707275390625],[11.544075965881348,6.202844142913818,31.3980712890625],[11.613656044006348,6.290948390960693,31.60888671875],
[11.544320106506348,4.374627590179443,30.8707275390625],[11.613656044006348,6.290948390960693,31.60888671875],[11.613900184631348,4.374627590179443,31.1375732421875],
[11.613900184631348,4.374627590179443,31.1375732421875],[11.613656044006348,6.290948390960693,31.60888671875],[11.664193153381348,6.383172512054443,31.811279296875],
[11.613900184631348,4.374627590179443,31.1375732421875],[11.664193153381348,6.383172512054443,31.811279296875],[11.664193153381348,4.374627590179443,31.398681640625],
[11.664193153381348,4.374627590179443,31.398681640625],[11.664193153381348,6.383172512054443,31.811279296875],[11.694954872131348,6.478204250335693,32.00244140625],
[11.664193153381348,4.374627590179443,31.398681640625],[11.694954872131348,6.478204250335693,32.00244140625],[11.694954872131348,4.374627590179443,31.6502685546875],
[11.694954872131348,4.374627590179443,31.6502685546875],[11.694954872131348,6.478204250335693,32.00244140625],[11.705208778381348,6.574624538421631,32.1795654296875],
[11.694954872131348,4.374627590179443,31.6502685546875],[11.705208778381348,6.574624538421631,32.1795654296875],[11.705208778381348,4.374627590179443,31.8887939453125],
[10.300423622131348,2.9746339321136475,34.6383056640625],[10.299447059631348,1.57462477684021,33.8375244140625],[10.468880653381348,1.568795919418335,33.9649658203125],
[10.300423622131348,2.9746339321136475,34.6383056640625],[10.468880653381348,1.568795919418335,33.9649658203125],[10.469613075256348,2.9746339321136475,34.761962890625],
[10.469613075256348,2.9746339321136475,34.761962890625],[10.468880653381348,1.568795919418335,33.9649658203125],[10.635872840881348,1.5513856410980225,34.0701904296875],
[10.469613075256348,2.9746339321136475,34.761962890625],[10.635872840881348,1.5513856410980225,34.0701904296875],[10.636605262756348,2.9746339321136475,34.85595703125],
[10.636605262756348,2.9746339321136475,34.85595703125],[10.635872840881348,1.5513856410980225,34.0701904296875],[10.797982215881348,1.5226380825042725,34.1514892578125],
[10.636605262756348,2.9746339321136475,34.85595703125],[10.797982215881348,1.5226380825042725,34.1514892578125],[10.798470497131348,2.9746339321136475,34.9189453125],
[10.798470497131348,2.9746339321136475,34.9189453125],[10.797982215881348,1.5226380825042725,34.1514892578125],[10.952767372131348,1.4829957485198975,34.2078857421875],
[10.798470497131348,2.9746339321136475,34.9189453125],[10.952767372131348,1.4829957485198975,34.2078857421875],[10.953255653381348,2.9746339321136475,34.949951171875],
[10.953255653381348,2.9746339321136475,34.949951171875],[10.952767372131348,1.4829957485198975,34.2078857421875],[11.098031044006348,1.43302321434021,34.2384033203125],
[10.953255653381348,2.9746339321136475,34.949951171875],[11.098031044006348,1.43302321434021,34.2384033203125],[11.098275184631348,2.9746339321136475,34.9486083984375],
[11.098275184631348,2.9746339321136475,34.9486083984375],[11.098031044006348,1.43302321434021,34.2384033203125],[11.231575965881348,1.3734376430511475,34.24267578125],
[11.098275184631348,2.9746339321136475,34.9486083984375],[11.231575965881348,1.3734376430511475,34.24267578125],[11.231820106506348,2.9746339321136475,34.9149169921875],
[11.231820106506348,2.9746339321136475,34.9149169921875],[11.231575965881348,1.3734376430511475,34.24267578125],[11.351693153381348,1.305124044418335,34.220703125],
[11.231820106506348,2.9746339321136475,34.9149169921875],[11.351693153381348,1.305124044418335,34.220703125],[11.351937294006348,2.9746339321136475,34.849365234375],
[11.351937294006348,2.9746339321136475,34.849365234375],[11.351693153381348,1.305124044418335,34.220703125],[11.456185340881348,1.2290894985198975,34.172607421875],
[11.351937294006348,2.9746339321136475,34.849365234375],[11.456185340881348,1.2290894985198975,34.172607421875],[11.456429481506348,2.9746339321136475,34.7528076171875],
[11.456429481506348,2.9746339321136475,34.7528076171875],[11.456185340881348,1.2290894985198975,34.172607421875],[11.544075965881348,1.14640212059021,34.099365234375],
[11.456429481506348,2.9746339321136475,34.7528076171875],[11.544075965881348,1.14640212059021,34.099365234375],[11.544320106506348,2.9746339321136475,34.6268310546875],
[11.544320106506348,2.9746339321136475,34.6268310546875],[11.544075965881348,1.14640212059021,34.099365234375],[11.613656044006348,1.0583131313323975,34.001708984375],
[11.544320106506348,2.9746339321136475,34.6268310546875],[11.613656044006348,1.0583131313323975,34.001708984375],[11.613900184631348,2.9746339321136475,34.47314453125],
[11.613900184631348,2.9746339321136475,34.47314453125],[11.613656044006348,1.0583131313323975,34.001708984375],[11.664193153381348,0.9660890102386475,33.88134765625],
[11.613900184631348,2.9746339321136475,34.47314453125],[11.664193153381348,0.9660890102386475,33.88134765625],[11.664193153381348,2.9746339321136475,34.2940673828125],
[11.664193153381348,2.9746339321136475,34.2940673828125],[11.664193153381348,0.9660890102386475,33.88134765625],[11.694954872131348,0.8710572719573975,33.739990234375],
[11.664193153381348,2.9746339321136475,34.2940673828125],[11.694954872131348,0.8710572719573975,33.739990234375],[11.694954872131348,2.9746339321136475,34.092041015625],
[11.694954872131348,2.9746339321136475,34.092041015625],[11.694954872131348,0.8710572719573975,33.739990234375],[11.705208778381348,0.77463698387146,33.5794677734375],
[11.694954872131348,2.9746339321136475,34.092041015625],[11.705208778381348,0.77463698387146,33.5794677734375],[11.705208778381348,2.9746339321136475,33.8702392578125],
[10.299447059631348,1.57462477684021,29.6375732421875],[10.300423622131348,2.9746339321136475,28.83837890625],[10.469613075256348,2.9746339321136475,28.9898681640625],
[10.299447059631348,1.57462477684021,29.6375732421875],[10.469613075256348,2.9746339321136475,28.9898681640625],[10.468880653381348,1.568795919418335,29.785400390625],
[10.468880653381348,1.568795919418335,29.785400390625],[10.469613075256348,2.9746339321136475,28.9898681640625],[10.636605262756348,2.9746339321136475,29.1668701171875],
[10.468880653381348,1.568795919418335,29.785400390625],[10.636605262756348,2.9746339321136475,29.1668701171875],[10.635872840881348,1.5513856410980225,29.9515380859375],
[10.635872840881348,1.5513856410980225,29.9515380859375],[10.636605262756348,2.9746339321136475,29.1668701171875],[10.798470497131348,2.9746339321136475,29.3670654296875],
[10.635872840881348,1.5513856410980225,29.9515380859375],[10.798470497131348,2.9746339321136475,29.3670654296875],[10.797982215881348,1.5226380825042725,30.1334228515625],
[10.797982215881348,1.5226380825042725,30.1334228515625],[10.798470497131348,2.9746339321136475,29.3670654296875],[10.953255653381348,2.9746339321136475,29.58740234375],
[10.797982215881348,1.5226380825042725,30.1334228515625],[10.953255653381348,2.9746339321136475,29.58740234375],[10.952767372131348,1.4829957485198975,30.32861328125],
[10.952767372131348,1.4829957485198975,30.32861328125],[10.953255653381348,2.9746339321136475,29.58740234375],[11.098275184631348,2.9746339321136475,29.8245849609375],
[10.952767372131348,1.4829957485198975,30.32861328125],[11.098275184631348,2.9746339321136475,29.8245849609375],[11.098031044006348,1.43302321434021,30.5340576171875],
[11.098031044006348,1.43302321434021,30.5340576171875],[11.098275184631348,2.9746339321136475,29.8245849609375],[11.231820106506348,2.9746339321136475,30.0751953125],
[11.098031044006348,1.43302321434021,30.5340576171875],[11.231820106506348,2.9746339321136475,30.0751953125],[11.231575965881348,1.3734376430511475,30.7469482421875],
[11.231575965881348,1.3734376430511475,30.7469482421875],[11.231820106506348,2.9746339321136475,30.0751953125],[11.351937294006348,2.9746339321136475,30.335693359375],
[11.231575965881348,1.3734376430511475,30.7469482421875],[11.351937294006348,2.9746339321136475,30.335693359375],[11.351693153381348,1.305124044418335,30.9639892578125],
[11.351693153381348,1.305124044418335,30.9639892578125],[11.351937294006348,2.9746339321136475,30.335693359375],[11.456429481506348,2.9746339321136475,30.6021728515625],
[11.351693153381348,1.305124044418335,30.9639892578125],[11.456429481506348,2.9746339321136475,30.6021728515625],[11.456185340881348,1.2290894985198975,31.18212890625],
[11.456185340881348,1.2290894985198975,31.18212890625],[11.456429481506348,2.9746339321136475,30.6021728515625],[11.544320106506348,2.9746339321136475,30.8707275390625],
[11.456185340881348,1.2290894985198975,31.18212890625],[11.544320106506348,2.9746339321136475,30.8707275390625],[11.544075965881348,1.1464173793792725,31.3980712890625],
[11.544075965881348,1.1464173793792725,31.3980712890625],[11.544320106506348,2.9746339321136475,30.8707275390625],[11.613900184631348,2.9746339321136475,31.1375732421875],
[11.544075965881348,1.1464173793792725,31.3980712890625],[11.613900184631348,2.9746339321136475,31.1375732421875],[11.613656044006348,1.0583131313323975,31.60888671875],
[11.613656044006348,1.0583131313323975,31.60888671875],[11.613900184631348,2.9746339321136475,31.1375732421875],[11.664193153381348,2.9746339321136475,31.398681640625],
[11.613656044006348,1.0583131313323975,31.60888671875],[11.664193153381348,2.9746339321136475,31.398681640625],[11.664193153381348,0.9660890102386475,31.811279296875],
[11.664193153381348,0.9660890102386475,31.811279296875],[11.664193153381348,2.9746339321136475,31.398681640625],[11.694954872131348,2.9746339321136475,31.6502685546875],
[11.664193153381348,0.9660890102386475,31.811279296875],[11.694954872131348,2.9746339321136475,31.6502685546875],[11.694954872131348,0.8710572719573975,32.00244140625],
[11.694954872131348,0.8710572719573975,32.00244140625],[11.694954872131348,2.9746339321136475,31.6502685546875],[11.705208778381348,2.9746339321136475,31.8887939453125],
[11.694954872131348,0.8710572719573975,32.00244140625],[11.705208778381348,2.9746339321136475,31.8887939453125],[11.705208778381348,0.77463698387146,32.1795654296875],
[10.300423622131348,2.9746339321136475,28.83837890625],[10.300423622131348,4.374627590179443,28.83837890625],[10.469613075256348,4.374627590179443,28.9898681640625],
[10.300423622131348,2.9746339321136475,28.83837890625],[10.469613075256348,4.374627590179443,28.9898681640625],[10.469613075256348,2.9746339321136475,28.9898681640625],
[10.469613075256348,2.9746339321136475,28.9898681640625],[10.469613075256348,4.374627590179443,28.9898681640625],[10.636605262756348,4.374627590179443,29.1668701171875],
[10.469613075256348,2.9746339321136475,28.9898681640625],[10.636605262756348,4.374627590179443,29.1668701171875],[10.636605262756348,2.9746339321136475,29.1668701171875],
[10.636605262756348,2.9746339321136475,29.1668701171875],[10.636605262756348,4.374627590179443,29.1668701171875],[10.798470497131348,4.374627590179443,29.3670654296875],
[10.636605262756348,2.9746339321136475,29.1668701171875],[10.798470497131348,4.374627590179443,29.3670654296875],[10.798470497131348,2.9746339321136475,29.3670654296875],
[10.798470497131348,2.9746339321136475,29.3670654296875],[10.798470497131348,4.374627590179443,29.3670654296875],[10.953255653381348,4.374627590179443,29.58740234375],
[10.798470497131348,2.9746339321136475,29.3670654296875],[10.953255653381348,4.374627590179443,29.58740234375],[10.953255653381348,2.9746339321136475,29.58740234375],
[10.953255653381348,2.9746339321136475,29.58740234375],[10.953255653381348,4.374627590179443,29.58740234375],[11.098275184631348,4.374627590179443,29.8245849609375],
[10.953255653381348,2.9746339321136475,29.58740234375],[11.098275184631348,4.374627590179443,29.8245849609375],[11.098275184631348,2.9746339321136475,29.8245849609375],
[11.098275184631348,2.9746339321136475,29.8245849609375],[11.098275184631348,4.374627590179443,29.8245849609375],[11.231820106506348,4.374627590179443,30.0751953125],
[11.098275184631348,2.9746339321136475,29.8245849609375],[11.231820106506348,4.374627590179443,30.0751953125],[11.231820106506348,2.9746339321136475,30.0751953125],
[11.231820106506348,2.9746339321136475,30.0751953125],[11.231820106506348,4.374627590179443,30.0751953125],[11.351937294006348,4.374627590179443,30.335693359375],
[11.231820106506348,2.9746339321136475,30.0751953125],[11.351937294006348,4.374627590179443,30.335693359375],[11.351937294006348,2.9746339321136475,30.335693359375],
[11.351937294006348,2.9746339321136475,30.335693359375],[11.351937294006348,4.374627590179443,30.335693359375],[11.456429481506348,4.374627590179443,30.6021728515625],
[11.351937294006348,2.9746339321136475,30.335693359375],[11.456429481506348,4.374627590179443,30.6021728515625],[11.456429481506348,2.9746339321136475,30.6021728515625],
[11.456429481506348,2.9746339321136475,30.6021728515625],[11.456429481506348,4.374627590179443,30.6021728515625],[11.544320106506348,4.374627590179443,30.8707275390625],
[11.456429481506348,2.9746339321136475,30.6021728515625],[11.544320106506348,4.374627590179443,30.8707275390625],[11.544320106506348,2.9746339321136475,30.8707275390625],
[11.544320106506348,2.9746339321136475,30.8707275390625],[11.544320106506348,4.374627590179443,30.8707275390625],[11.613900184631348,4.374627590179443,31.1375732421875],
[11.544320106506348,2.9746339321136475,30.8707275390625],[11.613900184631348,4.374627590179443,31.1375732421875],[11.613900184631348,2.9746339321136475,31.1375732421875],
[11.613900184631348,2.9746339321136475,31.1375732421875],[11.613900184631348,4.374627590179443,31.1375732421875],[11.664193153381348,4.374627590179443,31.398681640625],
[11.613900184631348,2.9746339321136475,31.1375732421875],[11.664193153381348,4.374627590179443,31.398681640625],[11.664193153381348,2.9746339321136475,31.398681640625],
[11.664193153381348,2.9746339321136475,31.398681640625],[11.664193153381348,4.374627590179443,31.398681640625],[11.694954872131348,4.374627590179443,31.6502685546875],
[11.664193153381348,2.9746339321136475,31.398681640625],[11.694954872131348,4.374627590179443,31.6502685546875],[11.694954872131348,2.9746339321136475,31.6502685546875],
[11.694954872131348,2.9746339321136475,31.6502685546875],[11.694954872131348,4.374627590179443,31.6502685546875],[11.705208778381348,4.374627590179443,31.8887939453125],
[11.694954872131348,2.9746339321136475,31.6502685546875],[11.705208778381348,4.374627590179443,31.8887939453125],[11.705208778381348,2.9746339321136475,31.8887939453125],
[11.705208778381348,4.374627590179443,33.5794677734375],[11.705208778381348,4.374627590179443,33.8702392578125],[11.705208778381348,2.9746339321136475,33.8702392578125],
[11.705208778381348,4.374627590179443,33.5794677734375],[11.705208778381348,2.9746339321136475,33.8702392578125],[11.705208778381348,2.9746339321136475,33.5794677734375],
[5.248909950256348,6.574624538421631,2.8045644760131836],[2.998908758163452,6.574624538421631,3.1795644760131836],[2.998908758163452,6.574624538421631,3.7186269760131836],
[2.998908758163452,6.574624538421631,3.7186269760131836],[3.841193914413452,6.574624538421631,4.345580101013184],[7.498909950256348,6.574624538421631,3.8294668197631836],
[2.998908758163452,6.574624538421631,3.7186269760131836],[7.498909950256348,6.574624538421631,3.8294668197631836],[5.248909950256348,6.574624538421631,2.8045644760131836],
[3.840705633163452,5.774636745452881,5.745726585388184],[3.839973211288452,4.374627590179443,6.545897483825684],[7.498909950256348,4.374627590179443,6.029540061950684],
[3.840705633163452,5.774636745452881,5.745726585388184],[7.498909950256348,4.374627590179443,6.029540061950684],[7.498909950256348,5.774636745452881,5.229491233825684],
[1.9989088773727417,2.9746339321136475,0.9794921875],[1.9989088773727417,4.374627590179443,0.9794921875],[2.998908758163452,4.374627590179443,0.9794921875],
[1.9989088773727417,2.9746339321136475,0.9794921875],[2.998908758163452,4.374627590179443,0.9794921875],[2.998908758163452,2.9746339321136475,0.9794921875],
[1.9989088773727417,1.57462477684021,1.7795400619506836],[1.9989088773727417,2.9746339321136475,0.9794921875],[2.998908758163452,2.9746339321136475,0.9794921875],
[1.9989088773727417,1.57462477684021,1.7795400619506836],[2.998908758163452,2.9746339321136475,0.9794921875],[2.998908758163452,1.57462477684021,1.7795400619506836],
[3.839973211288452,4.374627590179443,6.545897483825684],[3.839973211288452,2.9746339321136475,6.545897483825684],[7.498909950256348,2.9746339321136475,6.029540061950684],
[3.839973211288452,4.374627590179443,6.545897483825684],[7.498909950256348,2.9746339321136475,6.029540061950684],[7.498909950256348,4.374627590179443,6.029540061950684],
[3.840705633163452,1.57462477684021,5.745726585388184],[3.841193914413452,0.77463698387146,4.345580101013184],[7.498909950256348,0.77463698387146,3.8294668197631836],
[3.840705633163452,1.57462477684021,5.745726585388184],[7.498909950256348,0.77463698387146,3.8294668197631836],[7.498909950256348,1.57462477684021,5.229491233825684],
[3.841193914413452,6.574624538421631,4.345580101013184],[3.840705633163452,5.774636745452881,5.745726585388184],[7.498909950256348,5.774636745452881,5.229491233825684],
[3.841193914413452,6.574624538421631,4.345580101013184],[7.498909950256348,5.774636745452881,5.229491233825684],[7.498909950256348,6.574624538421631,3.8294668197631836],
[1.9989088773727417,5.774636745452881,1.7795400619506836],[1.9989088773727417,6.574624538421631,3.1795644760131836],[2.998908758163452,6.574624538421631,3.1795644760131836],
[1.9989088773727417,5.774636745452881,1.7795400619506836],[2.998908758163452,6.574624538421631,3.1795644760131836],[2.998908758163452,5.774636745452881,1.7795400619506836],
[2.998908758163452,6.574624538421631,3.1795644760131836],[1.9989088773727417,6.574624538421631,3.1795644760131836],[1.9989088773727417,6.574624538421631,4.579466819763184],
[1.9989088773727417,6.574624538421631,4.579466819763184],[2.138068914413452,6.574624538421631,4.579466819763184],[2.998908758163452,6.574624538421631,3.7186269760131836],
[1.9989088773727417,6.574624538421631,4.579466819763184],[2.998908758163452,6.574624538421631,3.7186269760131836],[2.998908758163452,6.574624538421631,3.1795644760131836],
[1.9989088773727417,0.77463698387146,3.1795644760131836],[1.9989088773727417,1.57462477684021,1.7795400619506836],[2.998908758163452,1.57462477684021,1.7795400619506836],
[1.9989088773727417,0.77463698387146,3.1795644760131836],[2.998908758163452,1.57462477684021,1.7795400619506836],[2.998908758163452,0.77463698387146,3.1795644760131836],
[1.9989088773727417,4.374627590179443,0.9794921875],[1.9989088773727417,5.774636745452881,1.7795400619506836],[2.998908758163452,5.774636745452881,1.7795400619506836],
[1.9989088773727417,4.374627590179443,0.9794921875],[2.998908758163452,5.774636745452881,1.7795400619506836],[2.998908758163452,4.374627590179443,0.9794921875],
[3.839973211288452,2.9746339321136475,6.545897483825684],[3.840705633163452,1.57462477684021,5.745726585388184],[7.498909950256348,1.57462477684021,5.229491233825684],
[3.839973211288452,2.9746339321136475,6.545897483825684],[7.498909950256348,1.57462477684021,5.229491233825684],[7.498909950256348,2.9746339321136475,6.029540061950684],
[2.998908758163452,6.574624538421631,3.1795644760131836],[2.998908758163452,0.77463698387146,3.1795644760131836],[2.998908758163452,1.57462477684021,1.7795400619506836],
[2.998908758163452,6.574624538421631,3.1795644760131836],[2.998908758163452,1.57462477684021,1.7795400619506836],[2.998908758163452,5.774636745452881,1.7795400619506836],
[2.998908758163452,5.774636745452881,1.7795400619506836],[2.998908758163452,1.57462477684021,1.7795400619506836],[2.998908758163452,2.9746339321136475,0.9794921875],
[2.998908758163452,5.774636745452881,1.7795400619506836],[2.998908758163452,2.9746339321136475,0.9794921875],[2.998908758163452,4.374627590179443,0.9794921875],
[9.499154090881348,4.374627590179443,1.32958984375],[9.498909950256348,4.374627590179443,4.929564476013184],[9.498909950256348,2.9746339321136475,4.929564476013184],
[9.499154090881348,4.374627590179443,1.32958984375],[9.498909950256348,2.9746339321136475,4.929564476013184],[9.498909950256348,2.9746339321136475,1.32958984375],
[7.498909950256348,4.374627590179443,0.2294912338256836],[7.498909950256348,2.9746339321136475,0.2294912338256836],[5.225716590881348,3.03482985496521,2.8045644760131836],
[7.498909950256348,4.374627590179443,0.2294912338256836],[5.225716590881348,3.03482985496521,2.8045644760131836],[5.225716590881348,4.314568996429443,2.8045644760131836],
[7.498909950256348,5.774636745452881,1.029541015625],[7.498909950256348,4.374627590179443,0.2294912338256836],[5.225716590881348,4.314568996429443,2.8045644760131836],
[7.498909950256348,1.57462477684021,1.029541015625],[5.248909950256348,0.77463698387146,2.8045644760131836],[5.225716590881348,3.03482985496521,2.8045644760131836],
[5.225716590881348,3.03482985496521,2.8045644760131836],[5.248909950256348,0.77463698387146,2.8045644760131836],[2.998908758163452,0.77463698387146,3.1795644760131836],
[2.998908758163452,0.77463698387146,3.1795644760131836],[2.998908758163452,6.574624538421631,3.1795644760131836],[5.248909950256348,6.574624538421631,2.8045644760131836],
[5.225716590881348,4.314568996429443,2.8045644760131836],[5.225716590881348,3.03482985496521,2.8045644760131836],[2.998908758163452,0.77463698387146,3.1795644760131836],
[2.998908758163452,0.77463698387146,3.1795644760131836],[5.248909950256348,6.574624538421631,2.8045644760131836],[5.225716590881348,4.314568996429443,2.8045644760131836],
[7.498909950256348,6.574624538421631,2.0670156478881836],[5.248909950256348,6.574624538421631,2.8045644760131836],[7.498909950256348,6.574624538421631,3.8294668197631836],
[7.498909950256348,6.574624538421631,3.8294668197631836],[9.498909950256348,4.374627590179443,4.929564476013184],[9.499154090881348,4.374627590179443,1.32958984375],
[7.498909950256348,6.574624538421631,3.8294668197631836],[9.499154090881348,4.374627590179443,1.32958984375],[7.498909950256348,6.574624538421631,2.0670156478881836],
[7.498909950256348,5.774636745452881,5.229491233825684],[7.498909950256348,4.374627590179443,6.029540061950684],[9.498909950256348,4.374627590179443,4.929564476013184],
[7.498909950256348,1.57462477684021,1.029541015625],[7.498909950256348,2.9746339321136475,0.2294912338256836],[9.498909950256348,2.9746339321136475,1.32958984375],
[7.498909950256348,5.774636745452881,1.029541015625],[5.248909950256348,6.574624538421631,2.8045644760131836],[7.498909950256348,6.574624538421631,2.0670156478881836],
[7.498909950256348,2.9746339321136475,6.029540061950684],[7.498909950256348,1.57462477684021,5.229491233825684],[9.498909950256348,2.9746339321136475,4.929564476013184],
[7.498909950256348,4.374627590179443,6.029540061950684],[7.498909950256348,2.9746339321136475,6.029540061950684],[9.498909950256348,2.9746339321136475,4.929564476013184],
[7.498909950256348,4.374627590179443,6.029540061950684],[9.498909950256348,2.9746339321136475,4.929564476013184],[9.498909950256348,4.374627590179443,4.929564476013184],
[7.498909950256348,0.77463698387146,3.8294668197631836],[5.248909950256348,0.77463698387146,2.8045644760131836],[7.498909950256348,0.77463698387146,2.0670156478881836],
[7.498909950256348,1.57462477684021,5.229491233825684],[7.498909950256348,0.77463698387146,3.8294668197631836],[9.498909950256348,2.9746339321136475,4.929564476013184],
[3.841193914413452,0.77463698387146,4.345580101013184],[3.733283758163452,0.77463698387146,4.373778343200684],[2.998908758163452,0.77463698387146,3.7186269760131836],
[3.733283758163452,0.77463698387146,4.373778343200684],[3.614631414413452,0.77463698387146,4.401610374450684],[2.998908758163452,0.77463698387146,3.7186269760131836],
[3.614631414413452,0.77463698387146,4.401610374450684],[3.486457586288452,0.77463698387146,4.428587913513184],[2.998908758163452,0.77463698387146,3.7186269760131836],
[3.486457586288452,0.77463698387146,4.428587913513184],[3.351203680038452,0.77463698387146,4.454344749450684],[2.998908758163452,0.77463698387146,3.7186269760131836],
[3.351203680038452,0.77463698387146,4.454344749450684],[3.210334539413452,0.77463698387146,4.478514671325684],[2.998908758163452,0.77463698387146,3.7186269760131836],
[3.210334539413452,0.77463698387146,4.478514671325684],[3.066047430038452,0.77463698387146,4.500731468200684],[2.998908758163452,0.77463698387146,3.7186269760131836],
[3.066047430038452,0.77463698387146,4.500731468200684],[2.920783758163452,0.77463698387146,4.520628929138184],[2.998908758163452,0.77463698387146,3.7186269760131836],
[2.920783758163452,0.77463698387146,4.520628929138184],[2.776252508163452,0.77463698387146,4.538084983825684],[2.998908758163452,0.77463698387146,3.7186269760131836],
[2.776252508163452,0.77463698387146,4.538084983825684],[2.634650945663452,0.77463698387146,4.552733421325684],[2.998908758163452,0.77463698387146,3.7186269760131836],
[2.634650945663452,0.77463698387146,4.552733421325684],[2.497932195663452,0.77463698387146,4.564330101013184],[2.998908758163452,0.77463698387146,3.7186269760131836],
[2.497932195663452,0.77463698387146,4.564330101013184],[2.368537664413452,0.77463698387146,4.572752952575684],[2.998908758163452,0.77463698387146,3.7186269760131836],
[2.368537664413452,0.77463698387146,4.572752952575684],[2.247932195663452,0.77463698387146,4.577757835388184],[2.998908758163452,0.77463698387146,3.7186269760131836],
[2.247932195663452,0.77463698387146,4.577757835388184],[2.138068914413452,0.77463698387146,4.579466819763184],[2.998908758163452,0.77463698387146,3.7186269760131836],
[2.138068914413452,6.574624538421631,4.579466819763184],[2.247932195663452,6.574624538421631,4.577757835388184],[2.998908758163452,6.574624538421631,3.7186269760131836],
[2.247932195663452,6.574624538421631,4.577757835388184],[2.368537664413452,6.574624538421631,4.572752952575684],[2.998908758163452,6.574624538421631,3.7186269760131836],
[2.368537664413452,6.574624538421631,4.572752952575684],[2.497932195663452,6.574624538421631,4.564330101013184],[2.998908758163452,6.574624538421631,3.7186269760131836],
[2.497932195663452,6.574624538421631,4.564330101013184],[2.634650945663452,6.574624538421631,4.552733421325684],[2.998908758163452,6.574624538421631,3.7186269760131836],
[2.634650945663452,6.574624538421631,4.552733421325684],[2.776252508163452,6.574624538421631,4.538084983825684],[2.998908758163452,6.574624538421631,3.7186269760131836],
[2.776252508163452,6.574624538421631,4.538084983825684],[2.920783758163452,6.574624538421631,4.520628929138184],[2.998908758163452,6.574624538421631,3.7186269760131836],
[2.920783758163452,6.574624538421631,4.520628929138184],[3.066047430038452,6.574624538421631,4.500731468200684],[2.998908758163452,6.574624538421631,3.7186269760131836],
[3.066047430038452,6.574624538421631,4.500731468200684],[3.210334539413452,6.574624538421631,4.478514671325684],[2.998908758163452,6.574624538421631,3.7186269760131836],
[3.210334539413452,6.574624538421631,4.478514671325684],[3.351203680038452,6.574624538421631,4.454344749450684],[2.998908758163452,6.574624538421631,3.7186269760131836],
[3.351203680038452,6.574624538421631,4.454344749450684],[3.486457586288452,6.574624538421631,4.428587913513184],[2.998908758163452,6.574624538421631,3.7186269760131836],
[3.486457586288452,6.574624538421631,4.428587913513184],[3.614631414413452,6.574624538421631,4.401610374450684],[2.998908758163452,6.574624538421631,3.7186269760131836],
[3.614631414413452,6.574624538421631,4.401610374450684],[3.733283758163452,6.574624538421631,4.373778343200684],[2.998908758163452,6.574624538421631,3.7186269760131836],
[3.733283758163452,6.574624538421631,4.373778343200684],[3.841193914413452,6.574624538421631,4.345580101013184],[2.998908758163452,6.574624538421631,3.7186269760131836],
[3.839973211288452,2.9746339321136475,6.545897483825684],[3.839973211288452,4.374627590179443,6.545897483825684],[3.732307195663452,4.374627590179443,6.574095726013184],
[3.839973211288452,2.9746339321136475,6.545897483825684],[3.732307195663452,4.374627590179443,6.574095726013184],[3.732307195663452,2.9746339321136475,6.574095726013184],
[3.732307195663452,2.9746339321136475,6.574095726013184],[3.732307195663452,4.374627590179443,6.574095726013184],[3.613654851913452,4.374627590179443,6.601805686950684],
[3.732307195663452,2.9746339321136475,6.574095726013184],[3.613654851913452,4.374627590179443,6.601805686950684],[3.613654851913452,2.9746339321136475,6.601805686950684],
[3.613654851913452,2.9746339321136475,6.601805686950684],[3.613654851913452,4.374627590179443,6.601805686950684],[3.485725164413452,4.374627590179443,6.628783226013184],
[3.613654851913452,2.9746339321136475,6.601805686950684],[3.485725164413452,4.374627590179443,6.628783226013184],[3.485725164413452,2.9746339321136475,6.628783226013184],
[3.485725164413452,2.9746339321136475,6.628783226013184],[3.485725164413452,4.374627590179443,6.628783226013184],[3.350471258163452,4.374627590179443,6.654417991638184],
[3.485725164413452,2.9746339321136475,6.628783226013184],[3.350471258163452,4.374627590179443,6.654417991638184],[3.350471258163452,2.9746339321136475,6.654417991638184],
[3.350471258163452,2.9746339321136475,6.654417991638184],[3.350471258163452,4.374627590179443,6.654417991638184],[3.209846258163452,4.374627590179443,6.678587913513184],
[3.350471258163452,2.9746339321136475,6.654417991638184],[3.209846258163452,4.374627590179443,6.678587913513184],[3.209846258163452,2.9746339321136475,6.678587913513184],
[3.209846258163452,2.9746339321136475,6.678587913513184],[3.209846258163452,4.374627590179443,6.678587913513184],[3.065803289413452,4.374627590179443,6.700804710388184],
[3.209846258163452,2.9746339321136475,6.678587913513184],[3.065803289413452,4.374627590179443,6.700804710388184],[3.065803289413452,2.9746339321136475,6.700804710388184],
[3.065803289413452,2.9746339321136475,6.700804710388184],[3.065803289413452,4.374627590179443,6.700804710388184],[2.920539617538452,4.374627590179443,6.720702171325684],
[3.065803289413452,2.9746339321136475,6.700804710388184],[2.920539617538452,4.374627590179443,6.720702171325684],[2.920539617538452,2.9746339321136475,6.720702171325684],
[2.920539617538452,2.9746339321136475,6.720702171325684],[2.920539617538452,4.374627590179443,6.720702171325684],[2.776008367538452,4.374627590179443,6.738158226013184],
[2.920539617538452,2.9746339321136475,6.720702171325684],[2.776008367538452,4.374627590179443,6.738158226013184],[2.776008367538452,2.9746339321136475,6.738158226013184],
[2.776008367538452,2.9746339321136475,6.738158226013184],[2.776008367538452,4.374627590179443,6.738158226013184],[2.634406805038452,4.374627590179443,6.752806663513184],
[2.776008367538452,2.9746339321136475,6.738158226013184],[2.634406805038452,4.374627590179443,6.752806663513184],[2.634406805038452,2.9746339321136475,6.752806663513184],
[2.634406805038452,2.9746339321136475,6.752806663513184],[2.634406805038452,4.374627590179443,6.752806663513184],[2.497932195663452,4.374627590179443,6.764281272888184],
[2.634406805038452,2.9746339321136475,6.752806663513184],[2.497932195663452,4.374627590179443,6.764281272888184],[2.497932195663452,2.9746339321136475,6.764281272888184],
[2.497932195663452,2.9746339321136475,6.764281272888184],[2.497932195663452,4.374627590179443,6.764281272888184],[2.368537664413452,4.374627590179443,6.772704124450684],
[2.497932195663452,2.9746339321136475,6.764281272888184],[2.368537664413452,4.374627590179443,6.772704124450684],[2.368537664413452,2.9746339321136475,6.772704124450684],
[2.368537664413452,2.9746339321136475,6.772704124450684],[2.368537664413452,4.374627590179443,6.772704124450684],[2.247932195663452,4.374627590179443,6.777831077575684],
[2.368537664413452,2.9746339321136475,6.772704124450684],[2.247932195663452,4.374627590179443,6.777831077575684],[2.247932195663452,2.9746339321136475,6.777831077575684],
[2.247932195663452,2.9746339321136475,6.777831077575684],[2.247932195663452,4.374627590179443,6.777831077575684],[2.138068914413452,4.374627590179443,6.779540061950684],
[2.247932195663452,2.9746339321136475,6.777831077575684],[2.138068914413452,4.374627590179443,6.779540061950684],[2.138068914413452,2.9746339321136475,6.779540061950684],
[3.839973211288452,4.374627590179443,6.545897483825684],[3.840705633163452,5.774636745452881,5.745726585388184],[3.733039617538452,5.774636745452881,5.773924827575684],
[3.839973211288452,4.374627590179443,6.545897483825684],[3.733039617538452,5.774636745452881,5.773924827575684],[3.732307195663452,4.374627590179443,6.574095726013184],
[3.732307195663452,4.374627590179443,6.574095726013184],[3.733039617538452,5.774636745452881,5.773924827575684],[3.614143133163452,5.774636745452881,5.801634788513184],
[3.732307195663452,4.374627590179443,6.574095726013184],[3.614143133163452,5.774636745452881,5.801634788513184],[3.613654851913452,4.374627590179443,6.601805686950684],
[3.613654851913452,4.374627590179443,6.601805686950684],[3.614143133163452,5.774636745452881,5.801634788513184],[3.486213445663452,5.774636745452881,5.828612327575684],
[3.613654851913452,4.374627590179443,6.601805686950684],[3.486213445663452,5.774636745452881,5.828612327575684],[3.485725164413452,4.374627590179443,6.628783226013184],
[3.485725164413452,4.374627590179443,6.628783226013184],[3.486213445663452,5.774636745452881,5.828612327575684],[3.350959539413452,5.774636745452881,5.854369163513184],
[3.485725164413452,4.374627590179443,6.628783226013184],[3.350959539413452,5.774636745452881,5.854369163513184],[3.350471258163452,4.374627590179443,6.654417991638184],
[3.350471258163452,4.374627590179443,6.654417991638184],[3.350959539413452,5.774636745452881,5.854369163513184],[3.210090398788452,5.774636745452881,5.878539085388184],
[3.350471258163452,4.374627590179443,6.654417991638184],[3.210090398788452,5.774636745452881,5.878539085388184],[3.209846258163452,4.374627590179443,6.678587913513184],
[3.209846258163452,4.374627590179443,6.678587913513184],[3.210090398788452,5.774636745452881,5.878539085388184],[3.066047430038452,5.774636745452881,5.900755882263184],
[3.209846258163452,4.374627590179443,6.678587913513184],[3.066047430038452,5.774636745452881,5.900755882263184],[3.065803289413452,4.374627590179443,6.700804710388184],
[3.065803289413452,4.374627590179443,6.700804710388184],[3.066047430038452,5.774636745452881,5.900755882263184],[2.920539617538452,5.774636745452881,5.920653343200684],
[3.065803289413452,4.374627590179443,6.700804710388184],[2.920539617538452,5.774636745452881,5.920653343200684],[2.920539617538452,4.374627590179443,6.720702171325684],
[2.920539617538452,4.374627590179443,6.720702171325684],[2.920539617538452,5.774636745452881,5.920653343200684],[2.776008367538452,5.774636745452881,5.938109397888184],
[2.920539617538452,4.374627590179443,6.720702171325684],[2.776008367538452,5.774636745452881,5.938109397888184],[2.776008367538452,4.374627590179443,6.738158226013184],
[2.776008367538452,4.374627590179443,6.738158226013184],[2.776008367538452,5.774636745452881,5.938109397888184],[2.634406805038452,5.774636745452881,5.952757835388184],
[2.776008367538452,4.374627590179443,6.738158226013184],[2.634406805038452,5.774636745452881,5.952757835388184],[2.634406805038452,4.374627590179443,6.752806663513184],
[2.634406805038452,4.374627590179443,6.752806663513184],[2.634406805038452,5.774636745452881,5.952757835388184],[2.497932195663452,5.774636745452881,5.964354515075684],
[2.634406805038452,4.374627590179443,6.752806663513184],[2.497932195663452,5.774636745452881,5.964354515075684],[2.497932195663452,4.374627590179443,6.764281272888184],
[2.497932195663452,4.374627590179443,6.764281272888184],[2.497932195663452,5.774636745452881,5.964354515075684],[2.368537664413452,5.774636745452881,5.972777366638184],
[2.497932195663452,4.374627590179443,6.764281272888184],[2.368537664413452,5.774636745452881,5.972777366638184],[2.368537664413452,4.374627590179443,6.772704124450684],
[2.368537664413452,4.374627590179443,6.772704124450684],[2.368537664413452,5.774636745452881,5.972777366638184],[2.247932195663452,5.774636745452881,5.977782249450684],
[2.368537664413452,4.374627590179443,6.772704124450684],[2.247932195663452,5.774636745452881,5.977782249450684],[2.247932195663452,4.374627590179443,6.777831077575684],
[2.247932195663452,4.374627590179443,6.777831077575684],[2.247932195663452,5.774636745452881,5.977782249450684],[2.138068914413452,5.774636745452881,5.979491233825684],
[2.247932195663452,4.374627590179443,6.777831077575684],[2.138068914413452,5.774636745452881,5.979491233825684],[2.138068914413452,4.374627590179443,6.779540061950684],
[3.841193914413452,0.77463698387146,4.345580101013184],[3.840705633163452,1.57462477684021,5.745726585388184],[3.733039617538452,1.57462477684021,5.773924827575684],
[3.841193914413452,0.77463698387146,4.345580101013184],[3.733039617538452,1.57462477684021,5.773924827575684],[3.733283758163452,0.77463698387146,4.373778343200684],
[3.733283758163452,0.77463698387146,4.373778343200684],[3.733039617538452,1.57462477684021,5.773924827575684],[3.614143133163452,1.57462477684021,5.801634788513184],
[3.733283758163452,0.77463698387146,4.373778343200684],[3.614143133163452,1.57462477684021,5.801634788513184],[3.614631414413452,0.77463698387146,4.401610374450684],
[3.614631414413452,0.77463698387146,4.401610374450684],[3.614143133163452,1.57462477684021,5.801634788513184],[3.486213445663452,1.57462477684021,5.828612327575684],
[3.614631414413452,0.77463698387146,4.401610374450684],[3.486213445663452,1.57462477684021,5.828612327575684],[3.486457586288452,0.77463698387146,4.428587913513184],
[3.486457586288452,0.77463698387146,4.428587913513184],[3.486213445663452,1.57462477684021,5.828612327575684],[3.350959539413452,1.57462477684021,5.854369163513184],
[3.486457586288452,0.77463698387146,4.428587913513184],[3.350959539413452,1.57462477684021,5.854369163513184],[3.351203680038452,0.77463698387146,4.454344749450684],
[3.351203680038452,0.77463698387146,4.454344749450684],[3.350959539413452,1.57462477684021,5.854369163513184],[3.210090398788452,1.57462477684021,5.878539085388184],
[3.351203680038452,0.77463698387146,4.454344749450684],[3.210090398788452,1.57462477684021,5.878539085388184],[3.210334539413452,0.77463698387146,4.478514671325684],
[3.210334539413452,0.77463698387146,4.478514671325684],[3.210090398788452,1.57462477684021,5.878539085388184],[3.066047430038452,1.57462477684021,5.900755882263184],
[3.210334539413452,0.77463698387146,4.478514671325684],[3.066047430038452,1.57462477684021,5.900755882263184],[3.066047430038452,0.77463698387146,4.500731468200684],
[3.066047430038452,0.77463698387146,4.500731468200684],[3.066047430038452,1.57462477684021,5.900755882263184],[2.920539617538452,1.57462477684021,5.920653343200684],
[3.066047430038452,0.77463698387146,4.500731468200684],[2.920539617538452,1.57462477684021,5.920653343200684],[2.920783758163452,0.77463698387146,4.520628929138184],
[2.920783758163452,0.77463698387146,4.520628929138184],[2.920539617538452,1.57462477684021,5.920653343200684],[2.776008367538452,1.57462477684021,5.938109397888184],
[2.920783758163452,0.77463698387146,4.520628929138184],[2.776008367538452,1.57462477684021,5.938109397888184],[2.776252508163452,0.77463698387146,4.538084983825684],
[2.776252508163452,0.77463698387146,4.538084983825684],[2.776008367538452,1.57462477684021,5.938109397888184],[2.634406805038452,1.57462477684021,5.952757835388184],
[2.776252508163452,0.77463698387146,4.538084983825684],[2.634406805038452,1.57462477684021,5.952757835388184],[2.634650945663452,0.77463698387146,4.552733421325684],
[2.634650945663452,0.77463698387146,4.552733421325684],[2.634406805038452,1.57462477684021,5.952757835388184],[2.497932195663452,1.57462477684021,5.964354515075684],
[2.634650945663452,0.77463698387146,4.552733421325684],[2.497932195663452,1.57462477684021,5.964354515075684],[2.497932195663452,0.77463698387146,4.564330101013184],
[2.497932195663452,0.77463698387146,4.564330101013184],[2.497932195663452,1.57462477684021,5.964354515075684],[2.368537664413452,1.57462477684021,5.972777366638184],
[2.497932195663452,0.77463698387146,4.564330101013184],[2.368537664413452,1.57462477684021,5.972777366638184],[2.368537664413452,0.77463698387146,4.572752952575684],
[2.368537664413452,0.77463698387146,4.572752952575684],[2.368537664413452,1.57462477684021,5.972777366638184],[2.247932195663452,1.57462477684021,5.977782249450684],
[2.368537664413452,0.77463698387146,4.572752952575684],[2.247932195663452,1.57462477684021,5.977782249450684],[2.247932195663452,0.77463698387146,4.577757835388184],
[2.247932195663452,0.77463698387146,4.577757835388184],[2.247932195663452,1.57462477684021,5.977782249450684],[2.138068914413452,1.57462477684021,5.979491233825684],
[2.247932195663452,0.77463698387146,4.577757835388184],[2.138068914413452,1.57462477684021,5.979491233825684],[2.138068914413452,0.77463698387146,4.579466819763184],
[3.840705633163452,5.774636745452881,5.745726585388184],[3.841193914413452,6.574624538421631,4.345580101013184],[3.733283758163452,6.574624538421631,4.373778343200684],
[3.840705633163452,5.774636745452881,5.745726585388184],[3.733283758163452,6.574624538421631,4.373778343200684],[3.733039617538452,5.774636745452881,5.773924827575684],
[3.733039617538452,5.774636745452881,5.773924827575684],[3.733283758163452,6.574624538421631,4.373778343200684],[3.614631414413452,6.574624538421631,4.401610374450684],
[3.733039617538452,5.774636745452881,5.773924827575684],[3.614631414413452,6.574624538421631,4.401610374450684],[3.614143133163452,5.774636745452881,5.801634788513184],
[3.614143133163452,5.774636745452881,5.801634788513184],[3.614631414413452,6.574624538421631,4.401610374450684],[3.486457586288452,6.574624538421631,4.428587913513184],
[3.614143133163452,5.774636745452881,5.801634788513184],[3.486457586288452,6.574624538421631,4.428587913513184],[3.486213445663452,5.774636745452881,5.828612327575684],
[3.486213445663452,5.774636745452881,5.828612327575684],[3.486457586288452,6.574624538421631,4.428587913513184],[3.351203680038452,6.574624538421631,4.454344749450684],
[3.486213445663452,5.774636745452881,5.828612327575684],[3.351203680038452,6.574624538421631,4.454344749450684],[3.350959539413452,5.774636745452881,5.854369163513184],
[3.350959539413452,5.774636745452881,5.854369163513184],[3.351203680038452,6.574624538421631,4.454344749450684],[3.210334539413452,6.574624538421631,4.478514671325684],
[3.350959539413452,5.774636745452881,5.854369163513184],[3.210334539413452,6.574624538421631,4.478514671325684],[3.210090398788452,5.774636745452881,5.878539085388184],
[3.210090398788452,5.774636745452881,5.878539085388184],[3.210334539413452,6.574624538421631,4.478514671325684],[3.066047430038452,6.574624538421631,4.500731468200684],
[3.210090398788452,5.774636745452881,5.878539085388184],[3.066047430038452,6.574624538421631,4.500731468200684],[3.066047430038452,5.774636745452881,5.900755882263184],
[3.066047430038452,5.774636745452881,5.900755882263184],[3.066047430038452,6.574624538421631,4.500731468200684],[2.920783758163452,6.574624538421631,4.520628929138184],
[3.066047430038452,5.774636745452881,5.900755882263184],[2.920783758163452,6.574624538421631,4.520628929138184],[2.920539617538452,5.774636745452881,5.920653343200684],
[2.920539617538452,5.774636745452881,5.920653343200684],[2.920783758163452,6.574624538421631,4.520628929138184],[2.776252508163452,6.574624538421631,4.538084983825684],
[2.920539617538452,5.774636745452881,5.920653343200684],[2.776252508163452,6.574624538421631,4.538084983825684],[2.776008367538452,5.774636745452881,5.938109397888184],
[2.776008367538452,5.774636745452881,5.938109397888184],[2.776252508163452,6.574624538421631,4.538084983825684],[2.634650945663452,6.574624538421631,4.552733421325684],
[2.776008367538452,5.774636745452881,5.938109397888184],[2.634650945663452,6.574624538421631,4.552733421325684],[2.634406805038452,5.774636745452881,5.952757835388184],
[2.634406805038452,5.774636745452881,5.952757835388184],[2.634650945663452,6.574624538421631,4.552733421325684],[2.497932195663452,6.574624538421631,4.564330101013184],
[2.634406805038452,5.774636745452881,5.952757835388184],[2.497932195663452,6.574624538421631,4.564330101013184],[2.497932195663452,5.774636745452881,5.964354515075684],
[2.497932195663452,5.774636745452881,5.964354515075684],[2.497932195663452,6.574624538421631,4.564330101013184],[2.368537664413452,6.574624538421631,4.572752952575684],
[2.497932195663452,5.774636745452881,5.964354515075684],[2.368537664413452,6.574624538421631,4.572752952575684],[2.368537664413452,5.774636745452881,5.972777366638184],
[2.368537664413452,5.774636745452881,5.972777366638184],[2.368537664413452,6.574624538421631,4.572752952575684],[2.247932195663452,6.574624538421631,4.577757835388184],
[2.368537664413452,5.774636745452881,5.972777366638184],[2.247932195663452,6.574624538421631,4.577757835388184],[2.247932195663452,5.774636745452881,5.977782249450684],
[2.247932195663452,5.774636745452881,5.977782249450684],[2.247932195663452,6.574624538421631,4.577757835388184],[2.138068914413452,6.574624538421631,4.579466819763184],
[2.247932195663452,5.774636745452881,5.977782249450684],[2.138068914413452,6.574624538421631,4.579466819763184],[2.138068914413452,5.774636745452881,5.979491233825684],
[3.840705633163452,1.57462477684021,5.745726585388184],[3.839973211288452,2.9746339321136475,6.545897483825684],[3.732307195663452,2.9746339321136475,6.574095726013184],
[3.840705633163452,1.57462477684021,5.745726585388184],[3.732307195663452,2.9746339321136475,6.574095726013184],[3.733039617538452,1.57462477684021,5.773924827575684],
[3.733039617538452,1.57462477684021,5.773924827575684],[3.732307195663452,2.9746339321136475,6.574095726013184],[3.613654851913452,2.9746339321136475,6.601805686950684],
[3.733039617538452,1.57462477684021,5.773924827575684],[3.613654851913452,2.9746339321136475,6.601805686950684],[3.614143133163452,1.57462477684021,5.801634788513184],
[3.614143133163452,1.57462477684021,5.801634788513184],[3.613654851913452,2.9746339321136475,6.601805686950684],[3.485725164413452,2.9746339321136475,6.628783226013184],
[3.614143133163452,1.57462477684021,5.801634788513184],[3.485725164413452,2.9746339321136475,6.628783226013184],[3.486213445663452,1.57462477684021,5.828612327575684],
[3.486213445663452,1.57462477684021,5.828612327575684],[3.485725164413452,2.9746339321136475,6.628783226013184],[3.350471258163452,2.9746339321136475,6.654417991638184],
[3.486213445663452,1.57462477684021,5.828612327575684],[3.350471258163452,2.9746339321136475,6.654417991638184],[3.350959539413452,1.57462477684021,5.854369163513184],
[3.350959539413452,1.57462477684021,5.854369163513184],[3.350471258163452,2.9746339321136475,6.654417991638184],[3.209846258163452,2.9746339321136475,6.678587913513184],
[3.350959539413452,1.57462477684021,5.854369163513184],[3.209846258163452,2.9746339321136475,6.678587913513184],[3.210090398788452,1.57462477684021,5.878539085388184],
[3.210090398788452,1.57462477684021,5.878539085388184],[3.209846258163452,2.9746339321136475,6.678587913513184],[3.065803289413452,2.9746339321136475,6.700804710388184],
[3.210090398788452,1.57462477684021,5.878539085388184],[3.065803289413452,2.9746339321136475,6.700804710388184],[3.066047430038452,1.57462477684021,5.900755882263184],
[3.066047430038452,1.57462477684021,5.900755882263184],[3.065803289413452,2.9746339321136475,6.700804710388184],[2.920539617538452,2.9746339321136475,6.720702171325684],
[3.066047430038452,1.57462477684021,5.900755882263184],[2.920539617538452,2.9746339321136475,6.720702171325684],[2.920539617538452,1.57462477684021,5.920653343200684],
[2.920539617538452,1.57462477684021,5.920653343200684],[2.920539617538452,2.9746339321136475,6.720702171325684],[2.776008367538452,2.9746339321136475,6.738158226013184],
[2.920539617538452,1.57462477684021,5.920653343200684],[2.776008367538452,2.9746339321136475,6.738158226013184],[2.776008367538452,1.57462477684021,5.938109397888184],
[2.776008367538452,1.57462477684021,5.938109397888184],[2.776008367538452,2.9746339321136475,6.738158226013184],[2.634406805038452,2.9746339321136475,6.752806663513184],
[2.776008367538452,1.57462477684021,5.938109397888184],[2.634406805038452,2.9746339321136475,6.752806663513184],[2.634406805038452,1.57462477684021,5.952757835388184],
[2.634406805038452,1.57462477684021,5.952757835388184],[2.634406805038452,2.9746339321136475,6.752806663513184],[2.497932195663452,2.9746339321136475,6.764281272888184],
[2.634406805038452,1.57462477684021,5.952757835388184],[2.497932195663452,2.9746339321136475,6.764281272888184],[2.497932195663452,1.57462477684021,5.964354515075684],
[2.497932195663452,1.57462477684021,5.964354515075684],[2.497932195663452,2.9746339321136475,6.764281272888184],[2.368537664413452,2.9746339321136475,6.772704124450684],
[2.497932195663452,1.57462477684021,5.964354515075684],[2.368537664413452,2.9746339321136475,6.772704124450684],[2.368537664413452,1.57462477684021,5.972777366638184],
[2.368537664413452,1.57462477684021,5.972777366638184],[2.368537664413452,2.9746339321136475,6.772704124450684],[2.247932195663452,2.9746339321136475,6.777831077575684],
[2.368537664413452,1.57462477684021,5.972777366638184],[2.247932195663452,2.9746339321136475,6.777831077575684],[2.247932195663452,1.57462477684021,5.977782249450684],
[2.247932195663452,1.57462477684021,5.977782249450684],[2.247932195663452,2.9746339321136475,6.777831077575684],[2.138068914413452,2.9746339321136475,6.779540061950684],
[2.247932195663452,1.57462477684021,5.977782249450684],[2.138068914413452,2.9746339321136475,6.779540061950684],[2.138068914413452,1.57462477684021,5.979491233825684],
[1.9989088773727417,2.9746339321136475,6.779540061950684],[1.9989088773727417,1.57462477684021,5.979491233825684],[2.138068914413452,1.57462477684021,5.979491233825684],
[1.9989088773727417,2.9746339321136475,6.779540061950684],[2.138068914413452,1.57462477684021,5.979491233825684],[2.138068914413452,2.9746339321136475,6.779540061950684],
[10.153695106506348,5.774636745452881,29.5191650390625],[9.843636512756348,5.774636745452881,29.2803955078125],[6.781380653381348,6.574609279632568,28.179443359375],
[9.843636512756348,5.774636745452881,29.2803955078125],[9.504281044006348,5.774636745452881,29.0433349609375],[6.781380653381348,6.574609279632568,28.179443359375],
[9.504281044006348,5.774636745452881,29.0433349609375],[9.137581825256348,5.774636745452881,28.81005859375],[6.781380653381348,6.574609279632568,28.179443359375],
[9.137581825256348,5.774636745452881,28.81005859375],[8.746956825256348,5.774636745452881,28.5821533203125],[6.781380653381348,6.574609279632568,28.179443359375],
[8.746956825256348,5.774636745452881,28.5821533203125],[8.334847450256348,5.774636745452881,28.361328125],[6.781380653381348,6.574609279632568,28.179443359375],
[8.334847450256348,5.774636745452881,28.361328125],[7.904671669006348,5.774636745452881,28.1492919921875],[6.781380653381348,6.574609279632568,28.179443359375],
[7.904671669006348,5.774636745452881,28.1492919921875],[7.459847450256348,5.774636745452881,27.94775390625],[6.781380653381348,6.574609279632568,28.179443359375],
[7.459847450256348,5.774636745452881,27.94775390625],[7.003304481506348,5.774636745452881,27.7581787109375],[6.781380653381348,6.574609279632568,28.179443359375],
[7.003304481506348,5.774636745452881,27.7581787109375],[6.538949012756348,5.774636745452881,27.5819091796875],[6.781380653381348,6.574609279632568,28.179443359375],
[6.538949012756348,5.774636745452881,27.5819091796875],[6.069954872131348,5.774636745452881,27.42041015625],[6.781380653381348,6.574609279632568,28.179443359375],
[6.069954872131348,5.774636745452881,27.42041015625],[5.600228309631348,5.774636745452881,27.2750244140625],[6.781380653381348,6.574609279632568,28.179443359375],
[5.600228309631348,5.774636745452881,27.2750244140625],[5.133187294006348,5.774636745452881,27.1466064453125],[6.781380653381348,6.574609279632568,28.179443359375],
[5.133187294006348,5.774636745452881,27.1466064453125],[4.672249794006348,5.774636745452881,27.0362548828125],[6.781380653381348,6.574609279632568,28.179443359375],
[4.672249794006348,5.774636745452881,27.0362548828125],[4.221077919006348,5.774636745452881,26.9447021484375],[6.781380653381348,6.574609279632568,28.179443359375],
[4.221077919006348,5.774636745452881,26.9447021484375],[3.783332586288452,5.774636745452881,26.8729248046875],[6.781380653381348,6.574609279632568,28.179443359375],
[3.783332586288452,5.774636745452881,26.8729248046875],[3.361945867538452,5.774636745452881,26.8211669921875],[6.781380653381348,6.574609279632568,28.179443359375],
[3.361945867538452,5.774636745452881,26.8211669921875],[2.960090398788452,5.774636745452881,26.7899169921875],[6.781380653381348,6.574609279632568,28.179443359375],
[2.960090398788452,5.774636745452881,26.7899169921875],[2.581184148788452,5.774636745452881,26.779541015625],[6.781380653381348,6.574609279632568,28.179443359375],
[2.581184148788452,1.57462477684021,26.779541015625],[2.960090398788452,1.57462477684021,26.7899169921875],[6.781380653381348,0.7746522426605225,28.179443359375],
[2.960090398788452,1.57462477684021,26.7899169921875],[3.361945867538452,1.57462477684021,26.8211669921875],[6.781380653381348,0.7746522426605225,28.179443359375],
[3.361945867538452,1.57462477684021,26.8211669921875],[3.783332586288452,1.57462477684021,26.8729248046875],[6.781380653381348,0.7746522426605225,28.179443359375],
[3.783332586288452,1.57462477684021,26.8729248046875],[4.221077919006348,1.57462477684021,26.9447021484375],[6.781380653381348,0.7746522426605225,28.179443359375],
[4.221077919006348,1.57462477684021,26.9447021484375],[4.672249794006348,1.57462477684021,27.0362548828125],[6.781380653381348,0.7746522426605225,28.179443359375],
[4.672249794006348,1.57462477684021,27.0362548828125],[5.133187294006348,1.57462477684021,27.1466064453125],[6.781380653381348,0.7746522426605225,28.179443359375],
[5.133187294006348,1.57462477684021,27.1466064453125],[5.600228309631348,1.57462477684021,27.2750244140625],[6.781380653381348,0.7746522426605225,28.179443359375],
[5.600228309631348,1.57462477684021,27.2750244140625],[6.069954872131348,1.57462477684021,27.42041015625],[6.781380653381348,0.7746522426605225,28.179443359375],
[6.069954872131348,1.57462477684021,27.42041015625],[6.538949012756348,1.57462477684021,27.5819091796875],[6.781380653381348,0.7746522426605225,28.179443359375],
[6.538949012756348,1.57462477684021,27.5819091796875],[7.003304481506348,1.57462477684021,27.7581787109375],[6.781380653381348,0.7746522426605225,28.179443359375],
[7.003304481506348,1.57462477684021,27.7581787109375],[7.459847450256348,1.57462477684021,27.94775390625],[6.781380653381348,0.7746522426605225,28.179443359375],
[7.459847450256348,1.57462477684021,27.94775390625],[7.904671669006348,1.57462477684021,28.1492919921875],[6.781380653381348,0.7746522426605225,28.179443359375],
[7.904671669006348,1.57462477684021,28.1492919921875],[8.334847450256348,1.57462477684021,28.361328125],[6.781380653381348,0.7746522426605225,28.179443359375],
[8.334847450256348,1.57462477684021,28.361328125],[8.746956825256348,1.57462477684021,28.5821533203125],[6.781380653381348,0.7746522426605225,28.179443359375],
[8.746956825256348,1.57462477684021,28.5821533203125],[9.137581825256348,1.57462477684021,28.81005859375],[6.781380653381348,0.7746522426605225,28.179443359375],
[9.137581825256348,1.57462477684021,28.81005859375],[9.504281044006348,1.57462477684021,29.0433349609375],[6.781380653381348,0.7746522426605225,28.179443359375],
[9.504281044006348,1.57462477684021,29.0433349609375],[9.843636512756348,1.57462477684021,29.2803955078125],[6.781380653381348,0.7746522426605225,28.179443359375],
[9.843636512756348,1.57462477684021,29.2803955078125],[10.153695106506348,1.57462477684021,29.5191650390625],[6.781380653381348,0.7746522426605225,28.179443359375],
[2.581184148788452,4.374627590179443,25.9794921875],[2.581184148788452,5.774636745452881,26.779541015625],[2.960090398788452,5.774636745452881,26.7899169921875],
[2.581184148788452,4.374627590179443,25.9794921875],[2.960090398788452,5.774636745452881,26.7899169921875],[2.960090398788452,4.374627590179443,25.989990234375],
[2.960090398788452,4.374627590179443,25.989990234375],[2.960090398788452,5.774636745452881,26.7899169921875],[3.361945867538452,5.774636745452881,26.8211669921875],
[2.960090398788452,4.374627590179443,25.989990234375],[3.361945867538452,5.774636745452881,26.8211669921875],[3.361701726913452,4.374627590179443,26.0211181640625],
[3.361701726913452,4.374627590179443,26.0211181640625],[3.361945867538452,5.774636745452881,26.8211669921875],[3.783332586288452,5.774636745452881,26.8729248046875],
[3.361701726913452,4.374627590179443,26.0211181640625],[3.783332586288452,5.774636745452881,26.8729248046875],[3.783088445663452,4.374627590179443,26.07275390625],
[3.783088445663452,4.374627590179443,26.07275390625],[3.783332586288452,5.774636745452881,26.8729248046875],[4.221077919006348,5.774636745452881,26.9447021484375],
[3.783088445663452,4.374627590179443,26.07275390625],[4.221077919006348,5.774636745452881,26.9447021484375],[4.221077919006348,4.374627590179443,26.1446533203125],
[4.221077919006348,4.374627590179443,26.1446533203125],[4.221077919006348,5.774636745452881,26.9447021484375],[4.672249794006348,5.774636745452881,27.0362548828125],
[4.221077919006348,4.374627590179443,26.1446533203125],[4.672249794006348,5.774636745452881,27.0362548828125],[4.672005653381348,4.374627590179443,26.2359619140625],
[4.672005653381348,4.374627590179443,26.2359619140625],[4.672249794006348,5.774636745452881,27.0362548828125],[5.133187294006348,5.774636745452881,27.1466064453125],
[4.672005653381348,4.374627590179443,26.2359619140625],[5.133187294006348,5.774636745452881,27.1466064453125],[5.132699012756348,4.374627590179443,26.3463134765625],
[5.132699012756348,4.374627590179443,26.3463134765625],[5.133187294006348,5.774636745452881,27.1466064453125],[5.600228309631348,5.774636745452881,27.2750244140625],
[5.132699012756348,4.374627590179443,26.3463134765625],[5.600228309631348,5.774636745452881,27.2750244140625],[5.599740028381348,4.374627590179443,26.474609375],
[5.599740028381348,4.374627590179443,26.474609375],[5.600228309631348,5.774636745452881,27.2750244140625],[6.069954872131348,5.774636745452881,27.42041015625],
[5.599740028381348,4.374627590179443,26.474609375],[6.069954872131348,5.774636745452881,27.42041015625],[6.069466590881348,4.374627590179443,26.6199951171875],
[6.069466590881348,4.374627590179443,26.6199951171875],[6.069954872131348,5.774636745452881,27.42041015625],[6.538949012756348,5.774636745452881,27.5819091796875],
[6.069466590881348,4.374627590179443,26.6199951171875],[6.538949012756348,5.774636745452881,27.5819091796875],[6.538216590881348,4.374627590179443,26.7813720703125],
[6.538216590881348,4.374627590179443,26.7813720703125],[6.538949012756348,5.774636745452881,27.5819091796875],[7.003304481506348,5.774636745452881,27.7581787109375],
[6.538216590881348,4.374627590179443,26.7813720703125],[7.003304481506348,5.774636745452881,27.7581787109375],[7.002572059631348,4.374627590179443,26.9573974609375],
[7.002572059631348,4.374627590179443,26.9573974609375],[7.003304481506348,5.774636745452881,27.7581787109375],[7.459847450256348,5.774636745452881,27.94775390625],
[7.002572059631348,4.374627590179443,26.9573974609375],[7.459847450256348,5.774636745452881,27.94775390625],[7.458870887756348,4.374627590179443,27.14697265625],
[7.458870887756348,4.374627590179443,27.14697265625],[7.459847450256348,5.774636745452881,27.94775390625],[7.904671669006348,5.774636745452881,28.1492919921875],
[7.458870887756348,4.374627590179443,27.14697265625],[7.904671669006348,5.774636745452881,28.1492919921875],[7.903695106506348,4.374627590179443,27.348388671875],
[7.903695106506348,4.374627590179443,27.348388671875],[7.904671669006348,5.774636745452881,28.1492919921875],[8.334847450256348,5.774636745452881,28.361328125],
[7.903695106506348,4.374627590179443,27.348388671875],[8.334847450256348,5.774636745452881,28.361328125],[8.333626747131348,4.374627590179443,27.5601806640625],
[8.333626747131348,4.374627590179443,27.5601806640625],[8.334847450256348,5.774636745452881,28.361328125],[8.746956825256348,5.774636745452881,28.5821533203125],
[8.333626747131348,4.374627590179443,27.5601806640625],[8.746956825256348,5.774636745452881,28.5821533203125],[8.745247840881348,4.374627590179443,27.7808837890625],
[8.745247840881348,4.374627590179443,27.7808837890625],[8.746956825256348,5.774636745452881,28.5821533203125],[9.137581825256348,5.774636745452881,28.81005859375],
[8.745247840881348,4.374627590179443,27.7808837890625],[9.137581825256348,5.774636745452881,28.81005859375],[9.135872840881348,4.374627590179443,28.0086669921875],
[9.135872840881348,4.374627590179443,28.0086669921875],[9.137581825256348,5.774636745452881,28.81005859375],[9.504281044006348,5.774636745452881,29.0433349609375],
[9.135872840881348,4.374627590179443,28.0086669921875],[9.504281044006348,5.774636745452881,29.0433349609375],[9.502327919006348,4.374627590179443,28.2418212890625],
[9.502327919006348,4.374627590179443,28.2418212890625],[9.504281044006348,5.774636745452881,29.0433349609375],[9.843636512756348,5.774636745452881,29.2803955078125],
[9.502327919006348,4.374627590179443,28.2418212890625],[9.843636512756348,5.774636745452881,29.2803955078125],[9.841439247131348,4.374627590179443,28.478515625],
[9.841439247131348,4.374627590179443,28.478515625],[9.843636512756348,5.774636745452881,29.2803955078125],[10.153695106506348,5.774636745452881,29.5191650390625],
[9.841439247131348,4.374627590179443,28.478515625],[10.153695106506348,5.774636745452881,29.5191650390625],[10.151253700256348,4.374627590179443,28.7171630859375],
[2.581184148788452,1.57462477684021,26.779541015625],[2.581184148788452,2.9746339321136475,25.9794921875],[2.960090398788452,2.9746339321136475,25.989990234375],
[2.581184148788452,1.57462477684021,26.779541015625],[2.960090398788452,2.9746339321136475,25.989990234375],[2.960090398788452,1.57462477684021,26.7899169921875],
[2.960090398788452,1.57462477684021,26.7899169921875],[2.960090398788452,2.9746339321136475,25.989990234375],[3.361701726913452,2.9746339321136475,26.0211181640625],
[2.960090398788452,1.57462477684021,26.7899169921875],[3.361701726913452,2.9746339321136475,26.0211181640625],[3.361945867538452,1.57462477684021,26.8211669921875],
[3.361945867538452,1.57462477684021,26.8211669921875],[3.361701726913452,2.9746339321136475,26.0211181640625],[3.783088445663452,2.9746339321136475,26.07275390625],
[3.361945867538452,1.57462477684021,26.8211669921875],[3.783088445663452,2.9746339321136475,26.07275390625],[3.783332586288452,1.57462477684021,26.8729248046875],
[3.783332586288452,1.57462477684021,26.8729248046875],[3.783088445663452,2.9746339321136475,26.07275390625],[4.221077919006348,2.9746339321136475,26.1446533203125],
[3.783332586288452,1.57462477684021,26.8729248046875],[4.221077919006348,2.9746339321136475,26.1446533203125],[4.221077919006348,1.57462477684021,26.9447021484375],
[4.221077919006348,1.57462477684021,26.9447021484375],[4.221077919006348,2.9746339321136475,26.1446533203125],[4.672005653381348,2.9746339321136475,26.2359619140625],
[4.221077919006348,1.57462477684021,26.9447021484375],[4.672005653381348,2.9746339321136475,26.2359619140625],[4.672249794006348,1.57462477684021,27.0362548828125],
[4.672249794006348,1.57462477684021,27.0362548828125],[4.672005653381348,2.9746339321136475,26.2359619140625],[5.132699012756348,2.9746339321136475,26.3463134765625],
[4.672249794006348,1.57462477684021,27.0362548828125],[5.132699012756348,2.9746339321136475,26.3463134765625],[5.133187294006348,1.57462477684021,27.1466064453125],
[5.133187294006348,1.57462477684021,27.1466064453125],[5.132699012756348,2.9746339321136475,26.3463134765625],[5.599740028381348,2.9746339321136475,26.474609375],
[5.133187294006348,1.57462477684021,27.1466064453125],[5.599740028381348,2.9746339321136475,26.474609375],[5.600228309631348,1.57462477684021,27.2750244140625],
[5.600228309631348,1.57462477684021,27.2750244140625],[5.599740028381348,2.9746339321136475,26.474609375],[6.069466590881348,2.9746339321136475,26.6199951171875],
[5.600228309631348,1.57462477684021,27.2750244140625],[6.069466590881348,2.9746339321136475,26.6199951171875],[6.069954872131348,1.57462477684021,27.42041015625],
[6.069954872131348,1.57462477684021,27.42041015625],[6.069466590881348,2.9746339321136475,26.6199951171875],[6.538216590881348,2.9746339321136475,26.7813720703125],
[6.069954872131348,1.57462477684021,27.42041015625],[6.538216590881348,2.9746339321136475,26.7813720703125],[6.538949012756348,1.57462477684021,27.5819091796875],
[6.538949012756348,1.57462477684021,27.5819091796875],[6.538216590881348,2.9746339321136475,26.7813720703125],[7.002572059631348,2.9746339321136475,26.9573974609375],
[6.538949012756348,1.57462477684021,27.5819091796875],[7.002572059631348,2.9746339321136475,26.9573974609375],[7.003304481506348,1.57462477684021,27.7581787109375],
[7.003304481506348,1.57462477684021,27.7581787109375],[7.002572059631348,2.9746339321136475,26.9573974609375],[7.458870887756348,2.9746339321136475,27.14697265625],
[7.003304481506348,1.57462477684021,27.7581787109375],[7.458870887756348,2.9746339321136475,27.14697265625],[7.459847450256348,1.57462477684021,27.94775390625],
[7.459847450256348,1.57462477684021,27.94775390625],[7.458870887756348,2.9746339321136475,27.14697265625],[7.903695106506348,2.9746339321136475,27.348388671875],
[7.459847450256348,1.57462477684021,27.94775390625],[7.903695106506348,2.9746339321136475,27.348388671875],[7.904671669006348,1.57462477684021,28.1492919921875],
[7.904671669006348,1.57462477684021,28.1492919921875],[7.903695106506348,2.9746339321136475,27.348388671875],[8.333626747131348,2.9746339321136475,27.5601806640625],
[7.904671669006348,1.57462477684021,28.1492919921875],[8.333626747131348,2.9746339321136475,27.5601806640625],[8.334847450256348,1.57462477684021,28.361328125],
[8.334847450256348,1.57462477684021,28.361328125],[8.333626747131348,2.9746339321136475,27.5601806640625],[8.745247840881348,2.9746339321136475,27.7808837890625],
[8.334847450256348,1.57462477684021,28.361328125],[8.745247840881348,2.9746339321136475,27.7808837890625],[8.746956825256348,1.57462477684021,28.5821533203125],
[8.746956825256348,1.57462477684021,28.5821533203125],[8.745247840881348,2.9746339321136475,27.7808837890625],[9.135872840881348,2.9746339321136475,28.0086669921875],
[8.746956825256348,1.57462477684021,28.5821533203125],[9.135872840881348,2.9746339321136475,28.0086669921875],[9.137581825256348,1.57462477684021,28.81005859375],
[9.137581825256348,1.57462477684021,28.81005859375],[9.135872840881348,2.9746339321136475,28.0086669921875],[9.502327919006348,2.9746339321136475,28.2418212890625],
[9.137581825256348,1.57462477684021,28.81005859375],[9.502327919006348,2.9746339321136475,28.2418212890625],[9.504281044006348,1.57462477684021,29.0433349609375],
[9.504281044006348,1.57462477684021,29.0433349609375],[9.502327919006348,2.9746339321136475,28.2418212890625],[9.841439247131348,2.9746339321136475,28.478515625],
[9.504281044006348,1.57462477684021,29.0433349609375],[9.841439247131348,2.9746339321136475,28.478515625],[9.843636512756348,1.57462477684021,29.2803955078125],
[9.843636512756348,1.57462477684021,29.2803955078125],[9.841439247131348,2.9746339321136475,28.478515625],[10.151253700256348,2.9746339321136475,28.7171630859375],
[9.843636512756348,1.57462477684021,29.2803955078125],[10.151253700256348,2.9746339321136475,28.7171630859375],[10.153695106506348,1.57462477684021,29.5191650390625],
[2.581184148788452,2.9746339321136475,25.9794921875],[2.581184148788452,4.374627590179443,25.9794921875],[2.960090398788452,4.374627590179443,25.989990234375],
[2.581184148788452,2.9746339321136475,25.9794921875],[2.960090398788452,4.374627590179443,25.989990234375],[2.960090398788452,2.9746339321136475,25.989990234375],
[2.960090398788452,2.9746339321136475,25.989990234375],[2.960090398788452,4.374627590179443,25.989990234375],[3.361701726913452,4.374627590179443,26.0211181640625],
[2.960090398788452,2.9746339321136475,25.989990234375],[3.361701726913452,4.374627590179443,26.0211181640625],[3.361701726913452,2.9746339321136475,26.0211181640625],
[3.361701726913452,2.9746339321136475,26.0211181640625],[3.361701726913452,4.374627590179443,26.0211181640625],[3.783088445663452,4.374627590179443,26.07275390625],
[3.361701726913452,2.9746339321136475,26.0211181640625],[3.783088445663452,4.374627590179443,26.07275390625],[3.783088445663452,2.9746339321136475,26.07275390625],
[3.783088445663452,2.9746339321136475,26.07275390625],[3.783088445663452,4.374627590179443,26.07275390625],[4.221077919006348,4.374627590179443,26.1446533203125],
[3.783088445663452,2.9746339321136475,26.07275390625],[4.221077919006348,4.374627590179443,26.1446533203125],[4.221077919006348,2.9746339321136475,26.1446533203125],
[4.221077919006348,2.9746339321136475,26.1446533203125],[4.221077919006348,4.374627590179443,26.1446533203125],[4.672005653381348,4.374627590179443,26.2359619140625],
[4.221077919006348,2.9746339321136475,26.1446533203125],[4.672005653381348,4.374627590179443,26.2359619140625],[4.672005653381348,2.9746339321136475,26.2359619140625],
[4.672005653381348,2.9746339321136475,26.2359619140625],[4.672005653381348,4.374627590179443,26.2359619140625],[5.132699012756348,4.374627590179443,26.3463134765625],
[4.672005653381348,2.9746339321136475,26.2359619140625],[5.132699012756348,4.374627590179443,26.3463134765625],[5.132699012756348,2.9746339321136475,26.3463134765625],
[5.132699012756348,2.9746339321136475,26.3463134765625],[5.132699012756348,4.374627590179443,26.3463134765625],[5.599740028381348,4.374627590179443,26.474609375],
[5.132699012756348,2.9746339321136475,26.3463134765625],[5.599740028381348,4.374627590179443,26.474609375],[5.599740028381348,2.9746339321136475,26.474609375],
[5.599740028381348,2.9746339321136475,26.474609375],[5.599740028381348,4.374627590179443,26.474609375],[6.069466590881348,4.374627590179443,26.6199951171875],
[5.599740028381348,2.9746339321136475,26.474609375],[6.069466590881348,4.374627590179443,26.6199951171875],[6.069466590881348,2.9746339321136475,26.6199951171875],
[6.069466590881348,2.9746339321136475,26.6199951171875],[6.069466590881348,4.374627590179443,26.6199951171875],[6.538216590881348,4.374627590179443,26.7813720703125],
[6.069466590881348,2.9746339321136475,26.6199951171875],[6.538216590881348,4.374627590179443,26.7813720703125],[6.538216590881348,2.9746339321136475,26.7813720703125],
[6.538216590881348,2.9746339321136475,26.7813720703125],[6.538216590881348,4.374627590179443,26.7813720703125],[7.002572059631348,4.374627590179443,26.9573974609375],
[6.538216590881348,2.9746339321136475,26.7813720703125],[7.002572059631348,4.374627590179443,26.9573974609375],[7.002572059631348,2.9746339321136475,26.9573974609375],
[7.002572059631348,2.9746339321136475,26.9573974609375],[7.002572059631348,4.374627590179443,26.9573974609375],[7.458870887756348,4.374627590179443,27.14697265625],
[7.002572059631348,2.9746339321136475,26.9573974609375],[7.458870887756348,4.374627590179443,27.14697265625],[7.458870887756348,2.9746339321136475,27.14697265625],
[7.458870887756348,2.9746339321136475,27.14697265625],[7.458870887756348,4.374627590179443,27.14697265625],[7.903695106506348,4.374627590179443,27.348388671875],
[7.458870887756348,2.9746339321136475,27.14697265625],[7.903695106506348,4.374627590179443,27.348388671875],[7.903695106506348,2.9746339321136475,27.348388671875],
[7.903695106506348,2.9746339321136475,27.348388671875],[7.903695106506348,4.374627590179443,27.348388671875],[8.333626747131348,4.374627590179443,27.5601806640625],
[7.903695106506348,2.9746339321136475,27.348388671875],[8.333626747131348,4.374627590179443,27.5601806640625],[8.333626747131348,2.9746339321136475,27.5601806640625],
[8.333626747131348,2.9746339321136475,27.5601806640625],[8.333626747131348,4.374627590179443,27.5601806640625],[8.745247840881348,4.374627590179443,27.7808837890625],
[8.333626747131348,2.9746339321136475,27.5601806640625],[8.745247840881348,4.374627590179443,27.7808837890625],[8.745247840881348,2.9746339321136475,27.7808837890625],
[8.745247840881348,2.9746339321136475,27.7808837890625],[8.745247840881348,4.374627590179443,27.7808837890625],[9.135872840881348,4.374627590179443,28.0086669921875],
[8.745247840881348,2.9746339321136475,27.7808837890625],[9.135872840881348,4.374627590179443,28.0086669921875],[9.135872840881348,2.9746339321136475,28.0086669921875],
[9.135872840881348,2.9746339321136475,28.0086669921875],[9.135872840881348,4.374627590179443,28.0086669921875],[9.502327919006348,4.374627590179443,28.2418212890625],
[9.135872840881348,2.9746339321136475,28.0086669921875],[9.502327919006348,4.374627590179443,28.2418212890625],[9.502327919006348,2.9746339321136475,28.2418212890625],
[9.502327919006348,2.9746339321136475,28.2418212890625],[9.502327919006348,4.374627590179443,28.2418212890625],[9.841439247131348,4.374627590179443,28.478515625],
[9.502327919006348,2.9746339321136475,28.2418212890625],[9.841439247131348,4.374627590179443,28.478515625],[9.841439247131348,2.9746339321136475,28.478515625],
[9.841439247131348,2.9746339321136475,28.478515625],[9.841439247131348,4.374627590179443,28.478515625],[10.151253700256348,4.374627590179443,28.7171630859375],
[9.841439247131348,2.9746339321136475,28.478515625],[10.151253700256348,4.374627590179443,28.7171630859375],[10.151253700256348,2.9746339321136475,28.7171630859375],
[10.299447059631348,5.774636745452881,29.6375732421875],[10.153695106506348,5.774636745452881,29.5191650390625],[6.781380653381348,6.574609279632568,28.179443359375],
[6.781380653381348,6.574609279632568,28.179443359375],[11.705208778381348,6.574624538421631,32.1795654296875],[11.694954872131348,6.478204250335693,32.00244140625],
[11.694954872131348,6.478204250335693,32.00244140625],[11.664193153381348,6.383172512054443,31.811279296875],[11.613656044006348,6.290948390960693,31.60888671875],
[11.613656044006348,6.290948390960693,31.60888671875],[11.544075965881348,6.202844142913818,31.3980712890625],[11.456185340881348,6.120172023773193,31.18212890625],
[11.456185340881348,6.120172023773193,31.18212890625],[11.351693153381348,6.044137477874756,30.9639892578125],[11.231575965881348,5.975823879241943,30.7469482421875],
[11.231575965881348,5.975823879241943,30.7469482421875],[11.098031044006348,5.916238307952881,30.5340576171875],[10.952767372131348,5.866265773773193,30.32861328125],
[10.952767372131348,5.866265773773193,30.32861328125],[10.797982215881348,5.826623439788818,30.1334228515625],[10.635872840881348,5.797875881195068,29.9515380859375],
[10.635872840881348,5.797875881195068,29.9515380859375],[10.468880653381348,5.780465602874756,29.785400390625],[10.299447059631348,5.774636745452881,29.6375732421875],
[10.299447059631348,5.774636745452881,29.6375732421875],[6.781380653381348,6.574609279632568,28.179443359375],[11.694954872131348,6.478204250335693,32.00244140625],
[11.694954872131348,6.478204250335693,32.00244140625],[11.613656044006348,6.290948390960693,31.60888671875],[11.456185340881348,6.120172023773193,31.18212890625],
[11.456185340881348,6.120172023773193,31.18212890625],[11.231575965881348,5.975823879241943,30.7469482421875],[10.952767372131348,5.866265773773193,30.32861328125],
[10.952767372131348,5.866265773773193,30.32861328125],[10.635872840881348,5.797875881195068,29.9515380859375],[10.299447059631348,5.774636745452881,29.6375732421875],
[10.299447059631348,5.774636745452881,29.6375732421875],[11.694954872131348,6.478204250335693,32.00244140625],[11.456185340881348,6.120172023773193,31.18212890625],
[11.456185340881348,6.120172023773193,31.18212890625],[10.952767372131348,5.866265773773193,30.32861328125],[10.299447059631348,5.774636745452881,29.6375732421875],
[5.248909950256348,0.77463698387146,2.8045644760131836],[7.498909950256348,1.57462477684021,1.029541015625],[7.498909950256348,0.77463698387146,2.0670156478881836],
[9.499154090881348,4.374627590179443,1.32958984375],[7.498909950256348,5.774636745452881,1.029541015625],[7.498909950256348,6.574624538421631,2.0670156478881836],
[7.498909950256348,2.9746339321136475,0.2294912338256836],[7.498909950256348,1.57462477684021,1.029541015625],[5.225716590881348,3.03482985496521,2.8045644760131836],
[5.248909950256348,6.574624538421631,2.8045644760131836],[7.498909950256348,5.774636745452881,1.029541015625],[5.225716590881348,4.314568996429443,2.8045644760131836],
[9.498909950256348,2.9746339321136475,4.929564476013184],[7.498909950256348,0.77463698387146,3.8294668197631836],[7.498909950256348,0.77463698387146,2.0670156478881836],
[9.498909950256348,2.9746339321136475,4.929564476013184],[7.498909950256348,0.77463698387146,2.0670156478881836],[9.498909950256348,2.9746339321136475,1.32958984375],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,28.642780303955078],[1.0219019651412964,6.574620723724365,28.641040802001953],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,28.641040802001953],[1.0219019651412964,6.574620723724365,28.638229370117188],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,28.638229370117188],[1.0219019651412964,6.574620723724365,28.633840560913086],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,28.633840560913086],[1.0219019651412964,6.574620723724365,28.62702178955078],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,28.62702178955078],[1.0219019651412964,6.574620723724365,28.616390228271484],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,28.616390228271484],[1.0219019651412964,6.574620723724365,28.5993709564209],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,28.5993709564209],[1.0219019651412964,6.574620723724365,28.57093048095703],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,28.57093048095703],[1.0219019651412964,6.574620723724365,28.520309448242188],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,28.520309448242188],[1.0219019651412964,6.574620723724365,28.420989990234375],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,28.420989990234375],[1.0219019651412964,6.574620723724365,28.193531036376953],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,28.193531036376953],[1.0219019651412964,6.574620723724365,27.508390426635742],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,27.508390426635742],[1.0219019651412964,6.574620723724365,27.164161682128906],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,27.164161682128906],[1.0219019651412964,6.351510524749756,26.780921936035156],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.351510524749756,26.780921936035156],[1.0219019651412964,5.7746405601501465,25.787460327148438],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,5.7746405601501465,25.787460327148438],[1.0219019651412964,5.384181022644043,25.56821060180664],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,5.384181022644043,25.56821060180664],[1.0219019651412964,4.374630928039551,25],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,4.374630928039551,25],[1.0219019651412964,3.9841809272766113,25],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,3.9841809272766113,25],[1.0219019651412964,2.974630832672119,25],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,2.974630832672119,25],[1.0219019651412964,2.5841808319091797,25.219249725341797],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,2.5841808319091797,25.219249725341797],[1.0219019651412964,1.5746209621429443,25.787460327148438],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,1.5746209621429443,25.787460327148438],[1.0219019651412964,1.351510763168335,26.170700073242188],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,1.351510763168335,26.170700073242188],[1.0219019651412964,0.7746407985687256,27.164161682128906],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,27.164161682128906],[1.0219019651412964,0.7746407985687256,27.212270736694336],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,27.212270736694336],[1.0219019651412964,0.7746407985687256,27.386520385742188],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,27.386520385742188],[1.0219019651412964,0.7746407985687256,27.551090240478516],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,27.551090240478516],[1.0219019651412964,0.7746407985687256,27.699260711669922],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,27.699260711669922],[1.0219019651412964,0.7746407985687256,27.827320098876953],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,27.827320098876953],[1.0219019651412964,0.7746407985687256,27.93334197998047],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,27.93334197998047],[1.0219019651412964,0.7746407985687256,28.017791748046875],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,28.017791748046875],[1.0219019651412964,0.7746407985687256,28.081871032714844],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,28.081871032714844],[1.0219019651412964,0.7746407985687256,28.127880096435547],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,28.127880096435547],[1.0219019651412964,0.7746407985687256,28.157930374145508],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,28.157930374145508],[1.0219019651412964,0.7746407985687256,28.174449920654297],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,28.174449920654297],[1.0219019651412964,0.7746407985687256,28.179561614990234],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,28.179561614990234],[1.0219019651412964,0.7746407985687256,28.642780303955078],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,28.642780303955078],[1.0219019651412964,0.7746407985687256,28.674970626831055],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,28.674970626831055],[1.0219019651412964,0.7746407985687256,29.11625099182129],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,29.11625099182129],[1.0219019651412964,0.7746407985687256,29.117990493774414],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,29.117990493774414],[1.0219019651412964,0.7746407985687256,29.120800018310547],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,29.120800018310547],[1.0219019651412964,0.7746407985687256,29.12519073486328],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,29.12519073486328],[1.0219019651412964,0.7746407985687256,29.13201141357422],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,29.13201141357422],[1.0219019651412964,0.7746407985687256,29.142641067504883],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,29.142641067504883],[1.0219019651412964,0.7746407985687256,29.15966033935547],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,29.15966033935547],[1.0219019651412964,0.7746407985687256,29.188100814819336],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,29.188100814819336],[1.0219019651412964,0.7746407985687256,29.238719940185547],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,29.238719940185547],[1.0219019651412964,0.7746407985687256,29.33803939819336],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,29.33803939819336],[1.0219019651412964,0.7746407985687256,29.565500259399414],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,29.565500259399414],[1.0219019651412964,0.7746407985687256,30.250640869140625],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,30.250640869140625],[1.0219019651412964,0.7746407985687256,30.594871520996094],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,30.594871520996094],[1.0219019651412964,0.997750997543335,30.978111267089844],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.997750997543335,30.978111267089844],[1.0219019651412964,1.5746209621429443,31.97157096862793],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,1.5746209621429443,31.97157096862793],[1.0219019651412964,1.9650808572769165,32.190818786621094],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,1.9650808572769165,32.190818786621094],[1.0219019651412964,2.974630832672119,32.759029388427734],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,2.974630832672119,32.759029388427734],[1.0219019651412964,3.3650808334350586,32.759029388427734],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,3.3650808334350586,32.759029388427734],[1.0219019651412964,4.374630928039551,32.759029388427734],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,4.374630928039551,32.759029388427734],[1.0219019651412964,4.76508092880249,32.53977966308594],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,4.76508092880249,32.53977966308594],[1.0219019651412964,5.7746405601501465,31.97157096862793],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,5.7746405601501465,31.97157096862793],[1.0219019651412964,5.997750759124756,31.588329315185547],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,5.997750759124756,31.588329315185547],[1.0219019651412964,6.574620723724365,30.594871520996094],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,30.594871520996094],[1.0219019651412964,6.574620723724365,30.54676055908203],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,30.54676055908203],[1.0219019651412964,6.574620723724365,30.37251091003418],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,30.37251091003418],[1.0219019651412964,6.574620723724365,30.20794105529785],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,30.20794105529785],[1.0219019651412964,6.574620723724365,30.059770584106445],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,30.059770584106445],[1.0219019651412964,6.574620723724365,29.931711196899414],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,29.931711196899414],[1.0219019651412964,6.574620723724365,29.82569122314453],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,29.82569122314453],[1.0219019651412964,6.574620723724365,29.741241455078125],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,29.741241455078125],[1.0219019651412964,6.574620723724365,29.677160263061523],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,29.677160263061523],[1.0219019651412964,6.574620723724365,29.63115119934082],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,29.63115119934082],[1.0219019651412964,6.574620723724365,29.60110092163086],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,29.60110092163086],[1.0219019651412964,6.574620723724365,29.584579467773438],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,29.584579467773438],[1.0219019651412964,6.574620723724365,29.579471588134766],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,29.579471588134766],[1.0219019651412964,6.574620723724365,29.11625099182129],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,4.116250991821289],[1.0219019651412964,0.7746407985687256,4.117990493774414],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,4.117990493774414],[1.0219019651412964,0.7746407985687256,4.120800971984863],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,4.120800971984863],[1.0219019651412964,0.7746407985687256,4.125190734863281],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,4.125190734863281],[1.0219019651412964,0.7746407985687256,4.132010459899902],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,4.132010459899902],[1.0219019651412964,0.7746407985687256,4.142641067504883],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,4.142641067504883],[1.0219019651412964,0.7746407985687256,4.159660339355469],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,4.159660339355469],[1.0219019651412964,0.7746407985687256,4.188100814819336],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,4.188100814819336],[1.0219019651412964,0.7746407985687256,4.238720893859863],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,4.238720893859863],[1.0219019651412964,0.7746407985687256,4.338040351867676],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,4.338040351867676],[1.0219019651412964,0.7746407985687256,4.565500259399414],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,4.565500259399414],[1.0219019651412964,0.7746407985687256,5.250640869140625],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,5.250640869140625],[1.0219019651412964,0.7746407985687256,5.594870567321777],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,5.594870567321777],[1.0219019651412964,0.997750997543335,5.978110313415527],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.997750997543335,5.978110313415527],[1.0219019651412964,1.5746209621429443,6.97157096862793],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,1.5746209621429443,6.97157096862793],[1.0219019651412964,1.9650808572769165,7.190820693969727],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,1.9650808572769165,7.190820693969727],[1.0219019651412964,2.974630832672119,7.759030342102051],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,2.974630832672119,7.759030342102051],[1.0219019651412964,3.3650808334350586,7.759030342102051],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,3.3650808334350586,7.759030342102051],[1.0219019651412964,4.374630928039551,7.759030342102051],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,4.374630928039551,7.759030342102051],[1.0219019651412964,4.76508092880249,7.539780616760254],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,4.76508092880249,7.539780616760254],[1.0219019651412964,5.7746405601501465,6.97157096862793],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,5.7746405601501465,6.97157096862793],[1.0219019651412964,5.997750759124756,6.588330268859863],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,5.997750759124756,6.588330268859863],[1.0219019651412964,6.574620723724365,5.594870567321777],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,5.594870567321777],[1.0219019651412964,6.574620723724365,5.546760559082031],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,5.546760559082031],[1.0219019651412964,6.574620723724365,5.37251091003418],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,5.37251091003418],[1.0219019651412964,6.574620723724365,5.207941055297852],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,5.207941055297852],[1.0219019651412964,6.574620723724365,5.059770584106445],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,5.059770584106445],[1.0219019651412964,6.574620723724365,4.931711196899414],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,4.931711196899414],[1.0219019651412964,6.574620723724365,4.825690269470215],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,4.825690269470215],[1.0219019651412964,6.574620723724365,4.741240501403809],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,4.741240501403809],[1.0219019651412964,6.574620723724365,4.677160263061523],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,4.677160263061523],[1.0219019651412964,6.574620723724365,4.63115119934082],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,4.63115119934082],[1.0219019651412964,6.574620723724365,4.601100921630859],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,4.601100921630859],[1.0219019651412964,6.574620723724365,4.584580421447754],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,4.584580421447754],[1.0219019651412964,6.574620723724365,4.579470634460449],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,4.579470634460449],[1.0219019651412964,6.574620723724365,4.116250991821289],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,4.116250991821289],[1.0219019651412964,6.574620723724365,4.0840606689453125],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,4.0840606689453125],[1.0219019651412964,6.574620723724365,3.642780303955078],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,3.642780303955078],[1.0219019651412964,6.574620723724365,3.641040802001953],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,3.641040802001953],[1.0219019651412964,6.574620723724365,3.638230323791504],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,3.638230323791504],[1.0219019651412964,6.574620723724365,3.633840560913086],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,3.633840560913086],[1.0219019651412964,6.574620723724365,3.627020835876465],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,3.627020835876465],[1.0219019651412964,6.574620723724365,3.616391181945801],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,3.616391181945801],[1.0219019651412964,6.574620723724365,3.5993709564208984],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,3.5993709564208984],[1.0219019651412964,6.574620723724365,3.5709304809570312],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,3.5709304809570312],[1.0219019651412964,6.574620723724365,3.520310401916504],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,3.520310401916504],[1.0219019651412964,6.574620723724365,3.4209909439086914],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,3.4209909439086914],[1.0219019651412964,6.574620723724365,3.193531036376953],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,3.193531036376953],[1.0219019651412964,6.574620723724365,2.508390426635742],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,2.508390426635742],[1.0219019651412964,6.574620723724365,2.16416072845459],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,2.16416072845459],[1.0219019651412964,6.351510524749756,1.7809209823608398],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.351510524749756,1.7809209823608398],[1.0219019651412964,5.7746405601501465,0.7874603271484375],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,5.7746405601501465,0.7874603271484375],[1.0219019651412964,5.384181022644043,0.5682106018066406],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,5.384181022644043,0.5682106018066406],[1.0219019651412964,4.374630928039551,-9.5367431640625e-7],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,4.374630928039551,-9.5367431640625e-7],[1.0219019651412964,3.9841809272766113,-9.5367431640625e-7],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,3.9841809272766113,-9.5367431640625e-7],[1.0219019651412964,2.974630832672119,-9.5367431640625e-7],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,2.974630832672119,-9.5367431640625e-7],[1.0219019651412964,2.5841808319091797,0.21924877166748047],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,2.5841808319091797,0.21924877166748047],[1.0219019651412964,1.5746209621429443,0.7874603271484375],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,1.5746209621429443,0.7874603271484375],[1.0219019651412964,1.351510763168335,1.1707000732421875],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,1.351510763168335,1.1707000732421875],[1.0219019651412964,0.7746407985687256,2.16416072845459],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,2.16416072845459],[1.0219019651412964,0.7746407985687256,2.212270736694336],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,2.212270736694336],[1.0219019651412964,0.7746407985687256,2.3865203857421875],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,2.3865203857421875],[1.0219019651412964,0.7746407985687256,2.551091194152832],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,2.551091194152832],[1.0219019651412964,0.7746407985687256,2.699260711669922],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,2.699260711669922],[1.0219019651412964,0.7746407985687256,2.8273210525512695],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,2.8273210525512695],[1.0219019651412964,0.7746407985687256,2.9333410263061523],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,2.9333410263061523],[1.0219019651412964,0.7746407985687256,3.0177907943725586],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,3.0177907943725586],[1.0219019651412964,0.7746407985687256,3.0818710327148438],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,3.0818710327148438],[1.0219019651412964,0.7746407985687256,3.1278810501098633],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,3.1278810501098633],[1.0219019651412964,0.7746407985687256,3.157930374145508],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,3.157930374145508],[1.0219019651412964,0.7746407985687256,3.1744508743286133],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,3.1744508743286133],[1.0219019651412964,0.7746407985687256,3.179560661315918],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,3.179560661315918],[1.0219019651412964,0.7746407985687256,3.642780303955078] ],
faces=[[0,1,2],[3,4,5],[6,7,8],
[9,10,11],[12,13,14],[15,16,17],
[18,19,20],[21,22,23],[24,25,26],
[27,28,29],[30,31,32],[33,34,35],
[36,37,38],[39,40,41],[42,43,44],
[45,46,47],[48,49,50],[51,52,53],
[54,55,56],[57,58,59],[60,61,62],
[63,64,65],[66,67,68],[69,70,71],
[72,73,74],[75,76,77],[78,79,80],
[81,82,83],[84,85,86],[87,88,89],
[90,91,92],[93,94,95],[96,97,98],
[99,100,101],[102,103,104],[105,106,107],
[108,109,110],[111,112,113],[114,115,116],
[117,118,119],[120,121,122],[123,124,125],
[126,127,128],[129,130,131],[132,133,134],
[135,136,137],[138,139,140],[141,142,143],
[144,145,146],[147,148,149],[150,151,152],
[153,154,155],[156,157,158],[159,160,161],
[162,163,164],[165,166,167],[168,169,170],
[171,172,173],[174,175,176],[177,178,179],
[180,181,182],[183,184,185],[186,187,188],
[189,190,191],[192,193,194],[195,196,197],
[198,199,200],[201,202,203],[204,205,206],
[207,208,209],[210,211,212],[213,214,215],
[216,217,218],[219,220,221],[222,223,224],
[225,226,227],[228,229,230],[231,232,233],
[234,235,236],[237,238,239],[240,241,242],
[243,244,245],[246,247,248],[249,250,251],
[252,253,254],[255,256,257],[258,259,260],
[261,262,263],[264,265,266],[267,268,269],
[270,271,272],[273,274,275],[276,277,278],
[279,280,281],[282,283,284],[285,286,287],
[288,289,290],[291,292,293],[294,295,296],
[297,298,299],[300,301,302],[303,304,305],
[306,307,308],[309,310,311],[312,313,314],
[315,316,317],[318,319,320],[321,322,323],
[324,325,326],[327,328,329],[330,331,332],
[333,334,335],[336,337,338],[339,340,341],
[342,343,344],[345,346,347],[348,349,350],
[351,352,353],[354,355,356],[357,358,359],
[360,361,362],[363,364,365],[366,367,368],
[369,370,371],[372,373,374],[375,376,377],
[378,379,380],[381,382,383],[384,385,386],
[387,388,389],[390,391,392],[393,394,395],
[396,397,398],[399,400,401],[402,403,404],
[405,406,407],[408,409,410],[411,412,413],
[414,415,416],[417,418,419],[420,421,422],
[423,424,425],[426,427,428],[429,430,431],
[432,433,434],[435,436,437],[438,439,440],
[441,442,443],[444,445,446],[447,448,449],
[450,451,452],[453,454,455],[456,457,458],
[459,460,461],[462,463,464],[465,466,467],
[468,469,470],[471,472,473],[474,475,476],
[477,478,479],[480,481,482],[483,484,485],
[486,487,488],[489,490,491],[492,493,494],
[495,496,497],[498,499,500],[501,502,503],
[504,505,506],[507,508,509],[510,511,512],
[513,514,515],[516,517,518],[519,520,521],
[522,523,524],[525,526,527],[528,529,530],
[531,532,533],[534,535,536],[537,538,539],
[540,541,542],[543,544,545],[546,547,548],
[549,550,551],[552,553,554],[555,556,557],
[558,559,560],[561,562,563],[564,565,566],
[567,568,569],[570,571,572],[573,574,575],
[576,577,578],[579,580,581],[582,583,584],
[585,586,587],[588,589,590],[591,592,593],
[594,595,596],[597,598,599],[600,601,602],
[603,604,605],[606,607,608],[609,610,611],
[612,613,614],[615,616,617],[618,619,620],
[621,622,623],[624,625,626],[627,628,629],
[630,631,632],[633,634,635],[636,637,638],
[639,640,641],[642,643,644],[645,646,647],
[648,649,650],[651,652,653],[654,655,656],
[657,658,659],[660,661,662],[663,664,665],
[666,667,668],[669,670,671],[672,673,674],
[675,676,677],[678,679,680],[681,682,683],
[684,685,686],[687,688,689],[690,691,692],
[693,694,695],[696,697,698],[699,700,701],
[702,703,704],[705,706,707],[708,709,710],
[711,712,713],[714,715,716],[717,718,719],
[720,721,722],[723,724,725],[726,727,728],
[729,730,731],[732,733,734],[735,736,737],
[738,739,740],[741,742,743],[744,745,746],
[747,748,749],[750,751,752],[753,754,755],
[756,757,758],[759,760,761],[762,763,764],
[765,766,767],[768,769,770],[771,772,773],
[774,775,776],[777,778,779],[780,781,782],
[783,784,785],[786,787,788],[789,790,791],
[792,793,794],[795,796,797],[798,799,800],
[801,802,803],[804,805,806],[807,808,809],
[810,811,812],[813,814,815],[816,817,818],
[819,820,821],[822,823,824],[825,826,827],
[828,829,830],[831,832,833],[834,835,836],
[837,838,839],[840,841,842],[843,844,845],
[846,847,848],[849,850,851],[852,853,854],
[855,856,857],[858,859,860],[861,862,863],
[864,865,866],[867,868,869],[870,871,872],
[873,874,875],[876,877,878],[879,880,881],
[882,883,884],[885,886,887],[888,889,890],
[891,892,893],[894,895,896],[897,898,899],
[900,901,902],[903,904,905],[906,907,908],
[909,910,911],[912,913,914],[915,916,917],
[918,919,920],[921,922,923],[924,925,926],
[927,928,929],[930,931,932],[933,934,935],
[936,937,938],[939,940,941],[942,943,944],
[945,946,947],[948,949,950],[951,952,953],
[954,955,956],[957,958,959],[960,961,962],
[963,964,965],[966,967,968],[969,970,971],
[972,973,974],[975,976,977],[978,979,980],
[981,982,983],[984,985,986],[987,988,989],
[990,991,992],[993,994,995],[996,997,998],
[999,1000,1001],[1002,1003,1004],[1005,1006,1007],
[1008,1009,1010],[1011,1012,1013],[1014,1015,1016],
[1017,1018,1019],[1020,1021,1022],[1023,1024,1025],
[1026,1027,1028],[1029,1030,1031],[1032,1033,1034],
[1035,1036,1037],[1038,1039,1040],[1041,1042,1043],
[1044,1045,1046],[1047,1048,1049],[1050,1051,1052],
[1053,1054,1055],[1056,1057,1058],[1059,1060,1061],
[1062,1063,1064],[1065,1066,1067],[1068,1069,1070],
[1071,1072,1073],[1074,1075,1076],[1077,1078,1079],
[1080,1081,1082],[1083,1084,1085],[1086,1087,1088],
[1089,1090,1091],[1092,1093,1094],[1095,1096,1097],
[1098,1099,1100],[1101,1102,1103],[1104,1105,1106],
[1107,1108,1109],[1110,1111,1112],[1113,1114,1115],
[1116,1117,1118],[1119,1120,1121],[1122,1123,1124],
[1125,1126,1127],[1128,1129,1130],[1131,1132,1133],
[1134,1135,1136],[1137,1138,1139],[1140,1141,1142],
[1143,1144,1145],[1146,1147,1148],[1149,1150,1151],
[1152,1153,1154],[1155,1156,1157],[1158,1159,1160],
[1161,1162,1163],[1164,1165,1166],[1167,1168,1169],
[1170,1171,1172],[1173,1174,1175],[1176,1177,1178],
[1179,1180,1181],[1182,1183,1184],[1185,1186,1187],
[1188,1189,1190],[1191,1192,1193],[1194,1195,1196],
[1197,1198,1199],[1200,1201,1202],[1203,1204,1205],
[1206,1207,1208],[1209,1210,1211],[1212,1213,1214],
[1215,1216,1217],[1218,1219,1220],[1221,1222,1223],
[1224,1225,1226],[1227,1228,1229],[1230,1231,1232],
[1233,1234,1235],[1236,1237,1238],[1239,1240,1241],
[1242,1243,1244],[1245,1246,1247],[1248,1249,1250],
[1251,1252,1253],[1254,1255,1256],[1257,1258,1259],
[1260,1261,1262],[1263,1264,1265],[1266,1267,1268],
[1269,1270,1271],[1272,1273,1274],[1275,1276,1277],
[1278,1279,1280],[1281,1282,1283],[1284,1285,1286],
[1287,1288,1289],[1290,1291,1292],[1293,1294,1295],
[1296,1297,1298],[1299,1300,1301],[1302,1303,1304],
[1305,1306,1307],[1308,1309,1310],[1311,1312,1313],
[1314,1315,1316],[1317,1318,1319],[1320,1321,1322],
[1323,1324,1325],[1326,1327,1328],[1329,1330,1331],
[1332,1333,1334],[1335,1336,1337],[1338,1339,1340],
[1341,1342,1343],[1344,1345,1346],[1347,1348,1349],
[1350,1351,1352],[1353,1354,1355],[1356,1357,1358],
[1359,1360,1361],[1362,1363,1364],[1365,1366,1367],
[1368,1369,1370],[1371,1372,1373],[1374,1375,1376],
[1377,1378,1379],[1380,1381,1382],[1383,1384,1385],
[1386,1387,1388],[1389,1390,1391],[1392,1393,1394],
[1395,1396,1397],[1398,1399,1400],[1401,1402,1403],
[1404,1405,1406],[1407,1408,1409],[1410,1411,1412],
[1413,1414,1415],[1416,1417,1418],[1419,1420,1421],
[1422,1423,1424],[1425,1426,1427],[1428,1429,1430],
[1431,1432,1433],[1434,1435,1436],[1437,1438,1439],
[1440,1441,1442],[1443,1444,1445],[1446,1447,1448],
[1449,1450,1451],[1452,1453,1454],[1455,1456,1457],
[1458,1459,1460],[1461,1462,1463],[1464,1465,1466],
[1467,1468,1469],[1470,1471,1472],[1473,1474,1475],
[1476,1477,1478],[1479,1480,1481],[1482,1483,1484],
[1485,1486,1487],[1488,1489,1490],[1491,1492,1493],
[1494,1495,1496],[1497,1498,1499],[1500,1501,1502],
[1503,1504,1505],[1506,1507,1508],[1509,1510,1511],
[1512,1513,1514],[1515,1516,1517],[1518,1519,1520],
[1521,1522,1523],[1524,1525,1526],[1527,1528,1529],
[1530,1531,1532],[1533,1534,1535],[1536,1537,1538],
[1539,1540,1541],[1542,1543,1544],[1545,1546,1547],
[1548,1549,1550],[1551,1552,1553],[1554,1555,1556],
[1557,1558,1559],[1560,1561,1562],[1563,1564,1565],
[1566,1567,1568],[1569,1570,1571],[1572,1573,1574],
[1575,1576,1577],[1578,1579,1580],[1581,1582,1583],
[1584,1585,1586],[1587,1588,1589],[1590,1591,1592],
[1593,1594,1595],[1596,1597,1598],[1599,1600,1601],
[1602,1603,1604],[1605,1606,1607],[1608,1609,1610],
[1611,1612,1613],[1614,1615,1616],[1617,1618,1619],
[1620,1621,1622],[1623,1624,1625],[1626,1627,1628],
[1629,1630,1631],[1632,1633,1634],[1635,1636,1637],
[1638,1639,1640],[1641,1642,1643],[1644,1645,1646],
[1647,1648,1649],[1650,1651,1652],[1653,1654,1655],
[1656,1657,1658],[1659,1660,1661],[1662,1663,1664],
[1665,1666,1667],[1668,1669,1670],[1671,1672,1673],
[1674,1675,1676],[1677,1678,1679],[1680,1681,1682],
[1683,1684,1685],[1686,1687,1688],[1689,1690,1691],
[1692,1693,1694],[1695,1696,1697],[1698,1699,1700],
[1701,1702,1703],[1704,1705,1706],[1707,1708,1709],
[1710,1711,1712],[1713,1714,1715],[1716,1717,1718],
[1719,1720,1721],[1722,1723,1724],[1725,1726,1727],
[1728,1729,1730],[1731,1732,1733],[1734,1735,1736],
[1737,1738,1739],[1740,1741,1742],[1743,1744,1745],
[1746,1747,1748],[1749,1750,1751],[1752,1753,1754],
[1755,1756,1757],[1758,1759,1760],[1761,1762,1763],
[1764,1765,1766],[1767,1768,1769],[1770,1771,1772],
[1773,1774,1775],[1776,1777,1778],[1779,1780,1781],
[1782,1783,1784],[1785,1786,1787],[1788,1789,1790],
[1791,1792,1793],[1794,1795,1796],[1797,1798,1799],
[1800,1801,1802],[1803,1804,1805],[1806,1807,1808],
[1809,1810,1811],[1812,1813,1814],[1815,1816,1817],
[1818,1819,1820],[1821,1822,1823],[1824,1825,1826],
[1827,1828,1829],[1830,1831,1832],[1833,1834,1835],
[1836,1837,1838],[1839,1840,1841],[1842,1843,1844],
[1845,1846,1847],[1848,1849,1850],[1851,1852,1853],
[1854,1855,1856],[1857,1858,1859],[1860,1861,1862],
[1863,1864,1865],[1866,1867,1868],[1869,1870,1871],
[1872,1873,1874],[1875,1876,1877],[1878,1879,1880],
[1881,1882,1883],[1884,1885,1886],[1887,1888,1889],
[1890,1891,1892],[1893,1894,1895],[1896,1897,1898],
[1899,1900,1901],[1902,1903,1904],[1905,1906,1907],
[1908,1909,1910],[1911,1912,1913],[1914,1915,1916],
[1917,1918,1919],[1920,1921,1922],[1923,1924,1925],
[1926,1927,1928],[1929,1930,1931],[1932,1933,1934],
[1935,1936,1937],[1938,1939,1940],[1941,1942,1943],
[1944,1945,1946],[1947,1948,1949],[1950,1951,1952],
[1953,1954,1955],[1956,1957,1958],[1959,1960,1961],
[1962,1963,1964],[1965,1966,1967],[1968,1969,1970],
[1971,1972,1973],[1974,1975,1976],[1977,1978,1979],
[1980,1981,1982],[1983,1984,1985],[1986,1987,1988],
[1989,1990,1991],[1992,1993,1994],[1995,1996,1997],
[1998,1999,2000],[2001,2002,2003],[2004,2005,2006],
[2007,2008,2009],[2010,2011,2012],[2013,2014,2015],
[2016,2017,2018],[2019,2020,2021],[2022,2023,2024],
[2025,2026,2027],[2028,2029,2030],[2031,2032,2033],
[2034,2035,2036],[2037,2038,2039],[2040,2041,2042],
[2043,2044,2045],[2046,2047,2048],[2049,2050,2051],
[2052,2053,2054],[2055,2056,2057],[2058,2059,2060],
[2061,2062,2063],[2064,2065,2066],[2067,2068,2069],
[2070,2071,2072],[2073,2074,2075],[2076,2077,2078],
[2079,2080,2081],[2082,2083,2084],[2085,2086,2087],
[2088,2089,2090],[2091,2092,2093],[2094,2095,2096],
[2097,2098,2099],[2100,2101,2102],[2103,2104,2105],
[2106,2107,2108],[2109,2110,2111],[2112,2113,2114],
[2115,2116,2117],[2118,2119,2120],[2121,2122,2123],
[2124,2125,2126],[2127,2128,2129],[2130,2131,2132],
[2133,2134,2135],[2136,2137,2138],[2139,2140,2141],
[2142,2143,2144],[2145,2146,2147],[2148,2149,2150],
[2151,2152,2153],[2154,2155,2156],[2157,2158,2159],
[2160,2161,2162],[2163,2164,2165],[2166,2167,2168],
[2169,2170,2171],[2172,2173,2174],[2175,2176,2177],
[2178,2179,2180],[2181,2182,2183],[2184,2185,2186],
[2187,2188,2189],[2190,2191,2192],[2193,2194,2195],
[2196,2197,2198],[2199,2200,2201],[2202,2203,2204],
[2205,2206,2207],[2208,2209,2210],[2211,2212,2213],
[2214,2215,2216],[2217,2218,2219],[2220,2221,2222],
[2223,2224,2225],[2226,2227,2228],[2229,2230,2231],
[2232,2233,2234],[2235,2236,2237],[2238,2239,2240],
[2241,2242,2243],[2244,2245,2246],[2247,2248,2249],
[2250,2251,2252],[2253,2254,2255],[2256,2257,2258],
[2259,2260,2261],[2262,2263,2264],[2265,2266,2267],
[2268,2269,2270],[2271,2272,2273],[2274,2275,2276],
[2277,2278,2279],[2280,2281,2282],[2283,2284,2285],
[2286,2287,2288],[2289,2290,2291],[2292,2293,2294],
[2295,2296,2297],[2298,2299,2300],[2301,2302,2303],
[2304,2305,2306],[2307,2308,2309],[2310,2311,2312],
[2313,2314,2315],[2316,2317,2318],[2319,2320,2321],
[2322,2323,2324],[2325,2326,2327],[2328,2329,2330],
[2331,2332,2333],[2334,2335,2336],[2337,2338,2339],
[2340,2341,2342],[2343,2344,2345],[2346,2347,2348],
[2349,2350,2351],[2352,2353,2354],[2355,2356,2357],
[2358,2359,2360],[2361,2362,2363],[2364,2365,2366],
[2367,2368,2369],[2370,2371,2372],[2373,2374,2375],
[2376,2377,2378],[2379,2380,2381],[2382,2383,2384],
[2385,2386,2387],[2388,2389,2390],[2391,2392,2393],
[2394,2395,2396],[2397,2398,2399],[2400,2401,2402],
[2403,2404,2405],[2406,2407,2408],[2409,2410,2411],
[2412,2413,2414],[2415,2416,2417],[2418,2419,2420],
[2421,2422,2423],[2424,2425,2426],[2427,2428,2429],
[2430,2431,2432],[2433,2434,2435],[2436,2437,2438],
[2439,2440,2441],[2442,2443,2444],[2445,2446,2447],
[2448,2449,2450],[2451,2452,2453],[2454,2455,2456],
[2457,2458,2459],[2460,2461,2462],[2463,2464,2465],
[2466,2467,2468],[2469,2470,2471],[2472,2473,2474],
[2475,2476,2477],[2478,2479,2480],[2481,2482,2483],
[2484,2485,2486],[2487,2488,2489],[2490,2491,2492],
[2493,2494,2495],[2496,2497,2498],[2499,2500,2501],
[2502,2503,2504],[2505,2506,2507],[2508,2509,2510],
[2511,2512,2513],[2514,2515,2516],[2517,2518,2519],
[2520,2521,2522],[2523,2524,2525],[2526,2527,2528],
[2529,2530,2531],[2532,2533,2534],[2535,2536,2537],
[2538,2539,2540],[2541,2542,2543],[2544,2545,2546],
[2547,2548,2549],[2550,2551,2552],[2553,2554,2555],
[2556,2557,2558],[2559,2560,2561],[2562,2563,2564],
[2565,2566,2567],[2568,2569,2570],[2571,2572,2573],
[2574,2575,2576],[2577,2578,2579],[2580,2581,2582],
[2583,2584,2585],[2586,2587,2588],[2589,2590,2591],
[2592,2593,2594],[2595,2596,2597],[2598,2599,2600],
[2601,2602,2603],[2604,2605,2606],[2607,2608,2609],
[2610,2611,2612],[2613,2614,2615],[2616,2617,2618],
[2619,2620,2621],[2622,2623,2624],[2625,2626,2627],
[2628,2629,2630],[2631,2632,2633],[2634,2635,2636],
[2637,2638,2639],[2640,2641,2642],[2643,2644,2645],
[2646,2647,2648],[2649,2650,2651],[2652,2653,2654],
[2655,2656,2657],[2658,2659,2660],[2661,2662,2663],
[2664,2665,2666],[2667,2668,2669],[2670,2671,2672],
[2673,2674,2675],[2676,2677,2678],[2679,2680,2681],
[2682,2683,2684],[2685,2686,2687],[2688,2689,2690],
[2691,2692,2693],[2694,2695,2696],[2697,2698,2699],
[2700,2701,2702],[2703,2704,2705],[2706,2707,2708],
[2709,2710,2711],[2712,2713,2714],[2715,2716,2717],
[2718,2719,2720],[2721,2722,2723],[2724,2725,2726],
[2727,2728,2729],[2730,2731,2732],[2733,2734,2735],
[2736,2737,2738],[2739,2740,2741],[2742,2743,2744],
[2745,2746,2747],[2748,2749,2750],[2751,2752,2753],
[2754,2755,2756],[2757,2758,2759],[2760,2761,2762],
[2763,2764,2765],[2766,2767,2768],[2769,2770,2771],
[2772,2773,2774],[2775,2776,2777],[2778,2779,2780],
[2781,2782,2783],[2784,2785,2786],[2787,2788,2789],
[2790,2791,2792],[2793,2794,2795],[2796,2797,2798],
[2799,2800,2801],[2802,2803,2804],[2805,2806,2807],
[2808,2809,2810],[2811,2812,2813],[2814,2815,2816],
[2817,2818,2819],[2820,2821,2822],[2823,2824,2825],
[2826,2827,2828],[2829,2830,2831],[2832,2833,2834],
[2835,2836,2837],[2838,2839,2840],[2841,2842,2843],
[2844,2845,2846],[2847,2848,2849],[2850,2851,2852],
[2853,2854,2855],[2856,2857,2858],[2859,2860,2861],
[2862,2863,2864],[2865,2866,2867],[2868,2869,2870],
[2871,2872,2873],[2874,2875,2876],[2877,2878,2879],
[2880,2881,2882],[2883,2884,2885],[2886,2887,2888],
[2889,2890,2891],[2892,2893,2894],[2895,2896,2897],
[2898,2899,2900],[2901,2902,2903],[2904,2905,2906],
[2907,2908,2909],[2910,2911,2912],[2913,2914,2915],
[2916,2917,2918],[2919,2920,2921],[2922,2923,2924],
[2925,2926,2927],[2928,2929,2930],[2931,2932,2933],
[2934,2935,2936],[2937,2938,2939],[2940,2941,2942],
[2943,2944,2945],[2946,2947,2948],[2949,2950,2951],
[2952,2953,2954],[2955,2956,2957],[2958,2959,2960],
[2961,2962,2963],[2964,2965,2966],[2967,2968,2969],
[2970,2971,2972],[2973,2974,2975],[2976,2977,2978],
[2979,2980,2981],[2982,2983,2984],[2985,2986,2987],
[2988,2989,2990],[2991,2992,2993],[2994,2995,2996],
[2997,2998,2999],[3000,3001,3002],[3003,3004,3005],
[3006,3007,3008],[3009,3010,3011],[3012,3013,3014],
[3015,3016,3017],[3018,3019,3020],[3021,3022,3023],
[3024,3025,3026],[3027,3028,3029],[3030,3031,3032],
[3033,3034,3035],[3036,3037,3038],[3039,3040,3041],
[3042,3043,3044],[3045,3046,3047],[3048,3049,3050],
[3051,3052,3053],[3054,3055,3056],[3057,3058,3059],
[3060,3061,3062],[3063,3064,3065],[3066,3067,3068],
[3069,3070,3071],[3072,3073,3074],[3075,3076,3077],
[3078,3079,3080],[3081,3082,3083],[3084,3085,3086],
[3087,3088,3089],[3090,3091,3092],[3093,3094,3095],
[3096,3097,3098],[3099,3100,3101],[3102,3103,3104],
[3105,3106,3107],[3108,3109,3110],[3111,3112,3113],
[3114,3115,3116],[3117,3118,3119],[3120,3121,3122],
[3123,3124,3125],[3126,3127,3128],[3129,3130,3131],
[3132,3133,3134],[3135,3136,3137],[3138,3139,3140],
[3141,3142,3143],[3144,3145,3146],[3147,3148,3149],
[3150,3151,3152],[3153,3154,3155],[3156,3157,3158],
[3159,3160,3161],[3162,3163,3164],[3165,3166,3167],
[3168,3169,3170],[3171,3172,3173],[3174,3175,3176],
[3177,3178,3179],[3180,3181,3182],[3183,3184,3185],
[3186,3187,3188],[3189,3190,3191],[3192,3193,3194],
[3195,3196,3197],[3198,3199,3200],[3201,3202,3203],
[3204,3205,3206],[3207,3208,3209],[3210,3211,3212],
[3213,3214,3215],[3216,3217,3218],[3219,3220,3221],
[3222,3223,3224],[3225,3226,3227],[3228,3229,3230],
[3231,3232,3233],[3234,3235,3236],[3237,3238,3239],
[3240,3241,3242],[3243,3244,3245],[3246,3247,3248],
[3249,3250,3251],[3252,3253,3254],[3255,3256,3257],
[3258,3259,3260],[3261,3262,3263],[3264,3265,3266],
[3267,3268,3269],[3270,3271,3272],[3273,3274,3275],
[3276,3277,3278],[3279,3280,3281],[3282,3283,3284],
[3285,3286,3287],[3288,3289,3290],[3291,3292,3293],
[3294,3295,3296],[3297,3298,3299],[3300,3301,3302],
[3303,3304,3305],[3306,3307,3308],[3309,3310,3311],
[3312,3313,3314],[3315,3316,3317],[3318,3319,3320],
[3321,3322,3323],[3324,3325,3326],[3327,3328,3329],
[3330,3331,3332],[3333,3334,3335],[3336,3337,3338],
[3339,3340,3341],[3342,3343,3344],[3345,3346,3347],
[3348,3349,3350],[3351,3352,3353],[3354,3355,3356],
[3357,3358,3359],[3360,3361,3362],[3363,3364,3365],
[3366,3367,3368],[3369,3370,3371],[3372,3373,3374],
[3375,3376,3377],[3378,3379,3380],[3381,3382,3383],
[3384,3385,3386],[3387,3388,3389],[3390,3391,3392],
[3393,3394,3395],[3396,3397,3398],[3399,3400,3401],
[3402,3403,3404],[3405,3406,3407],[3408,3409,3410],
[3411,3412,3413],[3414,3415,3416],[3417,3418,3419],
[3420,3421,3422],[3423,3424,3425],[3426,3427,3428],
[3429,3430,3431],[3432,3433,3434],[3435,3436,3437],
[3438,3439,3440],[3441,3442,3443],[3444,3445,3446],
[3447,3448,3449],[3450,3451,3452],[3453,3454,3455],
[3456,3457,3458],[3459,3460,3461],[3462,3463,3464],
[3465,3466,3467],[3468,3469,3470],[3471,3472,3473],
[3474,3475,3476],[3477,3478,3479],[3480,3481,3482],
[3483,3484,3485],[3486,3487,3488],[3489,3490,3491],
[3492,3493,3494],[3495,3496,3497],[3498,3499,3500],
[3501,3502,3503],[3504,3505,3506],[3507,3508,3509],
[3510,3511,3512],[3513,3514,3515],[3516,3517,3518],
[3519,3520,3521],[3522,3523,3524],[3525,3526,3527],
[3528,3529,3530],[3531,3532,3533],[3534,3535,3536],
[3537,3538,3539],[3540,3541,3542],[3543,3544,3545],
[3546,3547,3548],[3549,3550,3551],[3552,3553,3554],
[3555,3556,3557],[3558,3559,3560],[3561,3562,3563],
[3564,3565,3566],[3567,3568,3569],[3570,3571,3572],
[3573,3574,3575],[3576,3577,3578],[3579,3580,3581],
[3582,3583,3584],[3585,3586,3587],[3588,3589,3590],
[3591,3592,3593],[3594,3595,3596],[3597,3598,3599],
[3600,3601,3602],[3603,3604,3605],[3606,3607,3608],
[3609,3610,3611],[3612,3613,3614],[3615,3616,3617],
[3618,3619,3620],[3621,3622,3623],[3624,3625,3626],
[3627,3628,3629],[3630,3631,3632],[3633,3634,3635],
[3636,3637,3638],[3639,3640,3641],[3642,3643,3644],
[3645,3646,3647],[3648,3649,3650],[3651,3652,3653],
[3654,3655,3656],[3657,3658,3659],[3660,3661,3662],
[3663,3664,3665],[3666,3667,3668],[3669,3670,3671],
[3672,3673,3674],[3675,3676,3677],[3678,3679,3680],
[3681,3682,3683],[3684,3685,3686],[3687,3688,3689],
[3690,3691,3692],[3693,3694,3695],[3696,3697,3698],
[3699,3700,3701],[3702,3703,3704],[3705,3706,3707],
[3708,3709,3710],[3711,3712,3713],[3714,3715,3716],
[3717,3718,3719],[3720,3721,3722],[3723,3724,3725],
[3726,3727,3728],[3729,3730,3731],[3732,3733,3734],
[3735,3736,3737],[3738,3739,3740],[3741,3742,3743],
[3744,3745,3746],[3747,3748,3749],[3750,3751,3752],
[3753,3754,3755],[3756,3757,3758],[3759,3760,3761],
[3762,3763,3764],[3765,3766,3767],[3768,3769,3770],
[3771,3772,3773],[3774,3775,3776],[3777,3778,3779],
[3780,3781,3782],[3783,3784,3785],[3786,3787,3788],
[3789,3790,3791],[3792,3793,3794],[3795,3796,3797],
[3798,3799,3800],[3801,3802,3803],[3804,3805,3806],
[3807,3808,3809],[3810,3811,3812],[3813,3814,3815],
[3816,3817,3818],[3819,3820,3821],[3822,3823,3824],
[3825,3826,3827],[3828,3829,3830],[3831,3832,3833],
[3834,3835,3836],[3837,3838,3839],[3840,3841,3842],
[3843,3844,3845],[3846,3847,3848],[3849,3850,3851],
[3852,3853,3854],[3855,3856,3857],[3858,3859,3860],
[3861,3862,3863],[3864,3865,3866],[3867,3868,3869],
[3870,3871,3872],[3873,3874,3875],[3876,3877,3878],
[3879,3880,3881],[3882,3883,3884],[3885,3886,3887],
[3888,3889,3890],[3891,3892,3893],[3894,3895,3896],
[3897,3898,3899],[3900,3901,3902],[3903,3904,3905],
[3906,3907,3908],[3909,3910,3911],[3912,3913,3914],
[3915,3916,3917],[3918,3919,3920],[3921,3922,3923],
[3924,3925,3926],[3927,3928,3929],[3930,3931,3932],
[3933,3934,3935],[3936,3937,3938],[3939,3940,3941],
[3942,3943,3944],[3945,3946,3947],[3948,3949,3950],
[3951,3952,3953],[3954,3955,3956],[3957,3958,3959],
[3960,3961,3962],[3963,3964,3965],[3966,3967,3968],
[3969,3970,3971],[3972,3973,3974],[3975,3976,3977],
[3978,3979,3980],[3981,3982,3983],[3984,3985,3986],
[3987,3988,3989],[3990,3991,3992],[3993,3994,3995],
[3996,3997,3998],[3999,4000,4001],[4002,4003,4004],
[4005,4006,4007],[4008,4009,4010],[4011,4012,4013],
[4014,4015,4016],[4017,4018,4019],[4020,4021,4022],
[4023,4024,4025],[4026,4027,4028],[4029,4030,4031],
[4032,4033,4034],[4035,4036,4037],[4038,4039,4040],
[4041,4042,4043],[4044,4045,4046],[4047,4048,4049],
[4050,4051,4052],[4053,4054,4055],[4056,4057,4058],
[4059,4060,4061],[4062,4063,4064],[4065,4066,4067],
[4068,4069,4070],[4071,4072,4073],[4074,4075,4076],
[4077,4078,4079],[4080,4081,4082],[4083,4084,4085],
[4086,4087,4088],[4089,4090,4091],[4092,4093,4094],
[4095,4096,4097],[4098,4099,4100],[4101,4102,4103],
[4104,4105,4106],[4107,4108,4109],[4110,4111,4112],
[4113,4114,4115],[4116,4117,4118],[4119,4120,4121],
[4122,4123,4124],[4125,4126,4127],[4128,4129,4130],
[4131,4132,4133],[4134,4135,4136],[4137,4138,4139],
[4140,4141,4142],[4143,4144,4145],[4146,4147,4148],
[4149,4150,4151],[4152,4153,4154],[4155,4156,4157],
[4158,4159,4160],[4161,4162,4163],[4164,4165,4166],
[4167,4168,4169],[4170,4171,4172],[4173,4174,4175],
[4176,4177,4178],[4179,4180,4181],[4182,4183,4184],
[4185,4186,4187],[4188,4189,4190],[4191,4192,4193],
[4194,4195,4196],[4197,4198,4199],[4200,4201,4202],
[4203,4204,4205],[4206,4207,4208],[4209,4210,4211],
[4212,4213,4214],[4215,4216,4217],[4218,4219,4220],
[4221,4222,4223],[4224,4225,4226],[4227,4228,4229],
[4230,4231,4232],[4233,4234,4235],[4236,4237,4238],
[4239,4240,4241],[4242,4243,4244],[4245,4246,4247],
[4248,4249,4250],[4251,4252,4253],[4254,4255,4256],
[4257,4258,4259],[4260,4261,4262],[4263,4264,4265],
[4266,4267,4268],[4269,4270,4271],[4272,4273,4274],
[4275,4276,4277],[4278,4279,4280],[4281,4282,4283],
[4284,4285,4286],[4287,4288,4289],[4290,4291,4292],
[4293,4294,4295],[4296,4297,4298],[4299,4300,4301],
[4302,4303,4304],[4305,4306,4307],[4308,4309,4310],
[4311,4312,4313],[4314,4315,4316],[4317,4318,4319],
[4320,4321,4322],[4323,4324,4325],[4326,4327,4328],
[4329,4330,4331],[4332,4333,4334],[4335,4336,4337],
[4338,4339,4340],[4341,4342,4343],[4344,4345,4346],
[4347,4348,4349],[4350,4351,4352],[4353,4354,4355],
[4356,4357,4358],[4359,4360,4361],[4362,4363,4364],
[4365,4366,4367],[4368,4369,4370],[4371,4372,4373],
[4374,4375,4376],[4377,4378,4379],[4380,4381,4382],
[4383,4384,4385],[4386,4387,4388],[4389,4390,4391],
[4392,4393,4394],[4395,4396,4397],[4398,4399,4400],
[4401,4402,4403],[4404,4405,4406],[4407,4408,4409],
[4410,4411,4412],[4413,4414,4415],[4416,4417,4418],
[4419,4420,4421],[4422,4423,4424],[4425,4426,4427],
[4428,4429,4430],[4431,4432,4433],[4434,4435,4436],
[4437,4438,4439],[4440,4441,4442],[4443,4444,4445],
[4446,4447,4448],[4449,4450,4451],[4452,4453,4454],
[4455,4456,4457],[4458,4459,4460],[4461,4462,4463],
[4464,4465,4466],[4467,4468,4469],[4470,4471,4472],
[4473,4474,4475],[4476,4477,4478],[4479,4480,4481],
[4482,4483,4484],[4485,4486,4487],[4488,4489,4490],
[4491,4492,4493],[4494,4495,4496],[4497,4498,4499],
[4500,4501,4502],[4503,4504,4505],[4506,4507,4508],
[4509,4510,4511],[4512,4513,4514],[4515,4516,4517],
[4518,4519,4520],[4521,4522,4523],[4524,4525,4526],
[4527,4528,4529],[4530,4531,4532],[4533,4534,4535],
[4536,4537,4538],[4539,4540,4541],[4542,4543,4544],
[4545,4546,4547],[4548,4549,4550],[4551,4552,4553],
[4554,4555,4556],[4557,4558,4559],[4560,4561,4562],
[4563,4564,4565],[4566,4567,4568],[4569,4570,4571],
[4572,4573,4574],[4575,4576,4577],[4578,4579,4580],
[4581,4582,4583],[4584,4585,4586],[4587,4588,4589],
[4590,4591,4592],[4593,4594,4595],[4596,4597,4598],
[4599,4600,4601],[4602,4603,4604],[4605,4606,4607],
[4608,4609,4610],[4611,4612,4613],[4614,4615,4616],
[4617,4618,4619],[4620,4621,4622],[4623,4624,4625],
[4626,4627,4628],[4629,4630,4631]]);}


// --- Lite Multibin rail module (inlined from Lite Multipoint Rail - Negative.scad) ---
module lite_multipoint_rail_negative(scale) {polyhedron(
 points=[[0.10000000149011612,0.3872983455657959,-0.10000000149011612],[0.10000000149011612,0.10000000149011612,-0.10000000149011612],[0.07738155871629715,0.4154737591743469,-0.07738155871629715],
[0.07738155871629715,0.4154737591743469,-0.07738155871629715],[0.10000000149011612,0.10000000149011612,-0.10000000149011612],[0.053175415843725204,0.44364917278289795,-0.053175415843725204],
[0.053175415843725204,0.44364917278289795,-0.053175415843725204],[0.10000000149011612,0.10000000149011612,-0.10000000149011612],[0,0,-9.048971124664316e-34],
[0.053175415843725204,0.44364917278289795,-0.053175415843725204],[0,0,-9.048971124664316e-34],[0.02738156169652939,0.471824586391449,-0.02738156169652939],
[0.02738156169652939,0.471824586391449,-0.02738156169652939],[0,0,-9.048971124664316e-34],[0,0.5,-9.048971124664316e-34],
[0.3872983455657959,0.10000000149011612,-0.10000000149011612],[0.4154737591743469,0.07738155871629715,-0.07738155871629715],[0.10000000149011612,0.10000000149011612,-0.10000000149011612],
[0.10000000149011612,0.10000000149011612,-0.10000000149011612],[0.4154737591743469,0.07738155871629715,-0.07738155871629715],[0.44364917278289795,0.053175415843725204,-0.053175415843725204],
[0.10000000149011612,0.10000000149011612,-0.10000000149011612],[0.44364917278289795,0.053175415843725204,-0.053175415843725204],[0,0,-9.048971124664316e-34],
[0,0,-9.048971124664316e-34],[0.44364917278289795,0.053175415843725204,-0.053175415843725204],[0.471824586391449,0.02738156169652939,-0.02738156169652939],
[0,0,-9.048971124664316e-34],[0.471824586391449,0.02738156169652939,-0.02738156169652939],[0.5,-3.469446951953614e-17,-9.048971124664316e-34],
[0.3817286491394043,0.11951249092817307,-0.10000000149011612],[0.4829629063606262,0.129409521818161,2.7755575615628914e-16],[0.3872983455657959,0.10000000149011612,-0.10000000149011612],
[0.3872983455657959,0.10000000149011612,-0.10000000149011612],[0.4829629063606262,0.129409521818161,2.7755575615628914e-16],[0.48907381296157837,0.10395584255456924,2.7755575615628914e-16],
[0.3872983455657959,0.10000000149011612,-0.10000000149011612],[0.48907381296157837,0.10395584255456924,2.7755575615628914e-16],[0.4154737591743469,0.07738155871629715,-0.07738155871629715],
[0.4154737591743469,0.07738155871629715,-0.07738155871629715],[0.48907381296157837,0.10395584255456924,2.7755575615628914e-16],[0.4938441812992096,0.07821723073720932,2.7755575615628914e-16],
[0.4154737591743469,0.07738155871629715,-0.07738155871629715],[0.4938441812992096,0.07821723073720932,2.7755575615628914e-16],[0.44364917278289795,0.053175415843725204,-0.053175415843725204],
[0.44364917278289795,0.053175415843725204,-0.053175415843725204],[0.4938441812992096,0.07821723073720932,2.7755575615628914e-16],[0.4972609579563141,0.05226423218846321,2.7755575615628914e-16],
[0.44364917278289795,0.053175415843725204,-0.053175415843725204],[0.4972609579563141,0.05226423218846321,2.7755575615628914e-16],[0.471824586391449,0.02738156169652939,-0.02738156169652939],
[0.471824586391449,0.02738156169652939,-0.02738156169652939],[0.4972609579563141,0.05226423218846321,2.7755575615628914e-16],[0.4993147552013397,0.02616797760128975,2.7755575615628914e-16],
[0.471824586391449,0.02738156169652939,-0.02738156169652939],[0.4993147552013397,0.02616797760128975,2.7755575615628914e-16],[0.5,-3.469446951953614e-17,-9.048971124664316e-34],
[0.4829629063606262,0.129409521818161,2.7755575615628914e-16],[0.3817286491394043,0.11951249092817307,-0.10000000149011612],[0.4755282700061798,0.15450850129127502,2.7755575615628914e-16],
[0.4755282700061798,0.15450850129127502,2.7755575615628914e-16],[0.3817286491394043,0.11951249092817307,-0.10000000149011612],[0.3751766085624695,0.1387174278497696,-0.10000000149011612],
[0.4755282700061798,0.15450850129127502,2.7755575615628914e-16],[0.3751766085624695,0.1387174278497696,-0.10000000149011612],[0.46679019927978516,0.1791839748620987,2.7755575615628914e-16],
[0.46679019927978516,0.1791839748620987,2.7755575615628914e-16],[0.3751766085624695,0.1387174278497696,-0.10000000149011612],[0.3676590323448181,0.15756535530090332,-0.10000000149011612],
[0.46679019927978516,0.1791839748620987,2.7755575615628914e-16],[0.3676590323448181,0.15756535530090332,-0.10000000149011612],[0.45677271485328674,0.20336832106113434,2.7755575615628914e-16],
[0.45677271485328674,0.20336832106113434,2.7755575615628914e-16],[0.3676590323448181,0.15756535530090332,-0.10000000149011612],[0.3591952919960022,0.17600780725479126,-0.10000000149011612],
[0.45677271485328674,0.20336832106113434,2.7755575615628914e-16],[0.3591952919960022,0.17600780725479126,-0.10000000149011612],[0.44550326466560364,0.22699524462223053,2.7755575615628914e-16],
[0.44550326466560364,0.22699524462223053,2.7755575615628914e-16],[0.3591952919960022,0.17600780725479126,-0.10000000149011612],[0.34980714321136475,0.19399729371070862,-0.10000000149011612],
[0.44550326466560364,0.22699524462223053,2.7755575615628914e-16],[0.34980714321136475,0.19399729371070862,-0.10000000149011612],[0.4330126941204071,0.25,2.7755575615628914e-16],
[0.4330126941204071,0.25,2.7755575615628914e-16],[0.34980714321136475,0.19399729371070862,-0.10000000149011612],[0.33951881527900696,0.2114875465631485,-0.10000000149011612],
[0.4330126941204071,0.25,2.7755575615628914e-16],[0.33951881527900696,0.2114875465631485,-0.10000000149011612],[0.419335275888443,0.2723195254802704,2.7755575615628914e-16],
[0.419335275888443,0.2723195254802704,2.7755575615628914e-16],[0.33951881527900696,0.2114875465631485,-0.10000000149011612],[0.32835671305656433,0.2284335196018219,-0.10000000149011612],
[0.419335275888443,0.2723195254802704,2.7755575615628914e-16],[0.32835671305656433,0.2284335196018219,-0.10000000149011612],[0.404508501291275,0.29389262199401855,2.7755575615628914e-16],
[0.404508501291275,0.29389262199401855,2.7755575615628914e-16],[0.32835671305656433,0.2284335196018219,-0.10000000149011612],[0.316349595785141,0.24479162693023682,-0.10000000149011612],
[0.404508501291275,0.29389262199401855,2.7755575615628914e-16],[0.316349595785141,0.24479162693023682,-0.10000000149011612],[0.3885729908943176,0.3146601915359497,2.7755575615628914e-16],
[0.3885729908943176,0.3146601915359497,2.7755575615628914e-16],[0.316349595785141,0.24479162693023682,-0.10000000149011612],[0.3035283386707306,0.26051977276802063,-0.10000000149011612],
[0.3885729908943176,0.3146601915359497,2.7755575615628914e-16],[0.3035283386707306,0.26051977276802063,-0.10000000149011612],[0.3715724050998688,0.33456531167030334,2.7755575615628914e-16],
[0.3715724050998688,0.33456531167030334,2.7755575615628914e-16],[0.3035283386707306,0.26051977276802063,-0.10000000149011612],[0.2899259626865387,0.27557745575904846,-0.10000000149011612],
[0.3715724050998688,0.33456531167030334,2.7755575615628914e-16],[0.2899259626865387,0.27557745575904846,-0.10000000149011612],[0.3535533845424652,0.3535533845424652,2.7755575615628914e-16],
[0.3535533845424652,0.3535533845424652,2.7755575615628914e-16],[0.2899259626865387,0.27557745575904846,-0.10000000149011612],[0.27557745575904846,0.2899259626865387,-0.10000000149011612],
[0.3535533845424652,0.3535533845424652,2.7755575615628914e-16],[0.27557745575904846,0.2899259626865387,-0.10000000149011612],[0.33456531167030334,0.3715724050998688,2.7755575615628914e-16],
[0.33456531167030334,0.3715724050998688,2.7755575615628914e-16],[0.27557745575904846,0.2899259626865387,-0.10000000149011612],[0.26051977276802063,0.3035283386707306,-0.10000000149011612],
[0.33456531167030334,0.3715724050998688,2.7755575615628914e-16],[0.26051977276802063,0.3035283386707306,-0.10000000149011612],[0.3146601915359497,0.3885729908943176,2.7755575615628914e-16],
[0.3146601915359497,0.3885729908943176,2.7755575615628914e-16],[0.26051977276802063,0.3035283386707306,-0.10000000149011612],[0.24479162693023682,0.316349595785141,-0.10000000149011612],
[0.3146601915359497,0.3885729908943176,2.7755575615628914e-16],[0.24479162693023682,0.316349595785141,-0.10000000149011612],[0.29389262199401855,0.404508501291275,2.7755575615628914e-16],
[0.29389262199401855,0.404508501291275,2.7755575615628914e-16],[0.24479162693023682,0.316349595785141,-0.10000000149011612],[0.2284335196018219,0.32835671305656433,-0.10000000149011612],
[0.29389262199401855,0.404508501291275,2.7755575615628914e-16],[0.2284335196018219,0.32835671305656433,-0.10000000149011612],[0.2723195254802704,0.419335275888443,2.7755575615628914e-16],
[0.2723195254802704,0.419335275888443,2.7755575615628914e-16],[0.2284335196018219,0.32835671305656433,-0.10000000149011612],[0.2114875465631485,0.33951881527900696,-0.10000000149011612],
[0.2723195254802704,0.419335275888443,2.7755575615628914e-16],[0.2114875465631485,0.33951881527900696,-0.10000000149011612],[0.25,0.4330126941204071,2.7755575615628914e-16],
[0.25,0.4330126941204071,2.7755575615628914e-16],[0.2114875465631485,0.33951881527900696,-0.10000000149011612],[0.19399729371070862,0.34980714321136475,-0.10000000149011612],
[0.25,0.4330126941204071,2.7755575615628914e-16],[0.19399729371070862,0.34980714321136475,-0.10000000149011612],[0.22699524462223053,0.44550326466560364,2.7755575615628914e-16],
[0.22699524462223053,0.44550326466560364,2.7755575615628914e-16],[0.19399729371070862,0.34980714321136475,-0.10000000149011612],[0.17600780725479126,0.3591952919960022,-0.10000000149011612],
[0.22699524462223053,0.44550326466560364,2.7755575615628914e-16],[0.17600780725479126,0.3591952919960022,-0.10000000149011612],[0.20336832106113434,0.45677271485328674,2.7755575615628914e-16],
[0.20336832106113434,0.45677271485328674,2.7755575615628914e-16],[0.17600780725479126,0.3591952919960022,-0.10000000149011612],[0.15756535530090332,0.3676590323448181,-0.10000000149011612],
[0.20336832106113434,0.45677271485328674,2.7755575615628914e-16],[0.15756535530090332,0.3676590323448181,-0.10000000149011612],[0.1791839748620987,0.46679019927978516,2.7755575615628914e-16],
[0.1791839748620987,0.46679019927978516,2.7755575615628914e-16],[0.15756535530090332,0.3676590323448181,-0.10000000149011612],[0.1387174278497696,0.3751766085624695,-0.10000000149011612],
[0.1791839748620987,0.46679019927978516,2.7755575615628914e-16],[0.1387174278497696,0.3751766085624695,-0.10000000149011612],[0.15450850129127502,0.4755282700061798,2.7755575615628914e-16],
[0.15450850129127502,0.4755282700061798,2.7755575615628914e-16],[0.1387174278497696,0.3751766085624695,-0.10000000149011612],[0.11951249092817307,0.3817286491394043,-0.10000000149011612],
[0.15450850129127502,0.4755282700061798,2.7755575615628914e-16],[0.11951249092817307,0.3817286491394043,-0.10000000149011612],[0.129409521818161,0.4829629063606262,2.7755575615628914e-16],
[0.129409521818161,0.4829629063606262,2.7755575615628914e-16],[0.11951249092817307,0.3817286491394043,-0.10000000149011612],[0.10000000149011612,0.3872983455657959,-0.10000000149011612],
[0.129409521818161,0.4829629063606262,2.7755575615628914e-16],[0.10000000149011612,0.3872983455657959,-0.10000000149011612],[0.10395584255456924,0.48907381296157837,2.7755575615628914e-16],
[0.10395584255456924,0.48907381296157837,2.7755575615628914e-16],[0.10000000149011612,0.3872983455657959,-0.10000000149011612],[0.07738155871629715,0.4154737591743469,-0.07738155871629715],
[0.10395584255456924,0.48907381296157837,2.7755575615628914e-16],[0.07738155871629715,0.4154737591743469,-0.07738155871629715],[0.07821723073720932,0.4938441812992096,2.7755575615628914e-16],
[0.07821723073720932,0.4938441812992096,2.7755575615628914e-16],[0.07738155871629715,0.4154737591743469,-0.07738155871629715],[0.053175415843725204,0.44364917278289795,-0.053175415843725204],
[0.07821723073720932,0.4938441812992096,2.7755575615628914e-16],[0.053175415843725204,0.44364917278289795,-0.053175415843725204],[0.05226423218846321,0.4972609579563141,2.7755575615628914e-16],
[0.05226423218846321,0.4972609579563141,2.7755575615628914e-16],[0.053175415843725204,0.44364917278289795,-0.053175415843725204],[0.02738156169652939,0.471824586391449,-0.02738156169652939],
[0.05226423218846321,0.4972609579563141,2.7755575615628914e-16],[0.02738156169652939,0.471824586391449,-0.02738156169652939],[0.02616797760128975,0.4993147552013397,2.7755575615628914e-16],
[0.02616797760128975,0.4993147552013397,2.7755575615628914e-16],[0.02738156169652939,0.471824586391449,-0.02738156169652939],[0,0.5,-9.048971124664316e-34],
[0.10000000149011612,0.3872983455657959,-0.10000000149011612],[0.11951249092817307,0.3817286491394043,-0.10000000149011612],[0.10000000149011612,0.10000000149011612,-0.10000000149011612],
[0.10000000149011612,0.10000000149011612,-0.10000000149011612],[0.11951249092817307,0.3817286491394043,-0.10000000149011612],[0.1387174278497696,0.3751766085624695,-0.10000000149011612],
[0.10000000149011612,0.10000000149011612,-0.10000000149011612],[0.1387174278497696,0.3751766085624695,-0.10000000149011612],[0.15756535530090332,0.3676590323448181,-0.10000000149011612],
[0.15756535530090332,0.3676590323448181,-0.10000000149011612],[0.17600780725479126,0.3591952919960022,-0.10000000149011612],[0.10000000149011612,0.10000000149011612,-0.10000000149011612],
[0.10000000149011612,0.10000000149011612,-0.10000000149011612],[0.17600780725479126,0.3591952919960022,-0.10000000149011612],[0.19399729371070862,0.34980714321136475,-0.10000000149011612],
[0.10000000149011612,0.10000000149011612,-0.10000000149011612],[0.19399729371070862,0.34980714321136475,-0.10000000149011612],[0.2114875465631485,0.33951881527900696,-0.10000000149011612],
[0.2114875465631485,0.33951881527900696,-0.10000000149011612],[0.2284335196018219,0.32835671305656433,-0.10000000149011612],[0.10000000149011612,0.10000000149011612,-0.10000000149011612],
[0.10000000149011612,0.10000000149011612,-0.10000000149011612],[0.2284335196018219,0.32835671305656433,-0.10000000149011612],[0.24479162693023682,0.316349595785141,-0.10000000149011612],
[0.10000000149011612,0.10000000149011612,-0.10000000149011612],[0.24479162693023682,0.316349595785141,-0.10000000149011612],[0.26051977276802063,0.3035283386707306,-0.10000000149011612],
[0.26051977276802063,0.3035283386707306,-0.10000000149011612],[0.27557745575904846,0.2899259626865387,-0.10000000149011612],[0.10000000149011612,0.10000000149011612,-0.10000000149011612],
[0.10000000149011612,0.10000000149011612,-0.10000000149011612],[0.27557745575904846,0.2899259626865387,-0.10000000149011612],[0.2899259626865387,0.27557745575904846,-0.10000000149011612],
[0.10000000149011612,0.10000000149011612,-0.10000000149011612],[0.2899259626865387,0.27557745575904846,-0.10000000149011612],[0.3035283386707306,0.26051977276802063,-0.10000000149011612],
[0.3035283386707306,0.26051977276802063,-0.10000000149011612],[0.316349595785141,0.24479162693023682,-0.10000000149011612],[0.10000000149011612,0.10000000149011612,-0.10000000149011612],
[0.10000000149011612,0.10000000149011612,-0.10000000149011612],[0.316349595785141,0.24479162693023682,-0.10000000149011612],[0.32835671305656433,0.2284335196018219,-0.10000000149011612],
[0.10000000149011612,0.10000000149011612,-0.10000000149011612],[0.32835671305656433,0.2284335196018219,-0.10000000149011612],[0.33951881527900696,0.2114875465631485,-0.10000000149011612],
[0.33951881527900696,0.2114875465631485,-0.10000000149011612],[0.34980714321136475,0.19399729371070862,-0.10000000149011612],[0.10000000149011612,0.10000000149011612,-0.10000000149011612],
[0.10000000149011612,0.10000000149011612,-0.10000000149011612],[0.34980714321136475,0.19399729371070862,-0.10000000149011612],[0.3591952919960022,0.17600780725479126,-0.10000000149011612],
[0.10000000149011612,0.10000000149011612,-0.10000000149011612],[0.3591952919960022,0.17600780725479126,-0.10000000149011612],[0.3676590323448181,0.15756535530090332,-0.10000000149011612],
[0.3676590323448181,0.15756535530090332,-0.10000000149011612],[0.3751766085624695,0.1387174278497696,-0.10000000149011612],[0.10000000149011612,0.10000000149011612,-0.10000000149011612],
[0.10000000149011612,0.10000000149011612,-0.10000000149011612],[0.3751766085624695,0.1387174278497696,-0.10000000149011612],[0.3817286491394043,0.11951249092817307,-0.10000000149011612],
[0.10000000149011612,0.10000000149011612,-0.10000000149011612],[0.3817286491394043,0.11951249092817307,-0.10000000149011612],[0.3872983455657959,0.10000000149011612,-0.10000000149011612],
[-0.10000000149011612,-0.3872983455657959,-0.10000000149011612],[-0.10000000149011612,-0.10000000149011612,-0.10000000149011612],[-0.07738155871629715,-0.4154737591743469,-0.07738155871629715],
[-0.07738155871629715,-0.4154737591743469,-0.07738155871629715],[-0.10000000149011612,-0.10000000149011612,-0.10000000149011612],[-0.053175415843725204,-0.44364917278289795,-0.053175415843725204],
[-0.053175415843725204,-0.44364917278289795,-0.053175415843725204],[-0.10000000149011612,-0.10000000149011612,-0.10000000149011612],[0,0,-9.048971124664316e-34],
[-0.053175415843725204,-0.44364917278289795,-0.053175415843725204],[0,0,-9.048971124664316e-34],[-0.02738156169652939,-0.471824586391449,-0.02738156169652939],
[-0.02738156169652939,-0.471824586391449,-0.02738156169652939],[0,0,-9.048971124664316e-34],[0,-0.5,-9.048971124664316e-34],
[-0.3872983455657959,-0.10000000149011612,-0.10000000149011612],[-0.4154737591743469,-0.07738155871629715,-0.07738155871629715],[-0.10000000149011612,-0.10000000149011612,-0.10000000149011612],
[-0.10000000149011612,-0.10000000149011612,-0.10000000149011612],[-0.4154737591743469,-0.07738155871629715,-0.07738155871629715],[-0.44364917278289795,-0.053175415843725204,-0.053175415843725204],
[-0.10000000149011612,-0.10000000149011612,-0.10000000149011612],[-0.44364917278289795,-0.053175415843725204,-0.053175415843725204],[0,0,-9.048971124664316e-34],
[0,0,-9.048971124664316e-34],[-0.44364917278289795,-0.053175415843725204,-0.053175415843725204],[-0.471824586391449,-0.02738156169652939,-0.02738156169652939],
[0,0,-9.048971124664316e-34],[-0.471824586391449,-0.02738156169652939,-0.02738156169652939],[-0.5,3.469446951953614e-17,-9.048971124664316e-34],
[-0.3817286491394043,-0.11951249092817307,-0.10000000149011612],[-0.4829629063606262,-0.129409521818161,2.7755575615628914e-16],[-0.3872983455657959,-0.10000000149011612,-0.10000000149011612],
[-0.3872983455657959,-0.10000000149011612,-0.10000000149011612],[-0.4829629063606262,-0.129409521818161,2.7755575615628914e-16],[-0.48907381296157837,-0.10395584255456924,2.7755575615628914e-16],
[-0.3872983455657959,-0.10000000149011612,-0.10000000149011612],[-0.48907381296157837,-0.10395584255456924,2.7755575615628914e-16],[-0.4154737591743469,-0.07738155871629715,-0.07738155871629715],
[-0.4154737591743469,-0.07738155871629715,-0.07738155871629715],[-0.48907381296157837,-0.10395584255456924,2.7755575615628914e-16],[-0.4938441812992096,-0.07821723073720932,2.7755575615628914e-16],
[-0.4154737591743469,-0.07738155871629715,-0.07738155871629715],[-0.4938441812992096,-0.07821723073720932,2.7755575615628914e-16],[-0.44364917278289795,-0.053175415843725204,-0.053175415843725204],
[-0.44364917278289795,-0.053175415843725204,-0.053175415843725204],[-0.4938441812992096,-0.07821723073720932,2.7755575615628914e-16],[-0.4972609579563141,-0.05226423218846321,2.7755575615628914e-16],
[-0.44364917278289795,-0.053175415843725204,-0.053175415843725204],[-0.4972609579563141,-0.05226423218846321,2.7755575615628914e-16],[-0.471824586391449,-0.02738156169652939,-0.02738156169652939],
[-0.471824586391449,-0.02738156169652939,-0.02738156169652939],[-0.4972609579563141,-0.05226423218846321,2.7755575615628914e-16],[-0.4993147552013397,-0.02616797760128975,2.7755575615628914e-16],
[-0.471824586391449,-0.02738156169652939,-0.02738156169652939],[-0.4993147552013397,-0.02616797760128975,2.7755575615628914e-16],[-0.5,3.469446951953614e-17,-9.048971124664316e-34],
[-0.4829629063606262,-0.129409521818161,2.7755575615628914e-16],[-0.3817286491394043,-0.11951249092817307,-0.10000000149011612],[-0.4755282700061798,-0.15450850129127502,2.7755575615628914e-16],
[-0.4755282700061798,-0.15450850129127502,2.7755575615628914e-16],[-0.3817286491394043,-0.11951249092817307,-0.10000000149011612],[-0.3751766085624695,-0.1387174278497696,-0.10000000149011612],
[-0.4755282700061798,-0.15450850129127502,2.7755575615628914e-16],[-0.3751766085624695,-0.1387174278497696,-0.10000000149011612],[-0.46679019927978516,-0.1791839748620987,2.7755575615628914e-16],
[-0.46679019927978516,-0.1791839748620987,2.7755575615628914e-16],[-0.3751766085624695,-0.1387174278497696,-0.10000000149011612],[-0.3676590323448181,-0.15756535530090332,-0.10000000149011612],
[-0.46679019927978516,-0.1791839748620987,2.7755575615628914e-16],[-0.3676590323448181,-0.15756535530090332,-0.10000000149011612],[-0.45677271485328674,-0.20336832106113434,2.7755575615628914e-16],
[-0.45677271485328674,-0.20336832106113434,2.7755575615628914e-16],[-0.3676590323448181,-0.15756535530090332,-0.10000000149011612],[-0.3591952919960022,-0.17600780725479126,-0.10000000149011612],
[-0.45677271485328674,-0.20336832106113434,2.7755575615628914e-16],[-0.3591952919960022,-0.17600780725479126,-0.10000000149011612],[-0.44550326466560364,-0.22699524462223053,2.7755575615628914e-16],
[-0.44550326466560364,-0.22699524462223053,2.7755575615628914e-16],[-0.3591952919960022,-0.17600780725479126,-0.10000000149011612],[-0.34980714321136475,-0.19399729371070862,-0.10000000149011612],
[-0.44550326466560364,-0.22699524462223053,2.7755575615628914e-16],[-0.34980714321136475,-0.19399729371070862,-0.10000000149011612],[-0.4330126941204071,-0.25,2.7755575615628914e-16],
[-0.4330126941204071,-0.25,2.7755575615628914e-16],[-0.34980714321136475,-0.19399729371070862,-0.10000000149011612],[-0.33951881527900696,-0.2114875465631485,-0.10000000149011612],
[-0.4330126941204071,-0.25,2.7755575615628914e-16],[-0.33951881527900696,-0.2114875465631485,-0.10000000149011612],[-0.419335275888443,-0.2723195254802704,2.7755575615628914e-16],
[-0.419335275888443,-0.2723195254802704,2.7755575615628914e-16],[-0.33951881527900696,-0.2114875465631485,-0.10000000149011612],[-0.32835671305656433,-0.2284335196018219,-0.10000000149011612],
[-0.419335275888443,-0.2723195254802704,2.7755575615628914e-16],[-0.32835671305656433,-0.2284335196018219,-0.10000000149011612],[-0.404508501291275,-0.29389262199401855,2.7755575615628914e-16],
[-0.404508501291275,-0.29389262199401855,2.7755575615628914e-16],[-0.32835671305656433,-0.2284335196018219,-0.10000000149011612],[-0.316349595785141,-0.24479162693023682,-0.10000000149011612],
[-0.404508501291275,-0.29389262199401855,2.7755575615628914e-16],[-0.316349595785141,-0.24479162693023682,-0.10000000149011612],[-0.3885729908943176,-0.3146601915359497,2.7755575615628914e-16],
[-0.3885729908943176,-0.3146601915359497,2.7755575615628914e-16],[-0.316349595785141,-0.24479162693023682,-0.10000000149011612],[-0.3035283386707306,-0.26051977276802063,-0.10000000149011612],
[-0.3885729908943176,-0.3146601915359497,2.7755575615628914e-16],[-0.3035283386707306,-0.26051977276802063,-0.10000000149011612],[-0.3715724050998688,-0.33456531167030334,2.7755575615628914e-16],
[-0.3715724050998688,-0.33456531167030334,2.7755575615628914e-16],[-0.3035283386707306,-0.26051977276802063,-0.10000000149011612],[-0.2899259626865387,-0.27557745575904846,-0.10000000149011612],
[-0.3715724050998688,-0.33456531167030334,2.7755575615628914e-16],[-0.2899259626865387,-0.27557745575904846,-0.10000000149011612],[-0.3535533845424652,-0.3535533845424652,2.7755575615628914e-16],
[-0.3535533845424652,-0.3535533845424652,2.7755575615628914e-16],[-0.2899259626865387,-0.27557745575904846,-0.10000000149011612],[-0.27557745575904846,-0.2899259626865387,-0.10000000149011612],
[-0.3535533845424652,-0.3535533845424652,2.7755575615628914e-16],[-0.27557745575904846,-0.2899259626865387,-0.10000000149011612],[-0.33456531167030334,-0.3715724050998688,2.7755575615628914e-16],
[-0.33456531167030334,-0.3715724050998688,2.7755575615628914e-16],[-0.27557745575904846,-0.2899259626865387,-0.10000000149011612],[-0.26051977276802063,-0.3035283386707306,-0.10000000149011612],
[-0.33456531167030334,-0.3715724050998688,2.7755575615628914e-16],[-0.26051977276802063,-0.3035283386707306,-0.10000000149011612],[-0.3146601915359497,-0.3885729908943176,2.7755575615628914e-16],
[-0.3146601915359497,-0.3885729908943176,2.7755575615628914e-16],[-0.26051977276802063,-0.3035283386707306,-0.10000000149011612],[-0.24479162693023682,-0.316349595785141,-0.10000000149011612],
[-0.3146601915359497,-0.3885729908943176,2.7755575615628914e-16],[-0.24479162693023682,-0.316349595785141,-0.10000000149011612],[-0.29389262199401855,-0.404508501291275,2.7755575615628914e-16],
[-0.29389262199401855,-0.404508501291275,2.7755575615628914e-16],[-0.24479162693023682,-0.316349595785141,-0.10000000149011612],[-0.2284335196018219,-0.32835671305656433,-0.10000000149011612],
[-0.29389262199401855,-0.404508501291275,2.7755575615628914e-16],[-0.2284335196018219,-0.32835671305656433,-0.10000000149011612],[-0.2723195254802704,-0.419335275888443,2.7755575615628914e-16],
[-0.2723195254802704,-0.419335275888443,2.7755575615628914e-16],[-0.2284335196018219,-0.32835671305656433,-0.10000000149011612],[-0.2114875465631485,-0.33951881527900696,-0.10000000149011612],
[-0.2723195254802704,-0.419335275888443,2.7755575615628914e-16],[-0.2114875465631485,-0.33951881527900696,-0.10000000149011612],[-0.25,-0.4330126941204071,2.7755575615628914e-16],
[-0.25,-0.4330126941204071,2.7755575615628914e-16],[-0.2114875465631485,-0.33951881527900696,-0.10000000149011612],[-0.19399729371070862,-0.34980714321136475,-0.10000000149011612],
[-0.25,-0.4330126941204071,2.7755575615628914e-16],[-0.19399729371070862,-0.34980714321136475,-0.10000000149011612],[-0.22699524462223053,-0.44550326466560364,2.7755575615628914e-16],
[-0.22699524462223053,-0.44550326466560364,2.7755575615628914e-16],[-0.19399729371070862,-0.34980714321136475,-0.10000000149011612],[-0.17600780725479126,-0.3591952919960022,-0.10000000149011612],
[-0.22699524462223053,-0.44550326466560364,2.7755575615628914e-16],[-0.17600780725479126,-0.3591952919960022,-0.10000000149011612],[-0.20336832106113434,-0.45677271485328674,2.7755575615628914e-16],
[-0.20336832106113434,-0.45677271485328674,2.7755575615628914e-16],[-0.17600780725479126,-0.3591952919960022,-0.10000000149011612],[-0.15756535530090332,-0.3676590323448181,-0.10000000149011612],
[-0.20336832106113434,-0.45677271485328674,2.7755575615628914e-16],[-0.15756535530090332,-0.3676590323448181,-0.10000000149011612],[-0.1791839748620987,-0.46679019927978516,2.7755575615628914e-16],
[-0.1791839748620987,-0.46679019927978516,2.7755575615628914e-16],[-0.15756535530090332,-0.3676590323448181,-0.10000000149011612],[-0.1387174278497696,-0.3751766085624695,-0.10000000149011612],
[-0.1791839748620987,-0.46679019927978516,2.7755575615628914e-16],[-0.1387174278497696,-0.3751766085624695,-0.10000000149011612],[-0.15450850129127502,-0.4755282700061798,2.7755575615628914e-16],
[-0.15450850129127502,-0.4755282700061798,2.7755575615628914e-16],[-0.1387174278497696,-0.3751766085624695,-0.10000000149011612],[-0.11951249092817307,-0.3817286491394043,-0.10000000149011612],
[-0.15450850129127502,-0.4755282700061798,2.7755575615628914e-16],[-0.11951249092817307,-0.3817286491394043,-0.10000000149011612],[-0.129409521818161,-0.4829629063606262,2.7755575615628914e-16],
[-0.129409521818161,-0.4829629063606262,2.7755575615628914e-16],[-0.11951249092817307,-0.3817286491394043,-0.10000000149011612],[-0.10000000149011612,-0.3872983455657959,-0.10000000149011612],
[-0.129409521818161,-0.4829629063606262,2.7755575615628914e-16],[-0.10000000149011612,-0.3872983455657959,-0.10000000149011612],[-0.10395584255456924,-0.48907381296157837,2.7755575615628914e-16],
[-0.10395584255456924,-0.48907381296157837,2.7755575615628914e-16],[-0.10000000149011612,-0.3872983455657959,-0.10000000149011612],[-0.07738155871629715,-0.4154737591743469,-0.07738155871629715],
[-0.10395584255456924,-0.48907381296157837,2.7755575615628914e-16],[-0.07738155871629715,-0.4154737591743469,-0.07738155871629715],[-0.07821723073720932,-0.4938441812992096,2.7755575615628914e-16],
[-0.07821723073720932,-0.4938441812992096,2.7755575615628914e-16],[-0.07738155871629715,-0.4154737591743469,-0.07738155871629715],[-0.053175415843725204,-0.44364917278289795,-0.053175415843725204],
[-0.07821723073720932,-0.4938441812992096,2.7755575615628914e-16],[-0.053175415843725204,-0.44364917278289795,-0.053175415843725204],[-0.05226423218846321,-0.4972609579563141,2.7755575615628914e-16],
[-0.05226423218846321,-0.4972609579563141,2.7755575615628914e-16],[-0.053175415843725204,-0.44364917278289795,-0.053175415843725204],[-0.02738156169652939,-0.471824586391449,-0.02738156169652939],
[-0.05226423218846321,-0.4972609579563141,2.7755575615628914e-16],[-0.02738156169652939,-0.471824586391449,-0.02738156169652939],[-0.02616797760128975,-0.4993147552013397,2.7755575615628914e-16],
[-0.02616797760128975,-0.4993147552013397,2.7755575615628914e-16],[-0.02738156169652939,-0.471824586391449,-0.02738156169652939],[0,-0.5,-9.048971124664316e-34],
[-0.10000000149011612,-0.3872983455657959,-0.10000000149011612],[-0.11951249092817307,-0.3817286491394043,-0.10000000149011612],[-0.10000000149011612,-0.10000000149011612,-0.10000000149011612],
[-0.10000000149011612,-0.10000000149011612,-0.10000000149011612],[-0.11951249092817307,-0.3817286491394043,-0.10000000149011612],[-0.1387174278497696,-0.3751766085624695,-0.10000000149011612],
[-0.10000000149011612,-0.10000000149011612,-0.10000000149011612],[-0.1387174278497696,-0.3751766085624695,-0.10000000149011612],[-0.15756535530090332,-0.3676590323448181,-0.10000000149011612],
[-0.15756535530090332,-0.3676590323448181,-0.10000000149011612],[-0.17600780725479126,-0.3591952919960022,-0.10000000149011612],[-0.10000000149011612,-0.10000000149011612,-0.10000000149011612],
[-0.10000000149011612,-0.10000000149011612,-0.10000000149011612],[-0.17600780725479126,-0.3591952919960022,-0.10000000149011612],[-0.19399729371070862,-0.34980714321136475,-0.10000000149011612],
[-0.10000000149011612,-0.10000000149011612,-0.10000000149011612],[-0.19399729371070862,-0.34980714321136475,-0.10000000149011612],[-0.2114875465631485,-0.33951881527900696,-0.10000000149011612],
[-0.2114875465631485,-0.33951881527900696,-0.10000000149011612],[-0.2284335196018219,-0.32835671305656433,-0.10000000149011612],[-0.10000000149011612,-0.10000000149011612,-0.10000000149011612],
[-0.10000000149011612,-0.10000000149011612,-0.10000000149011612],[-0.2284335196018219,-0.32835671305656433,-0.10000000149011612],[-0.24479162693023682,-0.316349595785141,-0.10000000149011612],
[-0.10000000149011612,-0.10000000149011612,-0.10000000149011612],[-0.24479162693023682,-0.316349595785141,-0.10000000149011612],[-0.26051977276802063,-0.3035283386707306,-0.10000000149011612],
[-0.26051977276802063,-0.3035283386707306,-0.10000000149011612],[-0.27557745575904846,-0.2899259626865387,-0.10000000149011612],[-0.10000000149011612,-0.10000000149011612,-0.10000000149011612],
[-0.10000000149011612,-0.10000000149011612,-0.10000000149011612],[-0.27557745575904846,-0.2899259626865387,-0.10000000149011612],[-0.2899259626865387,-0.27557745575904846,-0.10000000149011612],
[-0.10000000149011612,-0.10000000149011612,-0.10000000149011612],[-0.2899259626865387,-0.27557745575904846,-0.10000000149011612],[-0.3035283386707306,-0.26051977276802063,-0.10000000149011612],
[-0.3035283386707306,-0.26051977276802063,-0.10000000149011612],[-0.316349595785141,-0.24479162693023682,-0.10000000149011612],[-0.10000000149011612,-0.10000000149011612,-0.10000000149011612],
[-0.10000000149011612,-0.10000000149011612,-0.10000000149011612],[-0.316349595785141,-0.24479162693023682,-0.10000000149011612],[-0.32835671305656433,-0.2284335196018219,-0.10000000149011612],
[-0.10000000149011612,-0.10000000149011612,-0.10000000149011612],[-0.32835671305656433,-0.2284335196018219,-0.10000000149011612],[-0.33951881527900696,-0.2114875465631485,-0.10000000149011612],
[-0.33951881527900696,-0.2114875465631485,-0.10000000149011612],[-0.34980714321136475,-0.19399729371070862,-0.10000000149011612],[-0.10000000149011612,-0.10000000149011612,-0.10000000149011612],
[-0.10000000149011612,-0.10000000149011612,-0.10000000149011612],[-0.34980714321136475,-0.19399729371070862,-0.10000000149011612],[-0.3591952919960022,-0.17600780725479126,-0.10000000149011612],
[-0.10000000149011612,-0.10000000149011612,-0.10000000149011612],[-0.3591952919960022,-0.17600780725479126,-0.10000000149011612],[-0.3676590323448181,-0.15756535530090332,-0.10000000149011612],
[-0.3676590323448181,-0.15756535530090332,-0.10000000149011612],[-0.3751766085624695,-0.1387174278497696,-0.10000000149011612],[-0.10000000149011612,-0.10000000149011612,-0.10000000149011612],
[-0.10000000149011612,-0.10000000149011612,-0.10000000149011612],[-0.3751766085624695,-0.1387174278497696,-0.10000000149011612],[-0.3817286491394043,-0.11951249092817307,-0.10000000149011612],
[-0.10000000149011612,-0.10000000149011612,-0.10000000149011612],[-0.3817286491394043,-0.11951249092817307,-0.10000000149011612],[-0.3872983455657959,-0.10000000149011612,-0.10000000149011612],
[8.5,-236.17918395996094,2.200000047683716],[8.5,-238.82081604003906,2.200000047683716],[8.5,-236.17918395996094,1],
[8.5,-236.17918395996094,1],[8.5,-238.82081604003906,2.200000047683716],[8.5,-238.82081604003906,1],
[8.5,-236.17918395996094,1],[8.5,-238.82081604003906,1],[8.5,-233.97918701171875,2.7755575615628914e-16],
[8.5,-233.97918701171875,2.7755575615628914e-16],[8.5,-238.82081604003906,1],[8.5,-241.02081298828125,2.7755575615628914e-16],
[8.5,-241.02081298828125,2.7755575615628914e-16],[8.5,-238.82081604003906,1],[8.5,-241.02081298828125,1],
[8.5,-233.97918701171875,2.7755575615628914e-16],[8.5,-233.97918701171875,1],[8.5,-236.17918395996094,1],
[8.5,-233.97918701171875,1.899999976158142],[8.5,-233.97918701171875,1],[7,-232.47918701171875,0.4000000059604645],
[7,-232.47918701171875,0.4000000059604645],[8.5,-233.97918701171875,1],[8.5,-233.97918701171875,2.7755575615628914e-16],
[7,-232.47918701171875,0.4000000059604645],[8.5,-233.97918701171875,2.7755575615628914e-16],[7,-232.47918701171875,2.7755575615628914e-16],
[8.5,-233.97918701171875,2.200000047683716],[9.300000190734863,-234.77919006347656,2.200000047683716],[8.5,-233.97918701171875,1.899999976158142],
[8.5,-233.97918701171875,1.899999976158142],[9.300000190734863,-234.77919006347656,2.200000047683716],[9.300000190734863,-234.77919006347656,1.7999999523162842],
[8.5,-233.97918701171875,1.899999976158142],[9.300000190734863,-234.77919006347656,1.7999999523162842],[8.5,-233.97918701171875,1],
[9.300000190734863,-215.22080993652344,1.7999999523162842],[8.5,-216.02081298828125,1.899999976158142],[8.5,-216.02081298828125,1],
[8.5,-216.02081298828125,1],[8.5,-216.02081298828125,1.899999976158142],[7,-217.52081298828125,0.4000000059604645],
[8.5,-216.02081298828125,1],[7,-217.52081298828125,0.4000000059604645],[8.5,-216.02081298828125,2.7755575615628914e-16],
[8.5,-216.02081298828125,2.7755575615628914e-16],[7,-217.52081298828125,0.4000000059604645],[7,-217.52081298828125,2.7755575615628914e-16],
[9.300000190734863,-215.22080993652344,1.7999999523162842],[9.300000190734863,-215.22080993652344,2.200000047683716],[8.5,-216.02081298828125,1.899999976158142],
[8.5,-216.02081298828125,1.899999976158142],[9.300000190734863,-215.22080993652344,2.200000047683716],[8.5,-216.02081298828125,2.200000047683716],
[8.5,-211.17918395996094,2.200000047683716],[8.5,-213.82081604003906,2.200000047683716],[8.5,-211.17918395996094,1],
[8.5,-211.17918395996094,1],[8.5,-213.82081604003906,2.200000047683716],[8.5,-213.82081604003906,1],
[8.5,-211.17918395996094,1],[8.5,-213.82081604003906,1],[8.5,-208.97918701171875,2.7755575615628914e-16],
[8.5,-208.97918701171875,2.7755575615628914e-16],[8.5,-213.82081604003906,1],[8.5,-216.02081298828125,2.7755575615628914e-16],
[8.5,-216.02081298828125,2.7755575615628914e-16],[8.5,-213.82081604003906,1],[8.5,-216.02081298828125,1],
[8.5,-208.97918701171875,2.7755575615628914e-16],[8.5,-208.97918701171875,1],[8.5,-211.17918395996094,1],
[-9.300000190734863,-234.77919006347656,1.7999999523162842],[-8.5,-233.97918701171875,1.899999976158142],[-8.5,-233.97918701171875,1],
[-8.5,-233.97918701171875,1],[-8.5,-233.97918701171875,1.899999976158142],[-7,-232.47918701171875,0.4000000059604645],
[-8.5,-233.97918701171875,1],[-7,-232.47918701171875,0.4000000059604645],[-8.5,-233.97918701171875,2.7755575615628914e-16],
[-8.5,-233.97918701171875,2.7755575615628914e-16],[-7,-232.47918701171875,0.4000000059604645],[-7,-232.47918701171875,2.7755575615628914e-16],
[-9.300000190734863,-234.77919006347656,1.7999999523162842],[-9.300000190734863,-234.77919006347656,2.200000047683716],[-8.5,-233.97918701171875,1.899999976158142],
[-8.5,-233.97918701171875,1.899999976158142],[-9.300000190734863,-234.77919006347656,2.200000047683716],[-8.5,-233.97918701171875,2.200000047683716],
[9.300000190734863,-190.22080993652344,1.7999999523162842],[8.5,-191.02081298828125,1.899999976158142],[8.5,-191.02081298828125,1],
[8.5,-191.02081298828125,1],[8.5,-191.02081298828125,1.899999976158142],[7,-192.52081298828125,0.4000000059604645],
[8.5,-191.02081298828125,1],[7,-192.52081298828125,0.4000000059604645],[8.5,-191.02081298828125,2.7755575615628914e-16],
[8.5,-191.02081298828125,2.7755575615628914e-16],[7,-192.52081298828125,0.4000000059604645],[7,-192.52081298828125,2.7755575615628914e-16],
[9.300000190734863,-190.22080993652344,1.7999999523162842],[9.300000190734863,-190.22080993652344,2.200000047683716],[8.5,-191.02081298828125,1.899999976158142],
[8.5,-191.02081298828125,1.899999976158142],[9.300000190734863,-190.22080993652344,2.200000047683716],[8.5,-191.02081298828125,2.200000047683716],
[8.5,-186.17918395996094,2.200000047683716],[8.5,-188.82081604003906,2.200000047683716],[8.5,-186.17918395996094,1],
[8.5,-186.17918395996094,1],[8.5,-188.82081604003906,2.200000047683716],[8.5,-188.82081604003906,1],
[8.5,-186.17918395996094,1],[8.5,-188.82081604003906,1],[8.5,-183.97918701171875,2.7755575615628914e-16],
[8.5,-183.97918701171875,2.7755575615628914e-16],[8.5,-188.82081604003906,1],[8.5,-191.02081298828125,2.7755575615628914e-16],
[8.5,-191.02081298828125,2.7755575615628914e-16],[8.5,-188.82081604003906,1],[8.5,-191.02081298828125,1],
[8.5,-183.97918701171875,2.7755575615628914e-16],[8.5,-183.97918701171875,1],[8.5,-186.17918395996094,1],
[-9.300000190734863,-209.77919006347656,1.7999999523162842],[-8.5,-208.97918701171875,1.899999976158142],[-8.5,-208.97918701171875,1],
[-8.5,-208.97918701171875,1],[-8.5,-208.97918701171875,1.899999976158142],[-7,-207.47918701171875,0.4000000059604645],
[-8.5,-208.97918701171875,1],[-7,-207.47918701171875,0.4000000059604645],[-8.5,-208.97918701171875,2.7755575615628914e-16],
[-8.5,-208.97918701171875,2.7755575615628914e-16],[-7,-207.47918701171875,0.4000000059604645],[-7,-207.47918701171875,2.7755575615628914e-16],
[-9.300000190734863,-209.77919006347656,1.7999999523162842],[-9.300000190734863,-209.77919006347656,2.200000047683716],[-8.5,-208.97918701171875,1.899999976158142],
[-8.5,-208.97918701171875,1.899999976158142],[-9.300000190734863,-209.77919006347656,2.200000047683716],[-8.5,-208.97918701171875,2.200000047683716],
[9.300000190734863,-165.22080993652344,1.7999999523162842],[8.5,-166.02081298828125,1.899999976158142],[8.5,-166.02081298828125,1],
[8.5,-166.02081298828125,1],[8.5,-166.02081298828125,1.899999976158142],[7,-167.52081298828125,0.4000000059604645],
[8.5,-166.02081298828125,1],[7,-167.52081298828125,0.4000000059604645],[8.5,-166.02081298828125,2.7755575615628914e-16],
[8.5,-166.02081298828125,2.7755575615628914e-16],[7,-167.52081298828125,0.4000000059604645],[7,-167.52081298828125,2.7755575615628914e-16],
[9.300000190734863,-165.22080993652344,1.7999999523162842],[9.300000190734863,-165.22080993652344,2.200000047683716],[8.5,-166.02081298828125,1.899999976158142],
[8.5,-166.02081298828125,1.899999976158142],[9.300000190734863,-165.22080993652344,2.200000047683716],[8.5,-166.02081298828125,2.200000047683716],
[8.5,-161.17918395996094,2.200000047683716],[8.5,-163.82081604003906,2.200000047683716],[8.5,-161.17918395996094,1],
[8.5,-161.17918395996094,1],[8.5,-163.82081604003906,2.200000047683716],[8.5,-163.82081604003906,1],
[8.5,-161.17918395996094,1],[8.5,-163.82081604003906,1],[8.5,-158.97918701171875,2.7755575615628914e-16],
[8.5,-158.97918701171875,2.7755575615628914e-16],[8.5,-163.82081604003906,1],[8.5,-166.02081298828125,2.7755575615628914e-16],
[8.5,-166.02081298828125,2.7755575615628914e-16],[8.5,-163.82081604003906,1],[8.5,-166.02081298828125,1],
[8.5,-158.97918701171875,2.7755575615628914e-16],[8.5,-158.97918701171875,1],[8.5,-161.17918395996094,1],
[-9.300000190734863,-184.77919006347656,1.7999999523162842],[-8.5,-183.97918701171875,1.899999976158142],[-8.5,-183.97918701171875,1],
[-8.5,-183.97918701171875,1],[-8.5,-183.97918701171875,1.899999976158142],[-7,-182.47918701171875,0.4000000059604645],
[-8.5,-183.97918701171875,1],[-7,-182.47918701171875,0.4000000059604645],[-8.5,-183.97918701171875,2.7755575615628914e-16],
[-8.5,-183.97918701171875,2.7755575615628914e-16],[-7,-182.47918701171875,0.4000000059604645],[-7,-182.47918701171875,2.7755575615628914e-16],
[-9.300000190734863,-184.77919006347656,1.7999999523162842],[-9.300000190734863,-184.77919006347656,2.200000047683716],[-8.5,-183.97918701171875,1.899999976158142],
[-8.5,-183.97918701171875,1.899999976158142],[-9.300000190734863,-184.77919006347656,2.200000047683716],[-8.5,-183.97918701171875,2.200000047683716],
[9.300000190734863,-140.22080993652344,1.7999999523162842],[8.5,-141.02081298828125,1.899999976158142],[8.5,-141.02081298828125,1],
[8.5,-141.02081298828125,1],[8.5,-141.02081298828125,1.899999976158142],[7,-142.52081298828125,0.4000000059604645],
[8.5,-141.02081298828125,1],[7,-142.52081298828125,0.4000000059604645],[8.5,-141.02081298828125,2.7755575615628914e-16],
[8.5,-141.02081298828125,2.7755575615628914e-16],[7,-142.52081298828125,0.4000000059604645],[7,-142.52081298828125,2.7755575615628914e-16],
[9.300000190734863,-140.22080993652344,1.7999999523162842],[9.300000190734863,-140.22080993652344,2.200000047683716],[8.5,-141.02081298828125,1.899999976158142],
[8.5,-141.02081298828125,1.899999976158142],[9.300000190734863,-140.22080993652344,2.200000047683716],[8.5,-141.02081298828125,2.200000047683716],
[8.5,-136.17918395996094,2.200000047683716],[8.5,-138.82081604003906,2.200000047683716],[8.5,-136.17918395996094,1],
[8.5,-136.17918395996094,1],[8.5,-138.82081604003906,2.200000047683716],[8.5,-138.82081604003906,1],
[8.5,-136.17918395996094,1],[8.5,-138.82081604003906,1],[8.5,-133.97918701171875,2.7755575615628914e-16],
[8.5,-133.97918701171875,2.7755575615628914e-16],[8.5,-138.82081604003906,1],[8.5,-141.02081298828125,2.7755575615628914e-16],
[8.5,-141.02081298828125,2.7755575615628914e-16],[8.5,-138.82081604003906,1],[8.5,-141.02081298828125,1],
[8.5,-133.97918701171875,2.7755575615628914e-16],[8.5,-133.97918701171875,1],[8.5,-136.17918395996094,1],
[-9.300000190734863,-159.77919006347656,1.7999999523162842],[-8.5,-158.97918701171875,1.899999976158142],[-8.5,-158.97918701171875,1],
[-8.5,-158.97918701171875,1],[-8.5,-158.97918701171875,1.899999976158142],[-7,-157.47918701171875,0.4000000059604645],
[-8.5,-158.97918701171875,1],[-7,-157.47918701171875,0.4000000059604645],[-8.5,-158.97918701171875,2.7755575615628914e-16],
[-8.5,-158.97918701171875,2.7755575615628914e-16],[-7,-157.47918701171875,0.4000000059604645],[-7,-157.47918701171875,2.7755575615628914e-16],
[-9.300000190734863,-159.77919006347656,1.7999999523162842],[-9.300000190734863,-159.77919006347656,2.200000047683716],[-8.5,-158.97918701171875,1.899999976158142],
[-8.5,-158.97918701171875,1.899999976158142],[-9.300000190734863,-159.77919006347656,2.200000047683716],[-8.5,-158.97918701171875,2.200000047683716],
[9.300000190734863,-115.22081756591797,1.7999999523162842],[8.5,-116.02081298828125,1.899999976158142],[8.5,-116.02081298828125,1],
[8.5,-116.02081298828125,1],[8.5,-116.02081298828125,1.899999976158142],[7,-117.52081298828125,0.4000000059604645],
[8.5,-116.02081298828125,1],[7,-117.52081298828125,0.4000000059604645],[8.5,-116.02081298828125,2.7755575615628914e-16],
[8.5,-116.02081298828125,2.7755575615628914e-16],[7,-117.52081298828125,0.4000000059604645],[7,-117.52081298828125,2.7755575615628914e-16],
[9.300000190734863,-115.22081756591797,1.7999999523162842],[9.300000190734863,-115.22081756591797,2.200000047683716],[8.5,-116.02081298828125,1.899999976158142],
[8.5,-116.02081298828125,1.899999976158142],[9.300000190734863,-115.22081756591797,2.200000047683716],[8.5,-116.02081298828125,2.200000047683716],
[8.5,-111.17918395996094,2.200000047683716],[8.5,-113.82081604003906,2.200000047683716],[8.5,-111.17918395996094,1],
[8.5,-111.17918395996094,1],[8.5,-113.82081604003906,2.200000047683716],[8.5,-113.82081604003906,1],
[8.5,-111.17918395996094,1],[8.5,-113.82081604003906,1],[8.5,-108.97918701171875,2.7755575615628914e-16],
[8.5,-108.97918701171875,2.7755575615628914e-16],[8.5,-113.82081604003906,1],[8.5,-116.02081298828125,2.7755575615628914e-16],
[8.5,-116.02081298828125,2.7755575615628914e-16],[8.5,-113.82081604003906,1],[8.5,-116.02081298828125,1],
[8.5,-108.97918701171875,2.7755575615628914e-16],[8.5,-108.97918701171875,1],[8.5,-111.17918395996094,1],
[-9.300000190734863,-134.77919006347656,1.7999999523162842],[-8.5,-133.97918701171875,1.899999976158142],[-8.5,-133.97918701171875,1],
[-8.5,-133.97918701171875,1],[-8.5,-133.97918701171875,1.899999976158142],[-7,-132.47918701171875,0.4000000059604645],
[-8.5,-133.97918701171875,1],[-7,-132.47918701171875,0.4000000059604645],[-8.5,-133.97918701171875,2.7755575615628914e-16],
[-8.5,-133.97918701171875,2.7755575615628914e-16],[-7,-132.47918701171875,0.4000000059604645],[-7,-132.47918701171875,2.7755575615628914e-16],
[-9.300000190734863,-134.77919006347656,1.7999999523162842],[-9.300000190734863,-134.77919006347656,2.200000047683716],[-8.5,-133.97918701171875,1.899999976158142],
[-8.5,-133.97918701171875,1.899999976158142],[-9.300000190734863,-134.77919006347656,2.200000047683716],[-8.5,-133.97918701171875,2.200000047683716],
[9.300000190734863,-90.22081756591797,1.7999999523162842],[8.5,-91.02081298828125,1.899999976158142],[8.5,-91.02081298828125,1],
[8.5,-91.02081298828125,1],[8.5,-91.02081298828125,1.899999976158142],[7,-92.52081298828125,0.4000000059604645],
[8.5,-91.02081298828125,1],[7,-92.52081298828125,0.4000000059604645],[8.5,-91.02081298828125,2.7755575615628914e-16],
[8.5,-91.02081298828125,2.7755575615628914e-16],[7,-92.52081298828125,0.4000000059604645],[7,-92.52081298828125,2.7755575615628914e-16],
[9.300000190734863,-90.22081756591797,1.7999999523162842],[9.300000190734863,-90.22081756591797,2.200000047683716],[8.5,-91.02081298828125,1.899999976158142],
[8.5,-91.02081298828125,1.899999976158142],[9.300000190734863,-90.22081756591797,2.200000047683716],[8.5,-91.02081298828125,2.200000047683716],
[8.5,-86.17918395996094,2.200000047683716],[8.5,-88.82081604003906,2.200000047683716],[8.5,-86.17918395996094,1],
[8.5,-86.17918395996094,1],[8.5,-88.82081604003906,2.200000047683716],[8.5,-88.82081604003906,1],
[8.5,-86.17918395996094,1],[8.5,-88.82081604003906,1],[8.5,-83.97918701171875,2.7755575615628914e-16],
[8.5,-83.97918701171875,2.7755575615628914e-16],[8.5,-88.82081604003906,1],[8.5,-91.02081298828125,2.7755575615628914e-16],
[8.5,-91.02081298828125,2.7755575615628914e-16],[8.5,-88.82081604003906,1],[8.5,-91.02081298828125,1],
[8.5,-83.97918701171875,2.7755575615628914e-16],[8.5,-83.97918701171875,1],[8.5,-86.17918395996094,1],
[-9.300000190734863,-109.77918243408203,1.7999999523162842],[-8.5,-108.97918701171875,1.899999976158142],[-8.5,-108.97918701171875,1],
[-8.5,-108.97918701171875,1],[-8.5,-108.97918701171875,1.899999976158142],[-7,-107.47918701171875,0.4000000059604645],
[-8.5,-108.97918701171875,1],[-7,-107.47918701171875,0.4000000059604645],[-8.5,-108.97918701171875,2.7755575615628914e-16],
[-8.5,-108.97918701171875,2.7755575615628914e-16],[-7,-107.47918701171875,0.4000000059604645],[-7,-107.47918701171875,2.7755575615628914e-16],
[-9.300000190734863,-109.77918243408203,1.7999999523162842],[-9.300000190734863,-109.77918243408203,2.200000047683716],[-8.5,-108.97918701171875,1.899999976158142],
[-8.5,-108.97918701171875,1.899999976158142],[-9.300000190734863,-109.77918243408203,2.200000047683716],[-8.5,-108.97918701171875,2.200000047683716],
[9.300000190734863,-65.22081756591797,1.7999999523162842],[8.5,-66.02081298828125,1.899999976158142],[8.5,-66.02081298828125,1],
[8.5,-66.02081298828125,1],[8.5,-66.02081298828125,1.899999976158142],[7,-67.52081298828125,0.4000000059604645],
[8.5,-66.02081298828125,1],[7,-67.52081298828125,0.4000000059604645],[8.5,-66.02081298828125,2.7755575615628914e-16],
[8.5,-66.02081298828125,2.7755575615628914e-16],[7,-67.52081298828125,0.4000000059604645],[7,-67.52081298828125,2.7755575615628914e-16],
[9.300000190734863,-65.22081756591797,1.7999999523162842],[9.300000190734863,-65.22081756591797,2.200000047683716],[8.5,-66.02081298828125,1.899999976158142],
[8.5,-66.02081298828125,1.899999976158142],[9.300000190734863,-65.22081756591797,2.200000047683716],[8.5,-66.02081298828125,2.200000047683716],
[8.5,-61.17918395996094,2.200000047683716],[8.5,-63.82081604003906,2.200000047683716],[8.5,-61.17918395996094,1],
[8.5,-61.17918395996094,1],[8.5,-63.82081604003906,2.200000047683716],[8.5,-63.82081604003906,1],
[8.5,-61.17918395996094,1],[8.5,-63.82081604003906,1],[8.5,-58.979183197021484,2.7755575615628914e-16],
[8.5,-58.979183197021484,2.7755575615628914e-16],[8.5,-63.82081604003906,1],[8.5,-66.02081298828125,2.7755575615628914e-16],
[8.5,-66.02081298828125,2.7755575615628914e-16],[8.5,-63.82081604003906,1],[8.5,-66.02081298828125,1],
[8.5,-58.979183197021484,2.7755575615628914e-16],[8.5,-58.979183197021484,1],[8.5,-61.17918395996094,1],
[-9.300000190734863,-84.77918243408203,1.7999999523162842],[-8.5,-83.97918701171875,1.899999976158142],[-8.5,-83.97918701171875,1],
[-8.5,-83.97918701171875,1],[-8.5,-83.97918701171875,1.899999976158142],[-7,-82.47918701171875,0.4000000059604645],
[-8.5,-83.97918701171875,1],[-7,-82.47918701171875,0.4000000059604645],[-8.5,-83.97918701171875,2.7755575615628914e-16],
[-8.5,-83.97918701171875,2.7755575615628914e-16],[-7,-82.47918701171875,0.4000000059604645],[-7,-82.47918701171875,2.7755575615628914e-16],
[-9.300000190734863,-84.77918243408203,1.7999999523162842],[-9.300000190734863,-84.77918243408203,2.200000047683716],[-8.5,-83.97918701171875,1.899999976158142],
[-8.5,-83.97918701171875,1.899999976158142],[-9.300000190734863,-84.77918243408203,2.200000047683716],[-8.5,-83.97918701171875,2.200000047683716],
[9.300000190734863,-40.2208137512207,1.7999999523162842],[8.5,-41.020816802978516,1.899999976158142],[8.5,-41.020816802978516,1],
[8.5,-41.020816802978516,1],[8.5,-41.020816802978516,1.899999976158142],[7,-42.520816802978516,0.4000000059604645],
[8.5,-41.020816802978516,1],[7,-42.520816802978516,0.4000000059604645],[8.5,-41.020816802978516,2.7755575615628914e-16],
[8.5,-41.020816802978516,2.7755575615628914e-16],[7,-42.520816802978516,0.4000000059604645],[7,-42.520816802978516,2.7755575615628914e-16],
[9.300000190734863,-40.2208137512207,1.7999999523162842],[9.300000190734863,-40.2208137512207,2.200000047683716],[8.5,-41.020816802978516,1.899999976158142],
[8.5,-41.020816802978516,1.899999976158142],[9.300000190734863,-40.2208137512207,2.200000047683716],[8.5,-41.020816802978516,2.200000047683716],
[8.5,-36.17918395996094,2.200000047683716],[8.5,-38.82081604003906,2.200000047683716],[8.5,-36.17918395996094,1],
[8.5,-36.17918395996094,1],[8.5,-38.82081604003906,2.200000047683716],[8.5,-38.82081604003906,1],
[8.5,-36.17918395996094,1],[8.5,-38.82081604003906,1],[8.5,-33.979183197021484,2.7755575615628914e-16],
[8.5,-33.979183197021484,2.7755575615628914e-16],[8.5,-38.82081604003906,1],[8.5,-41.020816802978516,2.7755575615628914e-16],
[8.5,-41.020816802978516,2.7755575615628914e-16],[8.5,-38.82081604003906,1],[8.5,-41.020816802978516,1],
[8.5,-33.979183197021484,2.7755575615628914e-16],[8.5,-33.979183197021484,1],[8.5,-36.17918395996094,1],
[-9.300000190734863,-59.7791862487793,1.7999999523162842],[-8.5,-58.979183197021484,1.899999976158142],[-8.5,-58.979183197021484,1],
[-8.5,-58.979183197021484,1],[-8.5,-58.979183197021484,1.899999976158142],[-7,-57.479183197021484,0.4000000059604645],
[-8.5,-58.979183197021484,1],[-7,-57.479183197021484,0.4000000059604645],[-8.5,-58.979183197021484,2.7755575615628914e-16],
[-8.5,-58.979183197021484,2.7755575615628914e-16],[-7,-57.479183197021484,0.4000000059604645],[-7,-57.479183197021484,2.7755575615628914e-16],
[-9.300000190734863,-59.7791862487793,1.7999999523162842],[-9.300000190734863,-59.7791862487793,2.200000047683716],[-8.5,-58.979183197021484,1.899999976158142],
[-8.5,-58.979183197021484,1.899999976158142],[-9.300000190734863,-59.7791862487793,2.200000047683716],[-8.5,-58.979183197021484,2.200000047683716],
[9.300000190734863,-15.220815658569336,1.7999999523162842],[8.5,-16.020814895629883,1.899999976158142],[8.5,-16.020814895629883,1],
[8.5,-16.020814895629883,1],[8.5,-16.020814895629883,1.899999976158142],[7,-17.520814895629883,0.4000000059604645],
[8.5,-16.020814895629883,1],[7,-17.520814895629883,0.4000000059604645],[8.5,-16.020814895629883,2.7755575615628914e-16],
[8.5,-16.020814895629883,2.7755575615628914e-16],[7,-17.520814895629883,0.4000000059604645],[7,-17.520814895629883,2.7755575615628914e-16],
[9.300000190734863,-15.220815658569336,1.7999999523162842],[9.300000190734863,-15.220815658569336,2.200000047683716],[8.5,-16.020814895629883,1.899999976158142],
[8.5,-16.020814895629883,1.899999976158142],[9.300000190734863,-15.220815658569336,2.200000047683716],[8.5,-16.020814895629883,2.200000047683716],
[8.5,-11.179184913635254,2.200000047683716],[8.5,-13.820815086364746,2.200000047683716],[8.5,-11.179184913635254,1],
[8.5,-11.179184913635254,1],[8.5,-13.820815086364746,2.200000047683716],[8.5,-13.820815086364746,1],
[8.5,-11.179184913635254,1],[8.5,-13.820815086364746,1],[8.5,-8.979185104370117,2.7755575615628914e-16],
[8.5,-8.979185104370117,2.7755575615628914e-16],[8.5,-13.820815086364746,1],[8.5,-16.020814895629883,2.7755575615628914e-16],
[8.5,-16.020814895629883,2.7755575615628914e-16],[8.5,-13.820815086364746,1],[8.5,-16.020814895629883,1],
[8.5,-8.979185104370117,2.7755575615628914e-16],[8.5,-8.979185104370117,1],[8.5,-11.179184913635254,1],
[8.5,-8.979185104370117,1.899999976158142],[8.5,-8.979185104370117,1],[7,-7.479184627532959,0.4000000059604645],
[7,-7.479184627532959,0.4000000059604645],[8.5,-8.979185104370117,1],[8.5,-8.979185104370117,2.7755575615628914e-16],
[7,-7.479184627532959,0.4000000059604645],[8.5,-8.979185104370117,2.7755575615628914e-16],[7,-7.479184627532959,2.7755575615628914e-16],
[8.5,-8.979185104370117,2.200000047683716],[9.300000190734863,-9.779184341430664,2.200000047683716],[8.5,-8.979185104370117,1.899999976158142],
[8.5,-8.979185104370117,1.899999976158142],[9.300000190734863,-9.779184341430664,2.200000047683716],[9.300000190734863,-9.779184341430664,1.7999999523162842],
[8.5,-8.979185104370117,1.899999976158142],[9.300000190734863,-9.779184341430664,1.7999999523162842],[8.5,-8.979185104370117,1],
[-9.300000190734863,-34.7791862487793,1.7999999523162842],[-8.5,-33.979183197021484,1.899999976158142],[-8.5,-33.979183197021484,1],
[-8.5,-33.979183197021484,1],[-8.5,-33.979183197021484,1.899999976158142],[-7,-32.479183197021484,0.4000000059604645],
[-8.5,-33.979183197021484,1],[-7,-32.479183197021484,0.4000000059604645],[-8.5,-33.979183197021484,2.7755575615628914e-16],
[-8.5,-33.979183197021484,2.7755575615628914e-16],[-7,-32.479183197021484,0.4000000059604645],[-7,-32.479183197021484,2.7755575615628914e-16],
[-9.300000190734863,-34.7791862487793,1.7999999523162842],[-9.300000190734863,-34.7791862487793,2.200000047683716],[-8.5,-33.979183197021484,1.899999976158142],
[-8.5,-33.979183197021484,1.899999976158142],[-9.300000190734863,-34.7791862487793,2.200000047683716],[-8.5,-33.979183197021484,2.200000047683716],
[-3.520815372467041,8.5,1.899999976158142],[-8.5,3.520815372467041,1.899999976158142],[-3.520815372467041,8.5,2.200000047683716],
[-3.520815372467041,8.5,2.200000047683716],[-8.5,3.520815372467041,1.899999976158142],[-8.5,3.520815372467041,2.200000047683716],
[3.520815372467041,8.5,1.899999976158142],[-3.520815372467041,8.5,1.899999976158142],[3.520815372467041,8.5,2.200000047683716],
[3.520815372467041,8.5,2.200000047683716],[-3.520815372467041,8.5,1.899999976158142],[-3.520815372467041,8.5,2.200000047683716],
[8.5,3.520815372467041,1.899999976158142],[3.520815372467041,8.5,1.899999976158142],[8.5,3.520815372467041,2.200000047683716],
[8.5,3.520815372467041,2.200000047683716],[3.520815372467041,8.5,1.899999976158142],[3.520815372467041,8.5,2.200000047683716],
[-2.8994948863983154,7,0.4000000059604645],[-7,2.8994948863983154,0.4000000059604645],[-3.520815372467041,8.5,1.899999976158142],
[-3.520815372467041,8.5,1.899999976158142],[-7,2.8994948863983154,0.4000000059604645],[-8.5,3.520815372467041,1.899999976158142],
[2.8994948863983154,7,0.4000000059604645],[-2.8994948863983154,7,0.4000000059604645],[3.520815372467041,8.5,1.899999976158142],
[3.520815372467041,8.5,1.899999976158142],[-2.8994948863983154,7,0.4000000059604645],[-3.520815372467041,8.5,1.899999976158142],
[7,2.8994948863983154,0.4000000059604645],[2.8994948863983154,7,0.4000000059604645],[8.5,3.520815372467041,1.899999976158142],
[8.5,3.520815372467041,1.899999976158142],[2.8994948863983154,7,0.4000000059604645],[3.520815372467041,8.5,1.899999976158142],
[-7,2.8994948863983154,2.7755575615628914e-16],[-7,-7.479184627532959,2.7755575615628914e-16],[-7,2.8994948863983154,0.4000000059604645],
[-7,2.8994948863983154,0.4000000059604645],[-7,-7.479184627532959,2.7755575615628914e-16],[-7,-7.479184627532959,0.4000000059604645],
[-8.5,-250,2.200000047683716],[8.5,-250,2.200000047683716],[-8.5,-241.02081298828125,2.200000047683716],
[-8.5,-241.02081298828125,2.200000047683716],[8.5,-250,2.200000047683716],[8.5,-241.02081298828125,2.200000047683716],
[-8.5,-241.02081298828125,2.200000047683716],[8.5,-241.02081298828125,2.200000047683716],[-8.5,-238.82081604003906,2.200000047683716],
[-8.5,-238.82081604003906,2.200000047683716],[8.5,-241.02081298828125,2.200000047683716],[8.5,-238.82081604003906,2.200000047683716],
[-8.5,-238.82081604003906,2.200000047683716],[8.5,-238.82081604003906,2.200000047683716],[-8.5,-236.17918395996094,2.200000047683716],
[-8.5,-236.17918395996094,2.200000047683716],[8.5,-238.82081604003906,2.200000047683716],[8.5,-236.17918395996094,2.200000047683716],
[-8.5,-236.17918395996094,2.200000047683716],[8.5,-236.17918395996094,2.200000047683716],[-8.5,-233.97918701171875,2.200000047683716],
[-8.5,-233.97918701171875,2.200000047683716],[8.5,-236.17918395996094,2.200000047683716],[8.5,-233.97918701171875,2.200000047683716],
[-8.5,-233.97918701171875,2.200000047683716],[8.5,-233.97918701171875,2.200000047683716],[-8.5,-216.02081298828125,2.200000047683716],
[-8.5,-216.02081298828125,2.200000047683716],[8.5,-233.97918701171875,2.200000047683716],[8.5,-216.02081298828125,2.200000047683716],
[-8.5,-216.02081298828125,2.200000047683716],[8.5,-216.02081298828125,2.200000047683716],[-8.5,-213.82081604003906,2.200000047683716],
[-8.5,-213.82081604003906,2.200000047683716],[8.5,-216.02081298828125,2.200000047683716],[8.5,-213.82081604003906,2.200000047683716],
[-8.5,-213.82081604003906,2.200000047683716],[8.5,-213.82081604003906,2.200000047683716],[-8.5,-211.17918395996094,2.200000047683716],
[-8.5,-211.17918395996094,2.200000047683716],[8.5,-213.82081604003906,2.200000047683716],[8.5,-211.17918395996094,2.200000047683716],
[-8.5,-211.17918395996094,2.200000047683716],[8.5,-211.17918395996094,2.200000047683716],[-8.5,-208.97918701171875,2.200000047683716],
[-8.5,-208.97918701171875,2.200000047683716],[8.5,-211.17918395996094,2.200000047683716],[8.5,-208.97918701171875,2.200000047683716],
[-8.5,-208.97918701171875,2.200000047683716],[8.5,-208.97918701171875,2.200000047683716],[-8.5,-191.02081298828125,2.200000047683716],
[-8.5,-191.02081298828125,2.200000047683716],[8.5,-208.97918701171875,2.200000047683716],[8.5,-191.02081298828125,2.200000047683716],
[-8.5,-191.02081298828125,2.200000047683716],[8.5,-191.02081298828125,2.200000047683716],[-8.5,-188.82081604003906,2.200000047683716],
[-8.5,-188.82081604003906,2.200000047683716],[8.5,-191.02081298828125,2.200000047683716],[8.5,-188.82081604003906,2.200000047683716],
[-8.5,-188.82081604003906,2.200000047683716],[8.5,-188.82081604003906,2.200000047683716],[-8.5,-186.17918395996094,2.200000047683716],
[-8.5,-186.17918395996094,2.200000047683716],[8.5,-188.82081604003906,2.200000047683716],[8.5,-186.17918395996094,2.200000047683716],
[-8.5,-186.17918395996094,2.200000047683716],[8.5,-186.17918395996094,2.200000047683716],[-8.5,-183.97918701171875,2.200000047683716],
[-8.5,-183.97918701171875,2.200000047683716],[8.5,-186.17918395996094,2.200000047683716],[8.5,-183.97918701171875,2.200000047683716],
[-8.5,-183.97918701171875,2.200000047683716],[8.5,-183.97918701171875,2.200000047683716],[-8.5,-166.02081298828125,2.200000047683716],
[-8.5,-166.02081298828125,2.200000047683716],[8.5,-183.97918701171875,2.200000047683716],[8.5,-166.02081298828125,2.200000047683716],
[-8.5,-166.02081298828125,2.200000047683716],[8.5,-166.02081298828125,2.200000047683716],[-8.5,-163.82081604003906,2.200000047683716],
[-8.5,-163.82081604003906,2.200000047683716],[8.5,-166.02081298828125,2.200000047683716],[8.5,-163.82081604003906,2.200000047683716],
[-8.5,-163.82081604003906,2.200000047683716],[8.5,-163.82081604003906,2.200000047683716],[-8.5,-161.17918395996094,2.200000047683716],
[-8.5,-161.17918395996094,2.200000047683716],[8.5,-163.82081604003906,2.200000047683716],[8.5,-161.17918395996094,2.200000047683716],
[-8.5,-161.17918395996094,2.200000047683716],[8.5,-161.17918395996094,2.200000047683716],[-8.5,-158.97918701171875,2.200000047683716],
[-8.5,-158.97918701171875,2.200000047683716],[8.5,-161.17918395996094,2.200000047683716],[8.5,-158.97918701171875,2.200000047683716],
[-8.5,-158.97918701171875,2.200000047683716],[8.5,-158.97918701171875,2.200000047683716],[-8.5,-141.02081298828125,2.200000047683716],
[-8.5,-141.02081298828125,2.200000047683716],[8.5,-158.97918701171875,2.200000047683716],[8.5,-141.02081298828125,2.200000047683716],
[-8.5,-141.02081298828125,2.200000047683716],[8.5,-141.02081298828125,2.200000047683716],[-8.5,-138.82081604003906,2.200000047683716],
[-8.5,-138.82081604003906,2.200000047683716],[8.5,-141.02081298828125,2.200000047683716],[8.5,-138.82081604003906,2.200000047683716],
[-8.5,-138.82081604003906,2.200000047683716],[8.5,-138.82081604003906,2.200000047683716],[-8.5,-136.17918395996094,2.200000047683716],
[-8.5,-136.17918395996094,2.200000047683716],[8.5,-138.82081604003906,2.200000047683716],[8.5,-136.17918395996094,2.200000047683716],
[-8.5,-136.17918395996094,2.200000047683716],[8.5,-136.17918395996094,2.200000047683716],[-8.5,-133.97918701171875,2.200000047683716],
[-8.5,-133.97918701171875,2.200000047683716],[8.5,-136.17918395996094,2.200000047683716],[8.5,-133.97918701171875,2.200000047683716],
[-8.5,-133.97918701171875,2.200000047683716],[8.5,-133.97918701171875,2.200000047683716],[-8.5,-116.02081298828125,2.200000047683716],
[-8.5,-116.02081298828125,2.200000047683716],[8.5,-133.97918701171875,2.200000047683716],[8.5,-116.02081298828125,2.200000047683716],
[-8.5,-116.02081298828125,2.200000047683716],[8.5,-116.02081298828125,2.200000047683716],[-8.5,-113.82081604003906,2.200000047683716],
[-8.5,-113.82081604003906,2.200000047683716],[8.5,-116.02081298828125,2.200000047683716],[8.5,-113.82081604003906,2.200000047683716],
[-8.5,-113.82081604003906,2.200000047683716],[8.5,-113.82081604003906,2.200000047683716],[-8.5,-111.17918395996094,2.200000047683716],
[-8.5,-111.17918395996094,2.200000047683716],[8.5,-113.82081604003906,2.200000047683716],[8.5,-111.17918395996094,2.200000047683716],
[-8.5,-111.17918395996094,2.200000047683716],[8.5,-111.17918395996094,2.200000047683716],[-8.5,-108.97918701171875,2.200000047683716],
[-8.5,-108.97918701171875,2.200000047683716],[8.5,-111.17918395996094,2.200000047683716],[8.5,-108.97918701171875,2.200000047683716],
[-8.5,-108.97918701171875,2.200000047683716],[8.5,-108.97918701171875,2.200000047683716],[-8.5,-91.02081298828125,2.200000047683716],
[-8.5,-91.02081298828125,2.200000047683716],[8.5,-108.97918701171875,2.200000047683716],[8.5,-91.02081298828125,2.200000047683716],
[-8.5,-91.02081298828125,2.200000047683716],[8.5,-91.02081298828125,2.200000047683716],[-3.520815372467041,8.5,2.200000047683716],
[-3.520815372467041,8.5,2.200000047683716],[8.5,-91.02081298828125,2.200000047683716],[3.520815372467041,8.5,2.200000047683716],
[3.520815372467041,8.5,2.200000047683716],[8.5,-91.02081298828125,2.200000047683716],[8.5,-88.82081604003906,2.200000047683716],
[3.520815372467041,8.5,2.200000047683716],[8.5,-88.82081604003906,2.200000047683716],[8.5,-86.17918395996094,2.200000047683716],
[9.300000190734863,-240.22080993652344,2.200000047683716],[9.300000190734863,-239.62081909179688,2.200000047683716],[8.5,-241.02081298828125,2.200000047683716],
[8.5,-241.02081298828125,2.200000047683716],[9.300000190734863,-239.62081909179688,2.200000047683716],[8.5,-238.82081604003906,2.200000047683716],
[9.300000190734863,-235.37918090820312,2.200000047683716],[9.300000190734863,-234.77919006347656,2.200000047683716],[8.5,-236.17918395996094,2.200000047683716],
[8.5,-236.17918395996094,2.200000047683716],[9.300000190734863,-234.77919006347656,2.200000047683716],[8.5,-233.97918701171875,2.200000047683716],
[9.300000190734863,-215.22080993652344,2.200000047683716],[9.300000190734863,-214.62081909179688,2.200000047683716],[8.5,-216.02081298828125,2.200000047683716],
[8.5,-216.02081298828125,2.200000047683716],[9.300000190734863,-214.62081909179688,2.200000047683716],[8.5,-213.82081604003906,2.200000047683716],
[9.300000190734863,-210.37918090820312,2.200000047683716],[9.300000190734863,-209.77919006347656,2.200000047683716],[8.5,-211.17918395996094,2.200000047683716],
[8.5,-211.17918395996094,2.200000047683716],[9.300000190734863,-209.77919006347656,2.200000047683716],[8.5,-208.97918701171875,2.200000047683716],
[9.300000190734863,-190.22080993652344,2.200000047683716],[9.300000190734863,-189.62081909179688,2.200000047683716],[8.5,-191.02081298828125,2.200000047683716],
[8.5,-191.02081298828125,2.200000047683716],[9.300000190734863,-189.62081909179688,2.200000047683716],[8.5,-188.82081604003906,2.200000047683716],
[9.300000190734863,-185.37918090820312,2.200000047683716],[9.300000190734863,-184.77919006347656,2.200000047683716],[8.5,-186.17918395996094,2.200000047683716],
[8.5,-186.17918395996094,2.200000047683716],[9.300000190734863,-184.77919006347656,2.200000047683716],[8.5,-183.97918701171875,2.200000047683716],
[9.300000190734863,-165.22080993652344,2.200000047683716],[9.300000190734863,-164.62081909179688,2.200000047683716],[8.5,-166.02081298828125,2.200000047683716],
[8.5,-166.02081298828125,2.200000047683716],[9.300000190734863,-164.62081909179688,2.200000047683716],[8.5,-163.82081604003906,2.200000047683716],
[9.300000190734863,-160.37918090820312,2.200000047683716],[9.300000190734863,-159.77919006347656,2.200000047683716],[8.5,-161.17918395996094,2.200000047683716],
[8.5,-161.17918395996094,2.200000047683716],[9.300000190734863,-159.77919006347656,2.200000047683716],[8.5,-158.97918701171875,2.200000047683716],
[9.300000190734863,-140.22080993652344,2.200000047683716],[9.300000190734863,-139.62081909179688,2.200000047683716],[8.5,-141.02081298828125,2.200000047683716],
[8.5,-141.02081298828125,2.200000047683716],[9.300000190734863,-139.62081909179688,2.200000047683716],[8.5,-138.82081604003906,2.200000047683716],
[9.300000190734863,-135.37918090820312,2.200000047683716],[9.300000190734863,-134.77919006347656,2.200000047683716],[8.5,-136.17918395996094,2.200000047683716],
[8.5,-136.17918395996094,2.200000047683716],[9.300000190734863,-134.77919006347656,2.200000047683716],[8.5,-133.97918701171875,2.200000047683716],
[9.300000190734863,-115.22081756591797,2.200000047683716],[9.300000190734863,-114.62081909179688,2.200000047683716],[8.5,-116.02081298828125,2.200000047683716],
[8.5,-116.02081298828125,2.200000047683716],[9.300000190734863,-114.62081909179688,2.200000047683716],[8.5,-113.82081604003906,2.200000047683716],
[9.300000190734863,-110.37918090820312,2.200000047683716],[9.300000190734863,-109.77918243408203,2.200000047683716],[8.5,-111.17918395996094,2.200000047683716],
[8.5,-111.17918395996094,2.200000047683716],[9.300000190734863,-109.77918243408203,2.200000047683716],[8.5,-108.97918701171875,2.200000047683716],
[9.300000190734863,-90.22081756591797,2.200000047683716],[9.300000190734863,-89.62081909179688,2.200000047683716],[8.5,-91.02081298828125,2.200000047683716],
[8.5,-91.02081298828125,2.200000047683716],[9.300000190734863,-89.62081909179688,2.200000047683716],[8.5,-88.82081604003906,2.200000047683716],
[9.300000190734863,-85.37918090820312,2.200000047683716],[9.300000190734863,-84.77918243408203,2.200000047683716],[8.5,-86.17918395996094,2.200000047683716],
[8.5,-86.17918395996094,2.200000047683716],[9.300000190734863,-84.77918243408203,2.200000047683716],[8.5,-83.97918701171875,2.200000047683716],
[8.5,-86.17918395996094,2.200000047683716],[8.5,-83.97918701171875,2.200000047683716],[3.520815372467041,8.5,2.200000047683716],
[3.520815372467041,8.5,2.200000047683716],[8.5,-83.97918701171875,2.200000047683716],[8.5,-66.02081298828125,2.200000047683716],
[3.520815372467041,8.5,2.200000047683716],[8.5,-66.02081298828125,2.200000047683716],[8.5,-63.82081604003906,2.200000047683716],
[8.5,-63.82081604003906,2.200000047683716],[8.5,-66.02081298828125,2.200000047683716],[9.300000190734863,-64.62081909179688,2.200000047683716],
[9.300000190734863,-64.62081909179688,2.200000047683716],[8.5,-66.02081298828125,2.200000047683716],[9.300000190734863,-65.22081756591797,2.200000047683716],
[8.5,-63.82081604003906,2.200000047683716],[8.5,-61.17918395996094,2.200000047683716],[3.520815372467041,8.5,2.200000047683716],
[3.520815372467041,8.5,2.200000047683716],[8.5,-61.17918395996094,2.200000047683716],[8.5,-58.979183197021484,2.200000047683716],
[3.520815372467041,8.5,2.200000047683716],[8.5,-58.979183197021484,2.200000047683716],[8.5,-41.020816802978516,2.200000047683716],
[9.300000190734863,-60.37918472290039,2.200000047683716],[9.300000190734863,-59.7791862487793,2.200000047683716],[8.5,-61.17918395996094,2.200000047683716],
[8.5,-61.17918395996094,2.200000047683716],[9.300000190734863,-59.7791862487793,2.200000047683716],[8.5,-58.979183197021484,2.200000047683716],
[9.300000190734863,-40.2208137512207,2.200000047683716],[9.300000190734863,-39.62081527709961,2.200000047683716],[8.5,-41.020816802978516,2.200000047683716],
[8.5,-41.020816802978516,2.200000047683716],[9.300000190734863,-39.62081527709961,2.200000047683716],[8.5,-38.82081604003906,2.200000047683716],
[8.5,-41.020816802978516,2.200000047683716],[8.5,-38.82081604003906,2.200000047683716],[3.520815372467041,8.5,2.200000047683716],
[3.520815372467041,8.5,2.200000047683716],[8.5,-38.82081604003906,2.200000047683716],[8.5,-36.17918395996094,2.200000047683716],
[3.520815372467041,8.5,2.200000047683716],[8.5,-36.17918395996094,2.200000047683716],[8.5,-33.979183197021484,2.200000047683716],
[8.5,-33.979183197021484,2.200000047683716],[8.5,-36.17918395996094,2.200000047683716],[9.300000190734863,-34.7791862487793,2.200000047683716],
[9.300000190734863,-34.7791862487793,2.200000047683716],[8.5,-36.17918395996094,2.200000047683716],[9.300000190734863,-35.37918472290039,2.200000047683716],
[8.5,-33.979183197021484,2.200000047683716],[8.5,-16.020814895629883,2.200000047683716],[3.520815372467041,8.5,2.200000047683716],
[3.520815372467041,8.5,2.200000047683716],[8.5,-16.020814895629883,2.200000047683716],[8.5,-13.820815086364746,2.200000047683716],
[3.520815372467041,8.5,2.200000047683716],[8.5,-13.820815086364746,2.200000047683716],[8.5,-11.179184913635254,2.200000047683716],
[9.300000190734863,-15.220815658569336,2.200000047683716],[9.300000190734863,-14.62081527709961,2.200000047683716],[8.5,-16.020814895629883,2.200000047683716],
[8.5,-16.020814895629883,2.200000047683716],[9.300000190734863,-14.62081527709961,2.200000047683716],[8.5,-13.820815086364746,2.200000047683716],
[9.300000190734863,-10.37918472290039,2.200000047683716],[9.300000190734863,-9.779184341430664,2.200000047683716],[8.5,-11.179184913635254,2.200000047683716],
[8.5,-11.179184913635254,2.200000047683716],[9.300000190734863,-9.779184341430664,2.200000047683716],[8.5,-8.979185104370117,2.200000047683716],
[8.5,-11.179184913635254,2.200000047683716],[8.5,-8.979185104370117,2.200000047683716],[3.520815372467041,8.5,2.200000047683716],
[3.520815372467041,8.5,2.200000047683716],[8.5,-8.979185104370117,2.200000047683716],[8.5,3.520815372467041,2.200000047683716],
[-8.5,3.520815372467041,2.200000047683716],[-8.5,-8.979185104370117,2.200000047683716],[-3.520815372467041,8.5,2.200000047683716],
[-3.520815372467041,8.5,2.200000047683716],[-8.5,-8.979185104370117,2.200000047683716],[-8.5,-11.179184913635254,2.200000047683716],
[-3.520815372467041,8.5,2.200000047683716],[-8.5,-11.179184913635254,2.200000047683716],[-8.5,-13.820815086364746,2.200000047683716],
[-8.5,-8.979185104370117,2.200000047683716],[-9.300000190734863,-9.779184341430664,2.200000047683716],[-8.5,-11.179184913635254,2.200000047683716],
[-8.5,-11.179184913635254,2.200000047683716],[-9.300000190734863,-9.779184341430664,2.200000047683716],[-9.300000190734863,-10.37918472290039,2.200000047683716],
[-3.520815372467041,8.5,2.200000047683716],[-8.5,-13.820815086364746,2.200000047683716],[-8.5,-16.020814895629883,2.200000047683716],
[-8.5,-16.020814895629883,2.200000047683716],[-8.5,-13.820815086364746,2.200000047683716],[-9.300000190734863,-14.62081527709961,2.200000047683716],
[-8.5,-16.020814895629883,2.200000047683716],[-9.300000190734863,-14.62081527709961,2.200000047683716],[-9.300000190734863,-15.220815658569336,2.200000047683716],
[-8.5,-16.020814895629883,2.200000047683716],[-8.5,-33.979183197021484,2.200000047683716],[-3.520815372467041,8.5,2.200000047683716],
[-3.520815372467041,8.5,2.200000047683716],[-8.5,-33.979183197021484,2.200000047683716],[-8.5,-36.17918395996094,2.200000047683716],
[-3.520815372467041,8.5,2.200000047683716],[-8.5,-36.17918395996094,2.200000047683716],[-8.5,-38.82081604003906,2.200000047683716],
[-8.5,-33.979183197021484,2.200000047683716],[-9.300000190734863,-34.7791862487793,2.200000047683716],[-8.5,-36.17918395996094,2.200000047683716],
[-8.5,-36.17918395996094,2.200000047683716],[-9.300000190734863,-34.7791862487793,2.200000047683716],[-9.300000190734863,-35.37918472290039,2.200000047683716],
[-3.520815372467041,8.5,2.200000047683716],[-8.5,-38.82081604003906,2.200000047683716],[-8.5,-41.020816802978516,2.200000047683716],
[-8.5,-41.020816802978516,2.200000047683716],[-8.5,-38.82081604003906,2.200000047683716],[-9.300000190734863,-39.62081527709961,2.200000047683716],
[-8.5,-41.020816802978516,2.200000047683716],[-9.300000190734863,-39.62081527709961,2.200000047683716],[-9.300000190734863,-40.2208137512207,2.200000047683716],
[-8.5,-41.020816802978516,2.200000047683716],[-8.5,-58.979183197021484,2.200000047683716],[-3.520815372467041,8.5,2.200000047683716],
[-3.520815372467041,8.5,2.200000047683716],[-8.5,-58.979183197021484,2.200000047683716],[-8.5,-61.17918395996094,2.200000047683716],
[-3.520815372467041,8.5,2.200000047683716],[-8.5,-61.17918395996094,2.200000047683716],[-8.5,-63.82081604003906,2.200000047683716],
[-8.5,-58.979183197021484,2.200000047683716],[-9.300000190734863,-59.7791862487793,2.200000047683716],[-8.5,-61.17918395996094,2.200000047683716],
[-8.5,-61.17918395996094,2.200000047683716],[-9.300000190734863,-59.7791862487793,2.200000047683716],[-9.300000190734863,-60.37918472290039,2.200000047683716],
[-3.520815372467041,8.5,2.200000047683716],[-8.5,-63.82081604003906,2.200000047683716],[-8.5,-66.02081298828125,2.200000047683716],
[-8.5,-66.02081298828125,2.200000047683716],[-8.5,-63.82081604003906,2.200000047683716],[-9.300000190734863,-64.62081909179688,2.200000047683716],
[-8.5,-66.02081298828125,2.200000047683716],[-9.300000190734863,-64.62081909179688,2.200000047683716],[-9.300000190734863,-65.22081756591797,2.200000047683716],
[-8.5,-66.02081298828125,2.200000047683716],[-8.5,-83.97918701171875,2.200000047683716],[-3.520815372467041,8.5,2.200000047683716],
[-3.520815372467041,8.5,2.200000047683716],[-8.5,-83.97918701171875,2.200000047683716],[-8.5,-86.17918395996094,2.200000047683716],
[-3.520815372467041,8.5,2.200000047683716],[-8.5,-86.17918395996094,2.200000047683716],[-8.5,-88.82081604003906,2.200000047683716],
[-8.5,-83.97918701171875,2.200000047683716],[-9.300000190734863,-84.77918243408203,2.200000047683716],[-8.5,-86.17918395996094,2.200000047683716],
[-8.5,-86.17918395996094,2.200000047683716],[-9.300000190734863,-84.77918243408203,2.200000047683716],[-9.300000190734863,-85.37918090820312,2.200000047683716],
[-3.520815372467041,8.5,2.200000047683716],[-8.5,-88.82081604003906,2.200000047683716],[-8.5,-91.02081298828125,2.200000047683716],
[-8.5,-91.02081298828125,2.200000047683716],[-8.5,-88.82081604003906,2.200000047683716],[-9.300000190734863,-89.62081909179688,2.200000047683716],
[-8.5,-91.02081298828125,2.200000047683716],[-9.300000190734863,-89.62081909179688,2.200000047683716],[-9.300000190734863,-90.22081756591797,2.200000047683716],
[-8.5,-108.97918701171875,2.200000047683716],[-9.300000190734863,-109.77918243408203,2.200000047683716],[-8.5,-111.17918395996094,2.200000047683716],
[-8.5,-111.17918395996094,2.200000047683716],[-9.300000190734863,-109.77918243408203,2.200000047683716],[-9.300000190734863,-110.37918090820312,2.200000047683716],
[-8.5,-113.82081604003906,2.200000047683716],[-9.300000190734863,-114.62081909179688,2.200000047683716],[-8.5,-116.02081298828125,2.200000047683716],
[-8.5,-116.02081298828125,2.200000047683716],[-9.300000190734863,-114.62081909179688,2.200000047683716],[-9.300000190734863,-115.22081756591797,2.200000047683716],
[-8.5,-133.97918701171875,2.200000047683716],[-9.300000190734863,-134.77919006347656,2.200000047683716],[-8.5,-136.17918395996094,2.200000047683716],
[-8.5,-136.17918395996094,2.200000047683716],[-9.300000190734863,-134.77919006347656,2.200000047683716],[-9.300000190734863,-135.37918090820312,2.200000047683716],
[-8.5,-138.82081604003906,2.200000047683716],[-9.300000190734863,-139.62081909179688,2.200000047683716],[-8.5,-141.02081298828125,2.200000047683716],
[-8.5,-141.02081298828125,2.200000047683716],[-9.300000190734863,-139.62081909179688,2.200000047683716],[-9.300000190734863,-140.22080993652344,2.200000047683716],
[-8.5,-158.97918701171875,2.200000047683716],[-9.300000190734863,-159.77919006347656,2.200000047683716],[-8.5,-161.17918395996094,2.200000047683716],
[-8.5,-161.17918395996094,2.200000047683716],[-9.300000190734863,-159.77919006347656,2.200000047683716],[-9.300000190734863,-160.37918090820312,2.200000047683716],
[-8.5,-163.82081604003906,2.200000047683716],[-9.300000190734863,-164.62081909179688,2.200000047683716],[-8.5,-166.02081298828125,2.200000047683716],
[-8.5,-166.02081298828125,2.200000047683716],[-9.300000190734863,-164.62081909179688,2.200000047683716],[-9.300000190734863,-165.22080993652344,2.200000047683716],
[-8.5,-183.97918701171875,2.200000047683716],[-9.300000190734863,-184.77919006347656,2.200000047683716],[-8.5,-186.17918395996094,2.200000047683716],
[-8.5,-186.17918395996094,2.200000047683716],[-9.300000190734863,-184.77919006347656,2.200000047683716],[-9.300000190734863,-185.37918090820312,2.200000047683716],
[-8.5,-188.82081604003906,2.200000047683716],[-9.300000190734863,-189.62081909179688,2.200000047683716],[-8.5,-191.02081298828125,2.200000047683716],
[-8.5,-191.02081298828125,2.200000047683716],[-9.300000190734863,-189.62081909179688,2.200000047683716],[-9.300000190734863,-190.22080993652344,2.200000047683716],
[-8.5,-208.97918701171875,2.200000047683716],[-9.300000190734863,-209.77919006347656,2.200000047683716],[-8.5,-211.17918395996094,2.200000047683716],
[-8.5,-211.17918395996094,2.200000047683716],[-9.300000190734863,-209.77919006347656,2.200000047683716],[-9.300000190734863,-210.37918090820312,2.200000047683716],
[-8.5,-213.82081604003906,2.200000047683716],[-9.300000190734863,-214.62081909179688,2.200000047683716],[-8.5,-216.02081298828125,2.200000047683716],
[-8.5,-216.02081298828125,2.200000047683716],[-9.300000190734863,-214.62081909179688,2.200000047683716],[-9.300000190734863,-215.22080993652344,2.200000047683716],
[-8.5,-233.97918701171875,2.200000047683716],[-9.300000190734863,-234.77919006347656,2.200000047683716],[-8.5,-236.17918395996094,2.200000047683716],
[-8.5,-236.17918395996094,2.200000047683716],[-9.300000190734863,-234.77919006347656,2.200000047683716],[-9.300000190734863,-235.37918090820312,2.200000047683716],
[-8.5,-238.82081604003906,2.200000047683716],[-9.300000190734863,-239.62081909179688,2.200000047683716],[-8.5,-241.02081298828125,2.200000047683716],
[-8.5,-241.02081298828125,2.200000047683716],[-9.300000190734863,-239.62081909179688,2.200000047683716],[-9.300000190734863,-240.22080993652344,2.200000047683716],
[8.5,-250,1.899999976158142],[-8.5,-250,1.899999976158142],[7,-250,0.4000000059604645],
[7,-250,0.4000000059604645],[-8.5,-250,1.899999976158142],[-7,-250,0.4000000059604645],
[7,-250,0.4000000059604645],[-7,-250,0.4000000059604645],[-7,-250,2.7755575615628914e-16],
[8.5,-250,2.200000047683716],[-8.5,-250,2.200000047683716],[8.5,-250,1.899999976158142],
[8.5,-250,1.899999976158142],[-8.5,-250,2.200000047683716],[-8.5,-250,1.899999976158142],
[-7,-250,2.7755575615628914e-16],[7,-250,2.7755575615628914e-16],[7,-250,0.4000000059604645],
[-8.5,-8.979185104370117,1.899999976158142],[-8.5,3.520815372467041,1.899999976158142],[-7,-7.479184627532959,0.4000000059604645],
[-7,-7.479184627532959,0.4000000059604645],[-8.5,3.520815372467041,1.899999976158142],[-7,2.8994948863983154,0.4000000059604645],
[8.5,-8.979185104370117,1.899999976158142],[7,-7.479184627532959,0.4000000059604645],[8.5,3.520815372467041,1.899999976158142],
[8.5,3.520815372467041,1.899999976158142],[7,-7.479184627532959,0.4000000059604645],[7,2.8994948863983154,0.4000000059604645],
[7,-32.479183197021484,0.4000000059604645],[7,-17.520814895629883,0.4000000059604645],[8.5,-33.979183197021484,1.899999976158142],
[8.5,-33.979183197021484,1.899999976158142],[7,-17.520814895629883,0.4000000059604645],[8.5,-16.020814895629883,1.899999976158142],
[8.5,-8.979185104370117,1.899999976158142],[8.5,3.520815372467041,1.899999976158142],[8.5,-8.979185104370117,2.200000047683716],
[8.5,-8.979185104370117,2.200000047683716],[8.5,3.520815372467041,1.899999976158142],[8.5,3.520815372467041,2.200000047683716],
[8.5,-11.179184913635254,1],[9.300000190734863,-10.37918472290039,1.7999999523162842],[8.5,-11.179184913635254,2.200000047683716],
[8.5,-11.179184913635254,2.200000047683716],[9.300000190734863,-10.37918472290039,1.7999999523162842],[9.300000190734863,-10.37918472290039,2.200000047683716],
[-8.5,-13.820815086364746,1],[-9.300000190734863,-14.62081527709961,1.7999999523162842],[-8.5,-13.820815086364746,2.200000047683716],
[-8.5,-13.820815086364746,2.200000047683716],[-9.300000190734863,-14.62081527709961,1.7999999523162842],[-9.300000190734863,-14.62081527709961,2.200000047683716],
[8.5,-13.820815086364746,1],[8.5,-13.820815086364746,2.200000047683716],[9.300000190734863,-14.62081527709961,1.7999999523162842],
[9.300000190734863,-14.62081527709961,1.7999999523162842],[8.5,-13.820815086364746,2.200000047683716],[9.300000190734863,-14.62081527709961,2.200000047683716],
[-8.5,-13.820815086364746,2.200000047683716],[-8.5,-11.179184913635254,2.200000047683716],[-8.5,-13.820815086364746,1],
[-8.5,-13.820815086364746,1],[-8.5,-11.179184913635254,2.200000047683716],[-8.5,-11.179184913635254,1],
[-8.5,-13.820815086364746,1],[-8.5,-11.179184913635254,1],[-8.5,-16.020814895629883,2.7755575615628914e-16],
[-8.5,-16.020814895629883,2.7755575615628914e-16],[-8.5,-11.179184913635254,1],[-8.5,-8.979185104370117,2.7755575615628914e-16],
[-8.5,-8.979185104370117,2.7755575615628914e-16],[-8.5,-11.179184913635254,1],[-8.5,-8.979185104370117,1],
[-8.5,-16.020814895629883,2.7755575615628914e-16],[-8.5,-16.020814895629883,1],[-8.5,-13.820815086364746,1],
[-8.5,-8.979185104370117,2.200000047683716],[-8.5,3.520815372467041,2.200000047683716],[-8.5,-8.979185104370117,1.899999976158142],
[-8.5,-8.979185104370117,1.899999976158142],[-8.5,3.520815372467041,2.200000047683716],[-8.5,3.520815372467041,1.899999976158142],
[-8.5,-11.179184913635254,1],[-8.5,-11.179184913635254,2.200000047683716],[-9.300000190734863,-10.37918472290039,1.7999999523162842],
[-9.300000190734863,-10.37918472290039,1.7999999523162842],[-8.5,-11.179184913635254,2.200000047683716],[-9.300000190734863,-10.37918472290039,2.200000047683716],
[9.300000190734863,-10.37918472290039,1.7999999523162842],[9.300000190734863,-9.779184341430664,1.7999999523162842],[9.300000190734863,-10.37918472290039,2.200000047683716],
[9.300000190734863,-10.37918472290039,2.200000047683716],[9.300000190734863,-9.779184341430664,1.7999999523162842],[9.300000190734863,-9.779184341430664,2.200000047683716],
[9.300000190734863,-10.37918472290039,1.7999999523162842],[8.5,-11.179184913635254,1],[9.300000190734863,-9.779184341430664,1.7999999523162842],
[9.300000190734863,-9.779184341430664,1.7999999523162842],[8.5,-11.179184913635254,1],[8.5,-8.979185104370117,1],
[9.300000190734863,-15.220815658569336,1.7999999523162842],[9.300000190734863,-14.62081527709961,1.7999999523162842],[9.300000190734863,-15.220815658569336,2.200000047683716],
[9.300000190734863,-15.220815658569336,2.200000047683716],[9.300000190734863,-14.62081527709961,1.7999999523162842],[9.300000190734863,-14.62081527709961,2.200000047683716],
[9.300000190734863,-15.220815658569336,1.7999999523162842],[8.5,-16.020814895629883,1],[9.300000190734863,-14.62081527709961,1.7999999523162842],
[9.300000190734863,-14.62081527709961,1.7999999523162842],[8.5,-16.020814895629883,1],[8.5,-13.820815086364746,1],
[-8.5,-16.020814895629883,1.899999976158142],[-8.5,-16.020814895629883,1],[-7,-17.520814895629883,0.4000000059604645],
[-7,-17.520814895629883,0.4000000059604645],[-8.5,-16.020814895629883,1],[-8.5,-16.020814895629883,2.7755575615628914e-16],
[-7,-17.520814895629883,0.4000000059604645],[-8.5,-16.020814895629883,2.7755575615628914e-16],[-7,-17.520814895629883,2.7755575615628914e-16],
[-8.5,-16.020814895629883,2.200000047683716],[-9.300000190734863,-15.220815658569336,2.200000047683716],[-8.5,-16.020814895629883,1.899999976158142],
[-8.5,-16.020814895629883,1.899999976158142],[-9.300000190734863,-15.220815658569336,2.200000047683716],[-9.300000190734863,-15.220815658569336,1.7999999523162842],
[-8.5,-16.020814895629883,1.899999976158142],[-9.300000190734863,-15.220815658569336,1.7999999523162842],[-8.5,-16.020814895629883,1],
[-9.300000190734863,-14.62081527709961,1.7999999523162842],[-9.300000190734863,-15.220815658569336,1.7999999523162842],[-9.300000190734863,-14.62081527709961,2.200000047683716],
[-9.300000190734863,-14.62081527709961,2.200000047683716],[-9.300000190734863,-15.220815658569336,1.7999999523162842],[-9.300000190734863,-15.220815658569336,2.200000047683716],
[-8.5,-13.820815086364746,1],[-8.5,-16.020814895629883,1],[-9.300000190734863,-14.62081527709961,1.7999999523162842],
[-9.300000190734863,-14.62081527709961,1.7999999523162842],[-8.5,-16.020814895629883,1],[-9.300000190734863,-15.220815658569336,1.7999999523162842],
[-9.300000190734863,-9.779184341430664,1.7999999523162842],[-9.300000190734863,-10.37918472290039,1.7999999523162842],[-9.300000190734863,-9.779184341430664,2.200000047683716],
[-9.300000190734863,-9.779184341430664,2.200000047683716],[-9.300000190734863,-10.37918472290039,1.7999999523162842],[-9.300000190734863,-10.37918472290039,2.200000047683716],
[-9.300000190734863,-9.779184341430664,1.7999999523162842],[-8.5,-8.979185104370117,1.899999976158142],[-8.5,-8.979185104370117,1],
[-8.5,-8.979185104370117,1],[-8.5,-8.979185104370117,1.899999976158142],[-7,-7.479184627532959,0.4000000059604645],
[-8.5,-8.979185104370117,1],[-7,-7.479184627532959,0.4000000059604645],[-8.5,-8.979185104370117,2.7755575615628914e-16],
[-8.5,-8.979185104370117,2.7755575615628914e-16],[-7,-7.479184627532959,0.4000000059604645],[-7,-7.479184627532959,2.7755575615628914e-16],
[-9.300000190734863,-9.779184341430664,1.7999999523162842],[-9.300000190734863,-9.779184341430664,2.200000047683716],[-8.5,-8.979185104370117,1.899999976158142],
[-8.5,-8.979185104370117,1.899999976158142],[-9.300000190734863,-9.779184341430664,2.200000047683716],[-8.5,-8.979185104370117,2.200000047683716],
[-8.5,-8.979185104370117,1],[-8.5,-11.179184913635254,1],[-9.300000190734863,-9.779184341430664,1.7999999523162842],
[-9.300000190734863,-9.779184341430664,1.7999999523162842],[-8.5,-11.179184913635254,1],[-9.300000190734863,-10.37918472290039,1.7999999523162842],
[-8.5,-33.979183197021484,1.899999976158142],[-8.5,-16.020814895629883,1.899999976158142],[-7,-32.479183197021484,0.4000000059604645],
[-7,-32.479183197021484,0.4000000059604645],[-8.5,-16.020814895629883,1.899999976158142],[-7,-17.520814895629883,0.4000000059604645],
[-7,-17.520814895629883,2.7755575615628914e-16],[-7,-32.479183197021484,2.7755575615628914e-16],[-7,-17.520814895629883,0.4000000059604645],
[-7,-17.520814895629883,0.4000000059604645],[-7,-32.479183197021484,2.7755575615628914e-16],[-7,-32.479183197021484,0.4000000059604645],
[7,-57.479183197021484,0.4000000059604645],[7,-42.520816802978516,0.4000000059604645],[8.5,-58.979183197021484,1.899999976158142],
[8.5,-58.979183197021484,1.899999976158142],[7,-42.520816802978516,0.4000000059604645],[8.5,-41.020816802978516,1.899999976158142],
[8.5,-33.979183197021484,1.899999976158142],[8.5,-16.020814895629883,1.899999976158142],[8.5,-33.979183197021484,2.200000047683716],
[8.5,-33.979183197021484,2.200000047683716],[8.5,-16.020814895629883,1.899999976158142],[8.5,-16.020814895629883,2.200000047683716],
[8.5,-36.17918395996094,1],[9.300000190734863,-35.37918472290039,1.7999999523162842],[8.5,-36.17918395996094,2.200000047683716],
[8.5,-36.17918395996094,2.200000047683716],[9.300000190734863,-35.37918472290039,1.7999999523162842],[9.300000190734863,-35.37918472290039,2.200000047683716],
[-8.5,-38.82081604003906,1],[-9.300000190734863,-39.62081527709961,1.7999999523162842],[-8.5,-38.82081604003906,2.200000047683716],
[-8.5,-38.82081604003906,2.200000047683716],[-9.300000190734863,-39.62081527709961,1.7999999523162842],[-9.300000190734863,-39.62081527709961,2.200000047683716],
[8.5,-38.82081604003906,1],[8.5,-38.82081604003906,2.200000047683716],[9.300000190734863,-39.62081527709961,1.7999999523162842],
[9.300000190734863,-39.62081527709961,1.7999999523162842],[8.5,-38.82081604003906,2.200000047683716],[9.300000190734863,-39.62081527709961,2.200000047683716],
[-8.5,-38.82081604003906,2.200000047683716],[-8.5,-36.17918395996094,2.200000047683716],[-8.5,-38.82081604003906,1],
[-8.5,-38.82081604003906,1],[-8.5,-36.17918395996094,2.200000047683716],[-8.5,-36.17918395996094,1],
[-8.5,-38.82081604003906,1],[-8.5,-36.17918395996094,1],[-8.5,-41.020816802978516,2.7755575615628914e-16],
[-8.5,-41.020816802978516,2.7755575615628914e-16],[-8.5,-36.17918395996094,1],[-8.5,-33.979183197021484,2.7755575615628914e-16],
[-8.5,-33.979183197021484,2.7755575615628914e-16],[-8.5,-36.17918395996094,1],[-8.5,-33.979183197021484,1],
[-8.5,-41.020816802978516,2.7755575615628914e-16],[-8.5,-41.020816802978516,1],[-8.5,-38.82081604003906,1],
[-8.5,-33.979183197021484,2.200000047683716],[-8.5,-16.020814895629883,2.200000047683716],[-8.5,-33.979183197021484,1.899999976158142],
[-8.5,-33.979183197021484,1.899999976158142],[-8.5,-16.020814895629883,2.200000047683716],[-8.5,-16.020814895629883,1.899999976158142],
[-8.5,-36.17918395996094,1],[-8.5,-36.17918395996094,2.200000047683716],[-9.300000190734863,-35.37918472290039,1.7999999523162842],
[-9.300000190734863,-35.37918472290039,1.7999999523162842],[-8.5,-36.17918395996094,2.200000047683716],[-9.300000190734863,-35.37918472290039,2.200000047683716],
[9.300000190734863,-35.37918472290039,1.7999999523162842],[9.300000190734863,-34.7791862487793,1.7999999523162842],[9.300000190734863,-35.37918472290039,2.200000047683716],
[9.300000190734863,-35.37918472290039,2.200000047683716],[9.300000190734863,-34.7791862487793,1.7999999523162842],[9.300000190734863,-34.7791862487793,2.200000047683716],
[9.300000190734863,-35.37918472290039,1.7999999523162842],[8.5,-36.17918395996094,1],[9.300000190734863,-34.7791862487793,1.7999999523162842],
[9.300000190734863,-34.7791862487793,1.7999999523162842],[8.5,-36.17918395996094,1],[8.5,-33.979183197021484,1],
[9.300000190734863,-40.2208137512207,1.7999999523162842],[9.300000190734863,-39.62081527709961,1.7999999523162842],[9.300000190734863,-40.2208137512207,2.200000047683716],
[9.300000190734863,-40.2208137512207,2.200000047683716],[9.300000190734863,-39.62081527709961,1.7999999523162842],[9.300000190734863,-39.62081527709961,2.200000047683716],
[9.300000190734863,-40.2208137512207,1.7999999523162842],[8.5,-41.020816802978516,1],[9.300000190734863,-39.62081527709961,1.7999999523162842],
[9.300000190734863,-39.62081527709961,1.7999999523162842],[8.5,-41.020816802978516,1],[8.5,-38.82081604003906,1],
[-8.5,-41.020816802978516,1.899999976158142],[-8.5,-41.020816802978516,1],[-7,-42.520816802978516,0.4000000059604645],
[-7,-42.520816802978516,0.4000000059604645],[-8.5,-41.020816802978516,1],[-8.5,-41.020816802978516,2.7755575615628914e-16],
[-7,-42.520816802978516,0.4000000059604645],[-8.5,-41.020816802978516,2.7755575615628914e-16],[-7,-42.520816802978516,2.7755575615628914e-16],
[-8.5,-41.020816802978516,2.200000047683716],[-9.300000190734863,-40.2208137512207,2.200000047683716],[-8.5,-41.020816802978516,1.899999976158142],
[-8.5,-41.020816802978516,1.899999976158142],[-9.300000190734863,-40.2208137512207,2.200000047683716],[-9.300000190734863,-40.2208137512207,1.7999999523162842],
[-8.5,-41.020816802978516,1.899999976158142],[-9.300000190734863,-40.2208137512207,1.7999999523162842],[-8.5,-41.020816802978516,1],
[-9.300000190734863,-39.62081527709961,1.7999999523162842],[-9.300000190734863,-40.2208137512207,1.7999999523162842],[-9.300000190734863,-39.62081527709961,2.200000047683716],
[-9.300000190734863,-39.62081527709961,2.200000047683716],[-9.300000190734863,-40.2208137512207,1.7999999523162842],[-9.300000190734863,-40.2208137512207,2.200000047683716],
[-8.5,-38.82081604003906,1],[-8.5,-41.020816802978516,1],[-9.300000190734863,-39.62081527709961,1.7999999523162842],
[-9.300000190734863,-39.62081527709961,1.7999999523162842],[-8.5,-41.020816802978516,1],[-9.300000190734863,-40.2208137512207,1.7999999523162842],
[-9.300000190734863,-34.7791862487793,1.7999999523162842],[-9.300000190734863,-35.37918472290039,1.7999999523162842],[-9.300000190734863,-34.7791862487793,2.200000047683716],
[-9.300000190734863,-34.7791862487793,2.200000047683716],[-9.300000190734863,-35.37918472290039,1.7999999523162842],[-9.300000190734863,-35.37918472290039,2.200000047683716],
[-8.5,-33.979183197021484,1],[-8.5,-36.17918395996094,1],[-9.300000190734863,-34.7791862487793,1.7999999523162842],
[-9.300000190734863,-34.7791862487793,1.7999999523162842],[-8.5,-36.17918395996094,1],[-9.300000190734863,-35.37918472290039,1.7999999523162842],
[-8.5,-58.979183197021484,1.899999976158142],[-8.5,-41.020816802978516,1.899999976158142],[-7,-57.479183197021484,0.4000000059604645],
[-7,-57.479183197021484,0.4000000059604645],[-8.5,-41.020816802978516,1.899999976158142],[-7,-42.520816802978516,0.4000000059604645],
[-7,-42.520816802978516,2.7755575615628914e-16],[-7,-57.479183197021484,2.7755575615628914e-16],[-7,-42.520816802978516,0.4000000059604645],
[-7,-42.520816802978516,0.4000000059604645],[-7,-57.479183197021484,2.7755575615628914e-16],[-7,-57.479183197021484,0.4000000059604645],
[7,-82.47918701171875,0.4000000059604645],[7,-67.52081298828125,0.4000000059604645],[8.5,-83.97918701171875,1.899999976158142],
[8.5,-83.97918701171875,1.899999976158142],[7,-67.52081298828125,0.4000000059604645],[8.5,-66.02081298828125,1.899999976158142],
[8.5,-58.979183197021484,1.899999976158142],[8.5,-41.020816802978516,1.899999976158142],[8.5,-58.979183197021484,2.200000047683716],
[8.5,-58.979183197021484,2.200000047683716],[8.5,-41.020816802978516,1.899999976158142],[8.5,-41.020816802978516,2.200000047683716],
[8.5,-61.17918395996094,1],[9.300000190734863,-60.37918472290039,1.7999999523162842],[8.5,-61.17918395996094,2.200000047683716],
[8.5,-61.17918395996094,2.200000047683716],[9.300000190734863,-60.37918472290039,1.7999999523162842],[9.300000190734863,-60.37918472290039,2.200000047683716],
[-8.5,-63.82081604003906,1],[-9.300000190734863,-64.62081909179688,1.7999999523162842],[-8.5,-63.82081604003906,2.200000047683716],
[-8.5,-63.82081604003906,2.200000047683716],[-9.300000190734863,-64.62081909179688,1.7999999523162842],[-9.300000190734863,-64.62081909179688,2.200000047683716],
[8.5,-63.82081604003906,1],[8.5,-63.82081604003906,2.200000047683716],[9.300000190734863,-64.62081909179688,1.7999999523162842],
[9.300000190734863,-64.62081909179688,1.7999999523162842],[8.5,-63.82081604003906,2.200000047683716],[9.300000190734863,-64.62081909179688,2.200000047683716],
[-8.5,-63.82081604003906,2.200000047683716],[-8.5,-61.17918395996094,2.200000047683716],[-8.5,-63.82081604003906,1],
[-8.5,-63.82081604003906,1],[-8.5,-61.17918395996094,2.200000047683716],[-8.5,-61.17918395996094,1],
[-8.5,-63.82081604003906,1],[-8.5,-61.17918395996094,1],[-8.5,-66.02081298828125,2.7755575615628914e-16],
[-8.5,-66.02081298828125,2.7755575615628914e-16],[-8.5,-61.17918395996094,1],[-8.5,-58.979183197021484,2.7755575615628914e-16],
[-8.5,-58.979183197021484,2.7755575615628914e-16],[-8.5,-61.17918395996094,1],[-8.5,-58.979183197021484,1],
[-8.5,-66.02081298828125,2.7755575615628914e-16],[-8.5,-66.02081298828125,1],[-8.5,-63.82081604003906,1],
[-8.5,-58.979183197021484,2.200000047683716],[-8.5,-41.020816802978516,2.200000047683716],[-8.5,-58.979183197021484,1.899999976158142],
[-8.5,-58.979183197021484,1.899999976158142],[-8.5,-41.020816802978516,2.200000047683716],[-8.5,-41.020816802978516,1.899999976158142],
[-8.5,-61.17918395996094,1],[-8.5,-61.17918395996094,2.200000047683716],[-9.300000190734863,-60.37918472290039,1.7999999523162842],
[-9.300000190734863,-60.37918472290039,1.7999999523162842],[-8.5,-61.17918395996094,2.200000047683716],[-9.300000190734863,-60.37918472290039,2.200000047683716],
[9.300000190734863,-60.37918472290039,1.7999999523162842],[9.300000190734863,-59.7791862487793,1.7999999523162842],[9.300000190734863,-60.37918472290039,2.200000047683716],
[9.300000190734863,-60.37918472290039,2.200000047683716],[9.300000190734863,-59.7791862487793,1.7999999523162842],[9.300000190734863,-59.7791862487793,2.200000047683716],
[9.300000190734863,-60.37918472290039,1.7999999523162842],[8.5,-61.17918395996094,1],[9.300000190734863,-59.7791862487793,1.7999999523162842],
[9.300000190734863,-59.7791862487793,1.7999999523162842],[8.5,-61.17918395996094,1],[8.5,-58.979183197021484,1],
[9.300000190734863,-65.22081756591797,1.7999999523162842],[9.300000190734863,-64.62081909179688,1.7999999523162842],[9.300000190734863,-65.22081756591797,2.200000047683716],
[9.300000190734863,-65.22081756591797,2.200000047683716],[9.300000190734863,-64.62081909179688,1.7999999523162842],[9.300000190734863,-64.62081909179688,2.200000047683716],
[9.300000190734863,-65.22081756591797,1.7999999523162842],[8.5,-66.02081298828125,1],[9.300000190734863,-64.62081909179688,1.7999999523162842],
[9.300000190734863,-64.62081909179688,1.7999999523162842],[8.5,-66.02081298828125,1],[8.5,-63.82081604003906,1],
[-8.5,-66.02081298828125,1.899999976158142],[-8.5,-66.02081298828125,1],[-7,-67.52081298828125,0.4000000059604645],
[-7,-67.52081298828125,0.4000000059604645],[-8.5,-66.02081298828125,1],[-8.5,-66.02081298828125,2.7755575615628914e-16],
[-7,-67.52081298828125,0.4000000059604645],[-8.5,-66.02081298828125,2.7755575615628914e-16],[-7,-67.52081298828125,2.7755575615628914e-16],
[-8.5,-66.02081298828125,2.200000047683716],[-9.300000190734863,-65.22081756591797,2.200000047683716],[-8.5,-66.02081298828125,1.899999976158142],
[-8.5,-66.02081298828125,1.899999976158142],[-9.300000190734863,-65.22081756591797,2.200000047683716],[-9.300000190734863,-65.22081756591797,1.7999999523162842],
[-8.5,-66.02081298828125,1.899999976158142],[-9.300000190734863,-65.22081756591797,1.7999999523162842],[-8.5,-66.02081298828125,1],
[-9.300000190734863,-64.62081909179688,1.7999999523162842],[-9.300000190734863,-65.22081756591797,1.7999999523162842],[-9.300000190734863,-64.62081909179688,2.200000047683716],
[-9.300000190734863,-64.62081909179688,2.200000047683716],[-9.300000190734863,-65.22081756591797,1.7999999523162842],[-9.300000190734863,-65.22081756591797,2.200000047683716],
[-8.5,-63.82081604003906,1],[-8.5,-66.02081298828125,1],[-9.300000190734863,-64.62081909179688,1.7999999523162842],
[-9.300000190734863,-64.62081909179688,1.7999999523162842],[-8.5,-66.02081298828125,1],[-9.300000190734863,-65.22081756591797,1.7999999523162842],
[-9.300000190734863,-59.7791862487793,1.7999999523162842],[-9.300000190734863,-60.37918472290039,1.7999999523162842],[-9.300000190734863,-59.7791862487793,2.200000047683716],
[-9.300000190734863,-59.7791862487793,2.200000047683716],[-9.300000190734863,-60.37918472290039,1.7999999523162842],[-9.300000190734863,-60.37918472290039,2.200000047683716],
[-8.5,-58.979183197021484,1],[-8.5,-61.17918395996094,1],[-9.300000190734863,-59.7791862487793,1.7999999523162842],
[-9.300000190734863,-59.7791862487793,1.7999999523162842],[-8.5,-61.17918395996094,1],[-9.300000190734863,-60.37918472290039,1.7999999523162842],
[-8.5,-83.97918701171875,1.899999976158142],[-8.5,-66.02081298828125,1.899999976158142],[-7,-82.47918701171875,0.4000000059604645],
[-7,-82.47918701171875,0.4000000059604645],[-8.5,-66.02081298828125,1.899999976158142],[-7,-67.52081298828125,0.4000000059604645],
[-7,-67.52081298828125,2.7755575615628914e-16],[-7,-82.47918701171875,2.7755575615628914e-16],[-7,-67.52081298828125,0.4000000059604645],
[-7,-67.52081298828125,0.4000000059604645],[-7,-82.47918701171875,2.7755575615628914e-16],[-7,-82.47918701171875,0.4000000059604645],
[7,-107.47918701171875,0.4000000059604645],[7,-92.52081298828125,0.4000000059604645],[8.5,-108.97918701171875,1.899999976158142],
[8.5,-108.97918701171875,1.899999976158142],[7,-92.52081298828125,0.4000000059604645],[8.5,-91.02081298828125,1.899999976158142],
[8.5,-83.97918701171875,1.899999976158142],[8.5,-66.02081298828125,1.899999976158142],[8.5,-83.97918701171875,2.200000047683716],
[8.5,-83.97918701171875,2.200000047683716],[8.5,-66.02081298828125,1.899999976158142],[8.5,-66.02081298828125,2.200000047683716],
[8.5,-86.17918395996094,1],[9.300000190734863,-85.37918090820312,1.7999999523162842],[8.5,-86.17918395996094,2.200000047683716],
[8.5,-86.17918395996094,2.200000047683716],[9.300000190734863,-85.37918090820312,1.7999999523162842],[9.300000190734863,-85.37918090820312,2.200000047683716],
[-8.5,-88.82081604003906,1],[-9.300000190734863,-89.62081909179688,1.7999999523162842],[-8.5,-88.82081604003906,2.200000047683716],
[-8.5,-88.82081604003906,2.200000047683716],[-9.300000190734863,-89.62081909179688,1.7999999523162842],[-9.300000190734863,-89.62081909179688,2.200000047683716],
[8.5,-88.82081604003906,1],[8.5,-88.82081604003906,2.200000047683716],[9.300000190734863,-89.62081909179688,1.7999999523162842],
[9.300000190734863,-89.62081909179688,1.7999999523162842],[8.5,-88.82081604003906,2.200000047683716],[9.300000190734863,-89.62081909179688,2.200000047683716],
[-8.5,-88.82081604003906,2.200000047683716],[-8.5,-86.17918395996094,2.200000047683716],[-8.5,-88.82081604003906,1],
[-8.5,-88.82081604003906,1],[-8.5,-86.17918395996094,2.200000047683716],[-8.5,-86.17918395996094,1],
[-8.5,-88.82081604003906,1],[-8.5,-86.17918395996094,1],[-8.5,-91.02081298828125,2.7755575615628914e-16],
[-8.5,-91.02081298828125,2.7755575615628914e-16],[-8.5,-86.17918395996094,1],[-8.5,-83.97918701171875,2.7755575615628914e-16],
[-8.5,-83.97918701171875,2.7755575615628914e-16],[-8.5,-86.17918395996094,1],[-8.5,-83.97918701171875,1],
[-8.5,-91.02081298828125,2.7755575615628914e-16],[-8.5,-91.02081298828125,1],[-8.5,-88.82081604003906,1],
[-8.5,-83.97918701171875,2.200000047683716],[-8.5,-66.02081298828125,2.200000047683716],[-8.5,-83.97918701171875,1.899999976158142],
[-8.5,-83.97918701171875,1.899999976158142],[-8.5,-66.02081298828125,2.200000047683716],[-8.5,-66.02081298828125,1.899999976158142],
[-8.5,-86.17918395996094,1],[-8.5,-86.17918395996094,2.200000047683716],[-9.300000190734863,-85.37918090820312,1.7999999523162842],
[-9.300000190734863,-85.37918090820312,1.7999999523162842],[-8.5,-86.17918395996094,2.200000047683716],[-9.300000190734863,-85.37918090820312,2.200000047683716],
[9.300000190734863,-85.37918090820312,1.7999999523162842],[9.300000190734863,-84.77918243408203,1.7999999523162842],[9.300000190734863,-85.37918090820312,2.200000047683716],
[9.300000190734863,-85.37918090820312,2.200000047683716],[9.300000190734863,-84.77918243408203,1.7999999523162842],[9.300000190734863,-84.77918243408203,2.200000047683716],
[9.300000190734863,-85.37918090820312,1.7999999523162842],[8.5,-86.17918395996094,1],[9.300000190734863,-84.77918243408203,1.7999999523162842],
[9.300000190734863,-84.77918243408203,1.7999999523162842],[8.5,-86.17918395996094,1],[8.5,-83.97918701171875,1],
[9.300000190734863,-90.22081756591797,1.7999999523162842],[9.300000190734863,-89.62081909179688,1.7999999523162842],[9.300000190734863,-90.22081756591797,2.200000047683716],
[9.300000190734863,-90.22081756591797,2.200000047683716],[9.300000190734863,-89.62081909179688,1.7999999523162842],[9.300000190734863,-89.62081909179688,2.200000047683716],
[9.300000190734863,-90.22081756591797,1.7999999523162842],[8.5,-91.02081298828125,1],[9.300000190734863,-89.62081909179688,1.7999999523162842],
[9.300000190734863,-89.62081909179688,1.7999999523162842],[8.5,-91.02081298828125,1],[8.5,-88.82081604003906,1],
[-8.5,-91.02081298828125,1.899999976158142],[-8.5,-91.02081298828125,1],[-7,-92.52081298828125,0.4000000059604645],
[-7,-92.52081298828125,0.4000000059604645],[-8.5,-91.02081298828125,1],[-8.5,-91.02081298828125,2.7755575615628914e-16],
[-7,-92.52081298828125,0.4000000059604645],[-8.5,-91.02081298828125,2.7755575615628914e-16],[-7,-92.52081298828125,2.7755575615628914e-16],
[-8.5,-91.02081298828125,2.200000047683716],[-9.300000190734863,-90.22081756591797,2.200000047683716],[-8.5,-91.02081298828125,1.899999976158142],
[-8.5,-91.02081298828125,1.899999976158142],[-9.300000190734863,-90.22081756591797,2.200000047683716],[-9.300000190734863,-90.22081756591797,1.7999999523162842],
[-8.5,-91.02081298828125,1.899999976158142],[-9.300000190734863,-90.22081756591797,1.7999999523162842],[-8.5,-91.02081298828125,1],
[-9.300000190734863,-89.62081909179688,1.7999999523162842],[-9.300000190734863,-90.22081756591797,1.7999999523162842],[-9.300000190734863,-89.62081909179688,2.200000047683716],
[-9.300000190734863,-89.62081909179688,2.200000047683716],[-9.300000190734863,-90.22081756591797,1.7999999523162842],[-9.300000190734863,-90.22081756591797,2.200000047683716],
[-8.5,-88.82081604003906,1],[-8.5,-91.02081298828125,1],[-9.300000190734863,-89.62081909179688,1.7999999523162842],
[-9.300000190734863,-89.62081909179688,1.7999999523162842],[-8.5,-91.02081298828125,1],[-9.300000190734863,-90.22081756591797,1.7999999523162842],
[-9.300000190734863,-84.77918243408203,1.7999999523162842],[-9.300000190734863,-85.37918090820312,1.7999999523162842],[-9.300000190734863,-84.77918243408203,2.200000047683716],
[-9.300000190734863,-84.77918243408203,2.200000047683716],[-9.300000190734863,-85.37918090820312,1.7999999523162842],[-9.300000190734863,-85.37918090820312,2.200000047683716],
[-8.5,-83.97918701171875,1],[-8.5,-86.17918395996094,1],[-9.300000190734863,-84.77918243408203,1.7999999523162842],
[-9.300000190734863,-84.77918243408203,1.7999999523162842],[-8.5,-86.17918395996094,1],[-9.300000190734863,-85.37918090820312,1.7999999523162842],
[-8.5,-108.97918701171875,1.899999976158142],[-8.5,-91.02081298828125,1.899999976158142],[-7,-107.47918701171875,0.4000000059604645],
[-7,-107.47918701171875,0.4000000059604645],[-8.5,-91.02081298828125,1.899999976158142],[-7,-92.52081298828125,0.4000000059604645],
[-7,-92.52081298828125,2.7755575615628914e-16],[-7,-107.47918701171875,2.7755575615628914e-16],[-7,-92.52081298828125,0.4000000059604645],
[-7,-92.52081298828125,0.4000000059604645],[-7,-107.47918701171875,2.7755575615628914e-16],[-7,-107.47918701171875,0.4000000059604645],
[7,-132.47918701171875,0.4000000059604645],[7,-117.52081298828125,0.4000000059604645],[8.5,-133.97918701171875,1.899999976158142],
[8.5,-133.97918701171875,1.899999976158142],[7,-117.52081298828125,0.4000000059604645],[8.5,-116.02081298828125,1.899999976158142],
[8.5,-108.97918701171875,1.899999976158142],[8.5,-91.02081298828125,1.899999976158142],[8.5,-108.97918701171875,2.200000047683716],
[8.5,-108.97918701171875,2.200000047683716],[8.5,-91.02081298828125,1.899999976158142],[8.5,-91.02081298828125,2.200000047683716],
[8.5,-111.17918395996094,1],[9.300000190734863,-110.37918090820312,1.7999999523162842],[8.5,-111.17918395996094,2.200000047683716],
[8.5,-111.17918395996094,2.200000047683716],[9.300000190734863,-110.37918090820312,1.7999999523162842],[9.300000190734863,-110.37918090820312,2.200000047683716],
[-8.5,-113.82081604003906,1],[-9.300000190734863,-114.62081909179688,1.7999999523162842],[-8.5,-113.82081604003906,2.200000047683716],
[-8.5,-113.82081604003906,2.200000047683716],[-9.300000190734863,-114.62081909179688,1.7999999523162842],[-9.300000190734863,-114.62081909179688,2.200000047683716],
[8.5,-113.82081604003906,1],[8.5,-113.82081604003906,2.200000047683716],[9.300000190734863,-114.62081909179688,1.7999999523162842],
[9.300000190734863,-114.62081909179688,1.7999999523162842],[8.5,-113.82081604003906,2.200000047683716],[9.300000190734863,-114.62081909179688,2.200000047683716],
[-8.5,-113.82081604003906,2.200000047683716],[-8.5,-111.17918395996094,2.200000047683716],[-8.5,-113.82081604003906,1],
[-8.5,-113.82081604003906,1],[-8.5,-111.17918395996094,2.200000047683716],[-8.5,-111.17918395996094,1],
[-8.5,-113.82081604003906,1],[-8.5,-111.17918395996094,1],[-8.5,-116.02081298828125,2.7755575615628914e-16],
[-8.5,-116.02081298828125,2.7755575615628914e-16],[-8.5,-111.17918395996094,1],[-8.5,-108.97918701171875,2.7755575615628914e-16],
[-8.5,-108.97918701171875,2.7755575615628914e-16],[-8.5,-111.17918395996094,1],[-8.5,-108.97918701171875,1],
[-8.5,-116.02081298828125,2.7755575615628914e-16],[-8.5,-116.02081298828125,1],[-8.5,-113.82081604003906,1],
[-8.5,-108.97918701171875,2.200000047683716],[-8.5,-91.02081298828125,2.200000047683716],[-8.5,-108.97918701171875,1.899999976158142],
[-8.5,-108.97918701171875,1.899999976158142],[-8.5,-91.02081298828125,2.200000047683716],[-8.5,-91.02081298828125,1.899999976158142],
[-8.5,-111.17918395996094,1],[-8.5,-111.17918395996094,2.200000047683716],[-9.300000190734863,-110.37918090820312,1.7999999523162842],
[-9.300000190734863,-110.37918090820312,1.7999999523162842],[-8.5,-111.17918395996094,2.200000047683716],[-9.300000190734863,-110.37918090820312,2.200000047683716],
[9.300000190734863,-110.37918090820312,1.7999999523162842],[9.300000190734863,-109.77918243408203,1.7999999523162842],[9.300000190734863,-110.37918090820312,2.200000047683716],
[9.300000190734863,-110.37918090820312,2.200000047683716],[9.300000190734863,-109.77918243408203,1.7999999523162842],[9.300000190734863,-109.77918243408203,2.200000047683716],
[9.300000190734863,-110.37918090820312,1.7999999523162842],[8.5,-111.17918395996094,1],[9.300000190734863,-109.77918243408203,1.7999999523162842],
[9.300000190734863,-109.77918243408203,1.7999999523162842],[8.5,-111.17918395996094,1],[8.5,-108.97918701171875,1],
[9.300000190734863,-115.22081756591797,1.7999999523162842],[9.300000190734863,-114.62081909179688,1.7999999523162842],[9.300000190734863,-115.22081756591797,2.200000047683716],
[9.300000190734863,-115.22081756591797,2.200000047683716],[9.300000190734863,-114.62081909179688,1.7999999523162842],[9.300000190734863,-114.62081909179688,2.200000047683716],
[9.300000190734863,-115.22081756591797,1.7999999523162842],[8.5,-116.02081298828125,1],[9.300000190734863,-114.62081909179688,1.7999999523162842],
[9.300000190734863,-114.62081909179688,1.7999999523162842],[8.5,-116.02081298828125,1],[8.5,-113.82081604003906,1],
[-8.5,-116.02081298828125,1.899999976158142],[-8.5,-116.02081298828125,1],[-7,-117.52081298828125,0.4000000059604645],
[-7,-117.52081298828125,0.4000000059604645],[-8.5,-116.02081298828125,1],[-8.5,-116.02081298828125,2.7755575615628914e-16],
[-7,-117.52081298828125,0.4000000059604645],[-8.5,-116.02081298828125,2.7755575615628914e-16],[-7,-117.52081298828125,2.7755575615628914e-16],
[-8.5,-116.02081298828125,2.200000047683716],[-9.300000190734863,-115.22081756591797,2.200000047683716],[-8.5,-116.02081298828125,1.899999976158142],
[-8.5,-116.02081298828125,1.899999976158142],[-9.300000190734863,-115.22081756591797,2.200000047683716],[-9.300000190734863,-115.22081756591797,1.7999999523162842],
[-8.5,-116.02081298828125,1.899999976158142],[-9.300000190734863,-115.22081756591797,1.7999999523162842],[-8.5,-116.02081298828125,1],
[-9.300000190734863,-114.62081909179688,1.7999999523162842],[-9.300000190734863,-115.22081756591797,1.7999999523162842],[-9.300000190734863,-114.62081909179688,2.200000047683716],
[-9.300000190734863,-114.62081909179688,2.200000047683716],[-9.300000190734863,-115.22081756591797,1.7999999523162842],[-9.300000190734863,-115.22081756591797,2.200000047683716],
[-8.5,-113.82081604003906,1],[-8.5,-116.02081298828125,1],[-9.300000190734863,-114.62081909179688,1.7999999523162842],
[-9.300000190734863,-114.62081909179688,1.7999999523162842],[-8.5,-116.02081298828125,1],[-9.300000190734863,-115.22081756591797,1.7999999523162842],
[-9.300000190734863,-109.77918243408203,1.7999999523162842],[-9.300000190734863,-110.37918090820312,1.7999999523162842],[-9.300000190734863,-109.77918243408203,2.200000047683716],
[-9.300000190734863,-109.77918243408203,2.200000047683716],[-9.300000190734863,-110.37918090820312,1.7999999523162842],[-9.300000190734863,-110.37918090820312,2.200000047683716],
[-8.5,-108.97918701171875,1],[-8.5,-111.17918395996094,1],[-9.300000190734863,-109.77918243408203,1.7999999523162842],
[-9.300000190734863,-109.77918243408203,1.7999999523162842],[-8.5,-111.17918395996094,1],[-9.300000190734863,-110.37918090820312,1.7999999523162842],
[-8.5,-133.97918701171875,1.899999976158142],[-8.5,-116.02081298828125,1.899999976158142],[-7,-132.47918701171875,0.4000000059604645],
[-7,-132.47918701171875,0.4000000059604645],[-8.5,-116.02081298828125,1.899999976158142],[-7,-117.52081298828125,0.4000000059604645],
[-7,-117.52081298828125,2.7755575615628914e-16],[-7,-132.47918701171875,2.7755575615628914e-16],[-7,-117.52081298828125,0.4000000059604645],
[-7,-117.52081298828125,0.4000000059604645],[-7,-132.47918701171875,2.7755575615628914e-16],[-7,-132.47918701171875,0.4000000059604645],
[7,-157.47918701171875,0.4000000059604645],[7,-142.52081298828125,0.4000000059604645],[8.5,-158.97918701171875,1.899999976158142],
[8.5,-158.97918701171875,1.899999976158142],[7,-142.52081298828125,0.4000000059604645],[8.5,-141.02081298828125,1.899999976158142],
[8.5,-133.97918701171875,1.899999976158142],[8.5,-116.02081298828125,1.899999976158142],[8.5,-133.97918701171875,2.200000047683716],
[8.5,-133.97918701171875,2.200000047683716],[8.5,-116.02081298828125,1.899999976158142],[8.5,-116.02081298828125,2.200000047683716],
[8.5,-136.17918395996094,1],[9.300000190734863,-135.37918090820312,1.7999999523162842],[8.5,-136.17918395996094,2.200000047683716],
[8.5,-136.17918395996094,2.200000047683716],[9.300000190734863,-135.37918090820312,1.7999999523162842],[9.300000190734863,-135.37918090820312,2.200000047683716],
[-8.5,-138.82081604003906,1],[-9.300000190734863,-139.62081909179688,1.7999999523162842],[-8.5,-138.82081604003906,2.200000047683716],
[-8.5,-138.82081604003906,2.200000047683716],[-9.300000190734863,-139.62081909179688,1.7999999523162842],[-9.300000190734863,-139.62081909179688,2.200000047683716],
[8.5,-138.82081604003906,1],[8.5,-138.82081604003906,2.200000047683716],[9.300000190734863,-139.62081909179688,1.7999999523162842],
[9.300000190734863,-139.62081909179688,1.7999999523162842],[8.5,-138.82081604003906,2.200000047683716],[9.300000190734863,-139.62081909179688,2.200000047683716],
[-8.5,-138.82081604003906,2.200000047683716],[-8.5,-136.17918395996094,2.200000047683716],[-8.5,-138.82081604003906,1],
[-8.5,-138.82081604003906,1],[-8.5,-136.17918395996094,2.200000047683716],[-8.5,-136.17918395996094,1],
[-8.5,-138.82081604003906,1],[-8.5,-136.17918395996094,1],[-8.5,-141.02081298828125,2.7755575615628914e-16],
[-8.5,-141.02081298828125,2.7755575615628914e-16],[-8.5,-136.17918395996094,1],[-8.5,-133.97918701171875,2.7755575615628914e-16],
[-8.5,-133.97918701171875,2.7755575615628914e-16],[-8.5,-136.17918395996094,1],[-8.5,-133.97918701171875,1],
[-8.5,-141.02081298828125,2.7755575615628914e-16],[-8.5,-141.02081298828125,1],[-8.5,-138.82081604003906,1],
[-8.5,-133.97918701171875,2.200000047683716],[-8.5,-116.02081298828125,2.200000047683716],[-8.5,-133.97918701171875,1.899999976158142],
[-8.5,-133.97918701171875,1.899999976158142],[-8.5,-116.02081298828125,2.200000047683716],[-8.5,-116.02081298828125,1.899999976158142],
[-8.5,-136.17918395996094,1],[-8.5,-136.17918395996094,2.200000047683716],[-9.300000190734863,-135.37918090820312,1.7999999523162842],
[-9.300000190734863,-135.37918090820312,1.7999999523162842],[-8.5,-136.17918395996094,2.200000047683716],[-9.300000190734863,-135.37918090820312,2.200000047683716],
[9.300000190734863,-135.37918090820312,1.7999999523162842],[9.300000190734863,-134.77919006347656,1.7999999523162842],[9.300000190734863,-135.37918090820312,2.200000047683716],
[9.300000190734863,-135.37918090820312,2.200000047683716],[9.300000190734863,-134.77919006347656,1.7999999523162842],[9.300000190734863,-134.77919006347656,2.200000047683716],
[9.300000190734863,-135.37918090820312,1.7999999523162842],[8.5,-136.17918395996094,1],[9.300000190734863,-134.77919006347656,1.7999999523162842],
[9.300000190734863,-134.77919006347656,1.7999999523162842],[8.5,-136.17918395996094,1],[8.5,-133.97918701171875,1],
[9.300000190734863,-140.22080993652344,1.7999999523162842],[9.300000190734863,-139.62081909179688,1.7999999523162842],[9.300000190734863,-140.22080993652344,2.200000047683716],
[9.300000190734863,-140.22080993652344,2.200000047683716],[9.300000190734863,-139.62081909179688,1.7999999523162842],[9.300000190734863,-139.62081909179688,2.200000047683716],
[9.300000190734863,-140.22080993652344,1.7999999523162842],[8.5,-141.02081298828125,1],[9.300000190734863,-139.62081909179688,1.7999999523162842],
[9.300000190734863,-139.62081909179688,1.7999999523162842],[8.5,-141.02081298828125,1],[8.5,-138.82081604003906,1],
[-8.5,-141.02081298828125,1.899999976158142],[-8.5,-141.02081298828125,1],[-7,-142.52081298828125,0.4000000059604645],
[-7,-142.52081298828125,0.4000000059604645],[-8.5,-141.02081298828125,1],[-8.5,-141.02081298828125,2.7755575615628914e-16],
[-7,-142.52081298828125,0.4000000059604645],[-8.5,-141.02081298828125,2.7755575615628914e-16],[-7,-142.52081298828125,2.7755575615628914e-16],
[-8.5,-141.02081298828125,2.200000047683716],[-9.300000190734863,-140.22080993652344,2.200000047683716],[-8.5,-141.02081298828125,1.899999976158142],
[-8.5,-141.02081298828125,1.899999976158142],[-9.300000190734863,-140.22080993652344,2.200000047683716],[-9.300000190734863,-140.22080993652344,1.7999999523162842],
[-8.5,-141.02081298828125,1.899999976158142],[-9.300000190734863,-140.22080993652344,1.7999999523162842],[-8.5,-141.02081298828125,1],
[-9.300000190734863,-139.62081909179688,1.7999999523162842],[-9.300000190734863,-140.22080993652344,1.7999999523162842],[-9.300000190734863,-139.62081909179688,2.200000047683716],
[-9.300000190734863,-139.62081909179688,2.200000047683716],[-9.300000190734863,-140.22080993652344,1.7999999523162842],[-9.300000190734863,-140.22080993652344,2.200000047683716],
[-8.5,-138.82081604003906,1],[-8.5,-141.02081298828125,1],[-9.300000190734863,-139.62081909179688,1.7999999523162842],
[-9.300000190734863,-139.62081909179688,1.7999999523162842],[-8.5,-141.02081298828125,1],[-9.300000190734863,-140.22080993652344,1.7999999523162842],
[-9.300000190734863,-134.77919006347656,1.7999999523162842],[-9.300000190734863,-135.37918090820312,1.7999999523162842],[-9.300000190734863,-134.77919006347656,2.200000047683716],
[-9.300000190734863,-134.77919006347656,2.200000047683716],[-9.300000190734863,-135.37918090820312,1.7999999523162842],[-9.300000190734863,-135.37918090820312,2.200000047683716],
[-8.5,-133.97918701171875,1],[-8.5,-136.17918395996094,1],[-9.300000190734863,-134.77919006347656,1.7999999523162842],
[-9.300000190734863,-134.77919006347656,1.7999999523162842],[-8.5,-136.17918395996094,1],[-9.300000190734863,-135.37918090820312,1.7999999523162842],
[-8.5,-158.97918701171875,1.899999976158142],[-8.5,-141.02081298828125,1.899999976158142],[-7,-157.47918701171875,0.4000000059604645],
[-7,-157.47918701171875,0.4000000059604645],[-8.5,-141.02081298828125,1.899999976158142],[-7,-142.52081298828125,0.4000000059604645],
[-7,-142.52081298828125,2.7755575615628914e-16],[-7,-157.47918701171875,2.7755575615628914e-16],[-7,-142.52081298828125,0.4000000059604645],
[-7,-142.52081298828125,0.4000000059604645],[-7,-157.47918701171875,2.7755575615628914e-16],[-7,-157.47918701171875,0.4000000059604645],
[7,-182.47918701171875,0.4000000059604645],[7,-167.52081298828125,0.4000000059604645],[8.5,-183.97918701171875,1.899999976158142],
[8.5,-183.97918701171875,1.899999976158142],[7,-167.52081298828125,0.4000000059604645],[8.5,-166.02081298828125,1.899999976158142],
[8.5,-158.97918701171875,1.899999976158142],[8.5,-141.02081298828125,1.899999976158142],[8.5,-158.97918701171875,2.200000047683716],
[8.5,-158.97918701171875,2.200000047683716],[8.5,-141.02081298828125,1.899999976158142],[8.5,-141.02081298828125,2.200000047683716],
[8.5,-161.17918395996094,1],[9.300000190734863,-160.37918090820312,1.7999999523162842],[8.5,-161.17918395996094,2.200000047683716],
[8.5,-161.17918395996094,2.200000047683716],[9.300000190734863,-160.37918090820312,1.7999999523162842],[9.300000190734863,-160.37918090820312,2.200000047683716],
[-8.5,-163.82081604003906,1],[-9.300000190734863,-164.62081909179688,1.7999999523162842],[-8.5,-163.82081604003906,2.200000047683716],
[-8.5,-163.82081604003906,2.200000047683716],[-9.300000190734863,-164.62081909179688,1.7999999523162842],[-9.300000190734863,-164.62081909179688,2.200000047683716],
[8.5,-163.82081604003906,1],[8.5,-163.82081604003906,2.200000047683716],[9.300000190734863,-164.62081909179688,1.7999999523162842],
[9.300000190734863,-164.62081909179688,1.7999999523162842],[8.5,-163.82081604003906,2.200000047683716],[9.300000190734863,-164.62081909179688,2.200000047683716],
[-8.5,-163.82081604003906,2.200000047683716],[-8.5,-161.17918395996094,2.200000047683716],[-8.5,-163.82081604003906,1],
[-8.5,-163.82081604003906,1],[-8.5,-161.17918395996094,2.200000047683716],[-8.5,-161.17918395996094,1],
[-8.5,-163.82081604003906,1],[-8.5,-161.17918395996094,1],[-8.5,-166.02081298828125,2.7755575615628914e-16],
[-8.5,-166.02081298828125,2.7755575615628914e-16],[-8.5,-161.17918395996094,1],[-8.5,-158.97918701171875,2.7755575615628914e-16],
[-8.5,-158.97918701171875,2.7755575615628914e-16],[-8.5,-161.17918395996094,1],[-8.5,-158.97918701171875,1],
[-8.5,-166.02081298828125,2.7755575615628914e-16],[-8.5,-166.02081298828125,1],[-8.5,-163.82081604003906,1],
[-8.5,-158.97918701171875,2.200000047683716],[-8.5,-141.02081298828125,2.200000047683716],[-8.5,-158.97918701171875,1.899999976158142],
[-8.5,-158.97918701171875,1.899999976158142],[-8.5,-141.02081298828125,2.200000047683716],[-8.5,-141.02081298828125,1.899999976158142],
[-8.5,-161.17918395996094,1],[-8.5,-161.17918395996094,2.200000047683716],[-9.300000190734863,-160.37918090820312,1.7999999523162842],
[-9.300000190734863,-160.37918090820312,1.7999999523162842],[-8.5,-161.17918395996094,2.200000047683716],[-9.300000190734863,-160.37918090820312,2.200000047683716],
[9.300000190734863,-160.37918090820312,1.7999999523162842],[9.300000190734863,-159.77919006347656,1.7999999523162842],[9.300000190734863,-160.37918090820312,2.200000047683716],
[9.300000190734863,-160.37918090820312,2.200000047683716],[9.300000190734863,-159.77919006347656,1.7999999523162842],[9.300000190734863,-159.77919006347656,2.200000047683716],
[9.300000190734863,-160.37918090820312,1.7999999523162842],[8.5,-161.17918395996094,1],[9.300000190734863,-159.77919006347656,1.7999999523162842],
[9.300000190734863,-159.77919006347656,1.7999999523162842],[8.5,-161.17918395996094,1],[8.5,-158.97918701171875,1],
[9.300000190734863,-165.22080993652344,1.7999999523162842],[9.300000190734863,-164.62081909179688,1.7999999523162842],[9.300000190734863,-165.22080993652344,2.200000047683716],
[9.300000190734863,-165.22080993652344,2.200000047683716],[9.300000190734863,-164.62081909179688,1.7999999523162842],[9.300000190734863,-164.62081909179688,2.200000047683716],
[9.300000190734863,-165.22080993652344,1.7999999523162842],[8.5,-166.02081298828125,1],[9.300000190734863,-164.62081909179688,1.7999999523162842],
[9.300000190734863,-164.62081909179688,1.7999999523162842],[8.5,-166.02081298828125,1],[8.5,-163.82081604003906,1],
[-8.5,-166.02081298828125,1.899999976158142],[-8.5,-166.02081298828125,1],[-7,-167.52081298828125,0.4000000059604645],
[-7,-167.52081298828125,0.4000000059604645],[-8.5,-166.02081298828125,1],[-8.5,-166.02081298828125,2.7755575615628914e-16],
[-7,-167.52081298828125,0.4000000059604645],[-8.5,-166.02081298828125,2.7755575615628914e-16],[-7,-167.52081298828125,2.7755575615628914e-16],
[-8.5,-166.02081298828125,2.200000047683716],[-9.300000190734863,-165.22080993652344,2.200000047683716],[-8.5,-166.02081298828125,1.899999976158142],
[-8.5,-166.02081298828125,1.899999976158142],[-9.300000190734863,-165.22080993652344,2.200000047683716],[-9.300000190734863,-165.22080993652344,1.7999999523162842],
[-8.5,-166.02081298828125,1.899999976158142],[-9.300000190734863,-165.22080993652344,1.7999999523162842],[-8.5,-166.02081298828125,1],
[-9.300000190734863,-164.62081909179688,1.7999999523162842],[-9.300000190734863,-165.22080993652344,1.7999999523162842],[-9.300000190734863,-164.62081909179688,2.200000047683716],
[-9.300000190734863,-164.62081909179688,2.200000047683716],[-9.300000190734863,-165.22080993652344,1.7999999523162842],[-9.300000190734863,-165.22080993652344,2.200000047683716],
[-8.5,-163.82081604003906,1],[-8.5,-166.02081298828125,1],[-9.300000190734863,-164.62081909179688,1.7999999523162842],
[-9.300000190734863,-164.62081909179688,1.7999999523162842],[-8.5,-166.02081298828125,1],[-9.300000190734863,-165.22080993652344,1.7999999523162842],
[-9.300000190734863,-159.77919006347656,1.7999999523162842],[-9.300000190734863,-160.37918090820312,1.7999999523162842],[-9.300000190734863,-159.77919006347656,2.200000047683716],
[-9.300000190734863,-159.77919006347656,2.200000047683716],[-9.300000190734863,-160.37918090820312,1.7999999523162842],[-9.300000190734863,-160.37918090820312,2.200000047683716],
[-8.5,-158.97918701171875,1],[-8.5,-161.17918395996094,1],[-9.300000190734863,-159.77919006347656,1.7999999523162842],
[-9.300000190734863,-159.77919006347656,1.7999999523162842],[-8.5,-161.17918395996094,1],[-9.300000190734863,-160.37918090820312,1.7999999523162842],
[-8.5,-183.97918701171875,1.899999976158142],[-8.5,-166.02081298828125,1.899999976158142],[-7,-182.47918701171875,0.4000000059604645],
[-7,-182.47918701171875,0.4000000059604645],[-8.5,-166.02081298828125,1.899999976158142],[-7,-167.52081298828125,0.4000000059604645],
[-7,-167.52081298828125,2.7755575615628914e-16],[-7,-182.47918701171875,2.7755575615628914e-16],[-7,-167.52081298828125,0.4000000059604645],
[-7,-167.52081298828125,0.4000000059604645],[-7,-182.47918701171875,2.7755575615628914e-16],[-7,-182.47918701171875,0.4000000059604645],
[7,-207.47918701171875,0.4000000059604645],[7,-192.52081298828125,0.4000000059604645],[8.5,-208.97918701171875,1.899999976158142],
[8.5,-208.97918701171875,1.899999976158142],[7,-192.52081298828125,0.4000000059604645],[8.5,-191.02081298828125,1.899999976158142],
[8.5,-183.97918701171875,1.899999976158142],[8.5,-166.02081298828125,1.899999976158142],[8.5,-183.97918701171875,2.200000047683716],
[8.5,-183.97918701171875,2.200000047683716],[8.5,-166.02081298828125,1.899999976158142],[8.5,-166.02081298828125,2.200000047683716],
[8.5,-186.17918395996094,1],[9.300000190734863,-185.37918090820312,1.7999999523162842],[8.5,-186.17918395996094,2.200000047683716],
[8.5,-186.17918395996094,2.200000047683716],[9.300000190734863,-185.37918090820312,1.7999999523162842],[9.300000190734863,-185.37918090820312,2.200000047683716],
[-8.5,-188.82081604003906,1],[-9.300000190734863,-189.62081909179688,1.7999999523162842],[-8.5,-188.82081604003906,2.200000047683716],
[-8.5,-188.82081604003906,2.200000047683716],[-9.300000190734863,-189.62081909179688,1.7999999523162842],[-9.300000190734863,-189.62081909179688,2.200000047683716],
[8.5,-188.82081604003906,1],[8.5,-188.82081604003906,2.200000047683716],[9.300000190734863,-189.62081909179688,1.7999999523162842],
[9.300000190734863,-189.62081909179688,1.7999999523162842],[8.5,-188.82081604003906,2.200000047683716],[9.300000190734863,-189.62081909179688,2.200000047683716],
[-8.5,-188.82081604003906,2.200000047683716],[-8.5,-186.17918395996094,2.200000047683716],[-8.5,-188.82081604003906,1],
[-8.5,-188.82081604003906,1],[-8.5,-186.17918395996094,2.200000047683716],[-8.5,-186.17918395996094,1],
[-8.5,-188.82081604003906,1],[-8.5,-186.17918395996094,1],[-8.5,-191.02081298828125,2.7755575615628914e-16],
[-8.5,-191.02081298828125,2.7755575615628914e-16],[-8.5,-186.17918395996094,1],[-8.5,-183.97918701171875,2.7755575615628914e-16],
[-8.5,-183.97918701171875,2.7755575615628914e-16],[-8.5,-186.17918395996094,1],[-8.5,-183.97918701171875,1],
[-8.5,-191.02081298828125,2.7755575615628914e-16],[-8.5,-191.02081298828125,1],[-8.5,-188.82081604003906,1],
[-8.5,-183.97918701171875,2.200000047683716],[-8.5,-166.02081298828125,2.200000047683716],[-8.5,-183.97918701171875,1.899999976158142],
[-8.5,-183.97918701171875,1.899999976158142],[-8.5,-166.02081298828125,2.200000047683716],[-8.5,-166.02081298828125,1.899999976158142],
[-8.5,-186.17918395996094,1],[-8.5,-186.17918395996094,2.200000047683716],[-9.300000190734863,-185.37918090820312,1.7999999523162842],
[-9.300000190734863,-185.37918090820312,1.7999999523162842],[-8.5,-186.17918395996094,2.200000047683716],[-9.300000190734863,-185.37918090820312,2.200000047683716],
[9.300000190734863,-185.37918090820312,1.7999999523162842],[9.300000190734863,-184.77919006347656,1.7999999523162842],[9.300000190734863,-185.37918090820312,2.200000047683716],
[9.300000190734863,-185.37918090820312,2.200000047683716],[9.300000190734863,-184.77919006347656,1.7999999523162842],[9.300000190734863,-184.77919006347656,2.200000047683716],
[9.300000190734863,-185.37918090820312,1.7999999523162842],[8.5,-186.17918395996094,1],[9.300000190734863,-184.77919006347656,1.7999999523162842],
[9.300000190734863,-184.77919006347656,1.7999999523162842],[8.5,-186.17918395996094,1],[8.5,-183.97918701171875,1],
[9.300000190734863,-190.22080993652344,1.7999999523162842],[9.300000190734863,-189.62081909179688,1.7999999523162842],[9.300000190734863,-190.22080993652344,2.200000047683716],
[9.300000190734863,-190.22080993652344,2.200000047683716],[9.300000190734863,-189.62081909179688,1.7999999523162842],[9.300000190734863,-189.62081909179688,2.200000047683716],
[9.300000190734863,-190.22080993652344,1.7999999523162842],[8.5,-191.02081298828125,1],[9.300000190734863,-189.62081909179688,1.7999999523162842],
[9.300000190734863,-189.62081909179688,1.7999999523162842],[8.5,-191.02081298828125,1],[8.5,-188.82081604003906,1],
[-8.5,-191.02081298828125,1.899999976158142],[-8.5,-191.02081298828125,1],[-7,-192.52081298828125,0.4000000059604645],
[-7,-192.52081298828125,0.4000000059604645],[-8.5,-191.02081298828125,1],[-8.5,-191.02081298828125,2.7755575615628914e-16],
[-7,-192.52081298828125,0.4000000059604645],[-8.5,-191.02081298828125,2.7755575615628914e-16],[-7,-192.52081298828125,2.7755575615628914e-16],
[-8.5,-191.02081298828125,2.200000047683716],[-9.300000190734863,-190.22080993652344,2.200000047683716],[-8.5,-191.02081298828125,1.899999976158142],
[-8.5,-191.02081298828125,1.899999976158142],[-9.300000190734863,-190.22080993652344,2.200000047683716],[-9.300000190734863,-190.22080993652344,1.7999999523162842],
[-8.5,-191.02081298828125,1.899999976158142],[-9.300000190734863,-190.22080993652344,1.7999999523162842],[-8.5,-191.02081298828125,1],
[-9.300000190734863,-189.62081909179688,1.7999999523162842],[-9.300000190734863,-190.22080993652344,1.7999999523162842],[-9.300000190734863,-189.62081909179688,2.200000047683716],
[-9.300000190734863,-189.62081909179688,2.200000047683716],[-9.300000190734863,-190.22080993652344,1.7999999523162842],[-9.300000190734863,-190.22080993652344,2.200000047683716],
[-8.5,-188.82081604003906,1],[-8.5,-191.02081298828125,1],[-9.300000190734863,-189.62081909179688,1.7999999523162842],
[-9.300000190734863,-189.62081909179688,1.7999999523162842],[-8.5,-191.02081298828125,1],[-9.300000190734863,-190.22080993652344,1.7999999523162842],
[-9.300000190734863,-184.77919006347656,1.7999999523162842],[-9.300000190734863,-185.37918090820312,1.7999999523162842],[-9.300000190734863,-184.77919006347656,2.200000047683716],
[-9.300000190734863,-184.77919006347656,2.200000047683716],[-9.300000190734863,-185.37918090820312,1.7999999523162842],[-9.300000190734863,-185.37918090820312,2.200000047683716],
[-8.5,-183.97918701171875,1],[-8.5,-186.17918395996094,1],[-9.300000190734863,-184.77919006347656,1.7999999523162842],
[-9.300000190734863,-184.77919006347656,1.7999999523162842],[-8.5,-186.17918395996094,1],[-9.300000190734863,-185.37918090820312,1.7999999523162842],
[-8.5,-208.97918701171875,1.899999976158142],[-8.5,-191.02081298828125,1.899999976158142],[-7,-207.47918701171875,0.4000000059604645],
[-7,-207.47918701171875,0.4000000059604645],[-8.5,-191.02081298828125,1.899999976158142],[-7,-192.52081298828125,0.4000000059604645],
[-7,-192.52081298828125,2.7755575615628914e-16],[-7,-207.47918701171875,2.7755575615628914e-16],[-7,-192.52081298828125,0.4000000059604645],
[-7,-192.52081298828125,0.4000000059604645],[-7,-207.47918701171875,2.7755575615628914e-16],[-7,-207.47918701171875,0.4000000059604645],
[7,-232.47918701171875,0.4000000059604645],[7,-217.52081298828125,0.4000000059604645],[8.5,-233.97918701171875,1.899999976158142],
[8.5,-233.97918701171875,1.899999976158142],[7,-217.52081298828125,0.4000000059604645],[8.5,-216.02081298828125,1.899999976158142],
[8.5,-208.97918701171875,1.899999976158142],[8.5,-191.02081298828125,1.899999976158142],[8.5,-208.97918701171875,2.200000047683716],
[8.5,-208.97918701171875,2.200000047683716],[8.5,-191.02081298828125,1.899999976158142],[8.5,-191.02081298828125,2.200000047683716],
[8.5,-211.17918395996094,1],[9.300000190734863,-210.37918090820312,1.7999999523162842],[8.5,-211.17918395996094,2.200000047683716],
[8.5,-211.17918395996094,2.200000047683716],[9.300000190734863,-210.37918090820312,1.7999999523162842],[9.300000190734863,-210.37918090820312,2.200000047683716],
[-8.5,-213.82081604003906,1],[-9.300000190734863,-214.62081909179688,1.7999999523162842],[-8.5,-213.82081604003906,2.200000047683716],
[-8.5,-213.82081604003906,2.200000047683716],[-9.300000190734863,-214.62081909179688,1.7999999523162842],[-9.300000190734863,-214.62081909179688,2.200000047683716],
[8.5,-213.82081604003906,1],[8.5,-213.82081604003906,2.200000047683716],[9.300000190734863,-214.62081909179688,1.7999999523162842],
[9.300000190734863,-214.62081909179688,1.7999999523162842],[8.5,-213.82081604003906,2.200000047683716],[9.300000190734863,-214.62081909179688,2.200000047683716],
[-8.5,-213.82081604003906,2.200000047683716],[-8.5,-211.17918395996094,2.200000047683716],[-8.5,-213.82081604003906,1],
[-8.5,-213.82081604003906,1],[-8.5,-211.17918395996094,2.200000047683716],[-8.5,-211.17918395996094,1],
[-8.5,-213.82081604003906,1],[-8.5,-211.17918395996094,1],[-8.5,-216.02081298828125,2.7755575615628914e-16],
[-8.5,-216.02081298828125,2.7755575615628914e-16],[-8.5,-211.17918395996094,1],[-8.5,-208.97918701171875,2.7755575615628914e-16],
[-8.5,-208.97918701171875,2.7755575615628914e-16],[-8.5,-211.17918395996094,1],[-8.5,-208.97918701171875,1],
[-8.5,-216.02081298828125,2.7755575615628914e-16],[-8.5,-216.02081298828125,1],[-8.5,-213.82081604003906,1],
[-8.5,-208.97918701171875,2.200000047683716],[-8.5,-191.02081298828125,2.200000047683716],[-8.5,-208.97918701171875,1.899999976158142],
[-8.5,-208.97918701171875,1.899999976158142],[-8.5,-191.02081298828125,2.200000047683716],[-8.5,-191.02081298828125,1.899999976158142],
[-8.5,-211.17918395996094,1],[-8.5,-211.17918395996094,2.200000047683716],[-9.300000190734863,-210.37918090820312,1.7999999523162842],
[-9.300000190734863,-210.37918090820312,1.7999999523162842],[-8.5,-211.17918395996094,2.200000047683716],[-9.300000190734863,-210.37918090820312,2.200000047683716],
[9.300000190734863,-210.37918090820312,1.7999999523162842],[9.300000190734863,-209.77919006347656,1.7999999523162842],[9.300000190734863,-210.37918090820312,2.200000047683716],
[9.300000190734863,-210.37918090820312,2.200000047683716],[9.300000190734863,-209.77919006347656,1.7999999523162842],[9.300000190734863,-209.77919006347656,2.200000047683716],
[9.300000190734863,-210.37918090820312,1.7999999523162842],[8.5,-211.17918395996094,1],[9.300000190734863,-209.77919006347656,1.7999999523162842],
[9.300000190734863,-209.77919006347656,1.7999999523162842],[8.5,-211.17918395996094,1],[8.5,-208.97918701171875,1],
[9.300000190734863,-215.22080993652344,1.7999999523162842],[9.300000190734863,-214.62081909179688,1.7999999523162842],[9.300000190734863,-215.22080993652344,2.200000047683716],
[9.300000190734863,-215.22080993652344,2.200000047683716],[9.300000190734863,-214.62081909179688,1.7999999523162842],[9.300000190734863,-214.62081909179688,2.200000047683716],
[9.300000190734863,-215.22080993652344,1.7999999523162842],[8.5,-216.02081298828125,1],[9.300000190734863,-214.62081909179688,1.7999999523162842],
[9.300000190734863,-214.62081909179688,1.7999999523162842],[8.5,-216.02081298828125,1],[8.5,-213.82081604003906,1],
[-8.5,-216.02081298828125,1.899999976158142],[-8.5,-216.02081298828125,1],[-7,-217.52081298828125,0.4000000059604645],
[-7,-217.52081298828125,0.4000000059604645],[-8.5,-216.02081298828125,1],[-8.5,-216.02081298828125,2.7755575615628914e-16],
[-7,-217.52081298828125,0.4000000059604645],[-8.5,-216.02081298828125,2.7755575615628914e-16],[-7,-217.52081298828125,2.7755575615628914e-16],
[-8.5,-216.02081298828125,2.200000047683716],[-9.300000190734863,-215.22080993652344,2.200000047683716],[-8.5,-216.02081298828125,1.899999976158142],
[-8.5,-216.02081298828125,1.899999976158142],[-9.300000190734863,-215.22080993652344,2.200000047683716],[-9.300000190734863,-215.22080993652344,1.7999999523162842],
[-8.5,-216.02081298828125,1.899999976158142],[-9.300000190734863,-215.22080993652344,1.7999999523162842],[-8.5,-216.02081298828125,1],
[-9.300000190734863,-214.62081909179688,1.7999999523162842],[-9.300000190734863,-215.22080993652344,1.7999999523162842],[-9.300000190734863,-214.62081909179688,2.200000047683716],
[-9.300000190734863,-214.62081909179688,2.200000047683716],[-9.300000190734863,-215.22080993652344,1.7999999523162842],[-9.300000190734863,-215.22080993652344,2.200000047683716],
[-8.5,-213.82081604003906,1],[-8.5,-216.02081298828125,1],[-9.300000190734863,-214.62081909179688,1.7999999523162842],
[-9.300000190734863,-214.62081909179688,1.7999999523162842],[-8.5,-216.02081298828125,1],[-9.300000190734863,-215.22080993652344,1.7999999523162842],
[-9.300000190734863,-209.77919006347656,1.7999999523162842],[-9.300000190734863,-210.37918090820312,1.7999999523162842],[-9.300000190734863,-209.77919006347656,2.200000047683716],
[-9.300000190734863,-209.77919006347656,2.200000047683716],[-9.300000190734863,-210.37918090820312,1.7999999523162842],[-9.300000190734863,-210.37918090820312,2.200000047683716],
[-8.5,-208.97918701171875,1],[-8.5,-211.17918395996094,1],[-9.300000190734863,-209.77919006347656,1.7999999523162842],
[-9.300000190734863,-209.77919006347656,1.7999999523162842],[-8.5,-211.17918395996094,1],[-9.300000190734863,-210.37918090820312,1.7999999523162842],
[-8.5,-233.97918701171875,1.899999976158142],[-8.5,-216.02081298828125,1.899999976158142],[-7,-232.47918701171875,0.4000000059604645],
[-7,-232.47918701171875,0.4000000059604645],[-8.5,-216.02081298828125,1.899999976158142],[-7,-217.52081298828125,0.4000000059604645],
[-8.5,-241.02081298828125,1.899999976158142],[-7,-242.52081298828125,0.4000000059604645],[-8.5,-250,1.899999976158142],
[-8.5,-250,1.899999976158142],[-7,-242.52081298828125,0.4000000059604645],[-7,-250,0.4000000059604645],
[-7,-217.52081298828125,2.7755575615628914e-16],[-7,-232.47918701171875,2.7755575615628914e-16],[-7,-217.52081298828125,0.4000000059604645],
[-7,-217.52081298828125,0.4000000059604645],[-7,-232.47918701171875,2.7755575615628914e-16],[-7,-232.47918701171875,0.4000000059604645],
[-7,-242.52081298828125,2.7755575615628914e-16],[-7,-250,2.7755575615628914e-16],[-7,-242.52081298828125,0.4000000059604645],
[-7,-242.52081298828125,0.4000000059604645],[-7,-250,2.7755575615628914e-16],[-7,-250,0.4000000059604645],
[8.5,-241.02081298828125,1.899999976158142],[8.5,-250,1.899999976158142],[7,-242.52081298828125,0.4000000059604645],
[7,-242.52081298828125,0.4000000059604645],[8.5,-250,1.899999976158142],[7,-250,0.4000000059604645],
[7,-250,2.7755575615628914e-16],[7,-242.52081298828125,2.7755575615628914e-16],[7,-250,0.4000000059604645],
[7,-250,0.4000000059604645],[7,-242.52081298828125,2.7755575615628914e-16],[7,-242.52081298828125,0.4000000059604645],
[8.5,-233.97918701171875,1.899999976158142],[8.5,-216.02081298828125,1.899999976158142],[8.5,-233.97918701171875,2.200000047683716],
[8.5,-233.97918701171875,2.200000047683716],[8.5,-216.02081298828125,1.899999976158142],[8.5,-216.02081298828125,2.200000047683716],
[8.5,-236.17918395996094,1],[9.300000190734863,-235.37918090820312,1.7999999523162842],[8.5,-236.17918395996094,2.200000047683716],
[8.5,-236.17918395996094,2.200000047683716],[9.300000190734863,-235.37918090820312,1.7999999523162842],[9.300000190734863,-235.37918090820312,2.200000047683716],
[-8.5,-241.02081298828125,1.899999976158142],[-8.5,-250,1.899999976158142],[-8.5,-241.02081298828125,2.200000047683716],
[-8.5,-241.02081298828125,2.200000047683716],[-8.5,-250,1.899999976158142],[-8.5,-250,2.200000047683716],
[-8.5,-238.82081604003906,1],[-9.300000190734863,-239.62081909179688,1.7999999523162842],[-8.5,-238.82081604003906,2.200000047683716],
[-8.5,-238.82081604003906,2.200000047683716],[-9.300000190734863,-239.62081909179688,1.7999999523162842],[-9.300000190734863,-239.62081909179688,2.200000047683716],
[8.5,-241.02081298828125,2.200000047683716],[8.5,-250,2.200000047683716],[8.5,-241.02081298828125,1.899999976158142],
[8.5,-241.02081298828125,1.899999976158142],[8.5,-250,2.200000047683716],[8.5,-250,1.899999976158142],
[8.5,-238.82081604003906,1],[8.5,-238.82081604003906,2.200000047683716],[9.300000190734863,-239.62081909179688,1.7999999523162842],
[9.300000190734863,-239.62081909179688,1.7999999523162842],[8.5,-238.82081604003906,2.200000047683716],[9.300000190734863,-239.62081909179688,2.200000047683716],
[-8.5,-238.82081604003906,2.200000047683716],[-8.5,-236.17918395996094,2.200000047683716],[-8.5,-238.82081604003906,1],
[-8.5,-238.82081604003906,1],[-8.5,-236.17918395996094,2.200000047683716],[-8.5,-236.17918395996094,1],
[-8.5,-238.82081604003906,1],[-8.5,-236.17918395996094,1],[-8.5,-241.02081298828125,2.7755575615628914e-16],
[-8.5,-241.02081298828125,2.7755575615628914e-16],[-8.5,-236.17918395996094,1],[-8.5,-233.97918701171875,2.7755575615628914e-16],
[-8.5,-233.97918701171875,2.7755575615628914e-16],[-8.5,-236.17918395996094,1],[-8.5,-233.97918701171875,1],
[-8.5,-241.02081298828125,2.7755575615628914e-16],[-8.5,-241.02081298828125,1],[-8.5,-238.82081604003906,1],
[-8.5,-233.97918701171875,2.200000047683716],[-8.5,-216.02081298828125,2.200000047683716],[-8.5,-233.97918701171875,1.899999976158142],
[-8.5,-233.97918701171875,1.899999976158142],[-8.5,-216.02081298828125,2.200000047683716],[-8.5,-216.02081298828125,1.899999976158142],
[-8.5,-236.17918395996094,1],[-8.5,-236.17918395996094,2.200000047683716],[-9.300000190734863,-235.37918090820312,1.7999999523162842],
[-9.300000190734863,-235.37918090820312,1.7999999523162842],[-8.5,-236.17918395996094,2.200000047683716],[-9.300000190734863,-235.37918090820312,2.200000047683716],
[9.300000190734863,-235.37918090820312,1.7999999523162842],[9.300000190734863,-234.77919006347656,1.7999999523162842],[9.300000190734863,-235.37918090820312,2.200000047683716],
[9.300000190734863,-235.37918090820312,2.200000047683716],[9.300000190734863,-234.77919006347656,1.7999999523162842],[9.300000190734863,-234.77919006347656,2.200000047683716],
[9.300000190734863,-235.37918090820312,1.7999999523162842],[8.5,-236.17918395996094,1],[9.300000190734863,-234.77919006347656,1.7999999523162842],
[9.300000190734863,-234.77919006347656,1.7999999523162842],[8.5,-236.17918395996094,1],[8.5,-233.97918701171875,1],
[9.300000190734863,-240.22080993652344,1.7999999523162842],[9.300000190734863,-239.62081909179688,1.7999999523162842],[9.300000190734863,-240.22080993652344,2.200000047683716],
[9.300000190734863,-240.22080993652344,2.200000047683716],[9.300000190734863,-239.62081909179688,1.7999999523162842],[9.300000190734863,-239.62081909179688,2.200000047683716],
[9.300000190734863,-240.22080993652344,1.7999999523162842],[8.5,-241.02081298828125,1],[9.300000190734863,-239.62081909179688,1.7999999523162842],
[9.300000190734863,-239.62081909179688,1.7999999523162842],[8.5,-241.02081298828125,1],[8.5,-238.82081604003906,1],
[-8.5,-241.02081298828125,1.899999976158142],[-8.5,-241.02081298828125,1],[-7,-242.52081298828125,0.4000000059604645],
[-7,-242.52081298828125,0.4000000059604645],[-8.5,-241.02081298828125,1],[-8.5,-241.02081298828125,2.7755575615628914e-16],
[-7,-242.52081298828125,0.4000000059604645],[-8.5,-241.02081298828125,2.7755575615628914e-16],[-7,-242.52081298828125,2.7755575615628914e-16],
[-8.5,-241.02081298828125,2.200000047683716],[-9.300000190734863,-240.22080993652344,2.200000047683716],[-8.5,-241.02081298828125,1.899999976158142],
[-8.5,-241.02081298828125,1.899999976158142],[-9.300000190734863,-240.22080993652344,2.200000047683716],[-9.300000190734863,-240.22080993652344,1.7999999523162842],
[-8.5,-241.02081298828125,1.899999976158142],[-9.300000190734863,-240.22080993652344,1.7999999523162842],[-8.5,-241.02081298828125,1],
[-9.300000190734863,-239.62081909179688,1.7999999523162842],[-9.300000190734863,-240.22080993652344,1.7999999523162842],[-9.300000190734863,-239.62081909179688,2.200000047683716],
[-9.300000190734863,-239.62081909179688,2.200000047683716],[-9.300000190734863,-240.22080993652344,1.7999999523162842],[-9.300000190734863,-240.22080993652344,2.200000047683716],
[-8.5,-238.82081604003906,1],[-8.5,-241.02081298828125,1],[-9.300000190734863,-239.62081909179688,1.7999999523162842],
[-9.300000190734863,-239.62081909179688,1.7999999523162842],[-8.5,-241.02081298828125,1],[-9.300000190734863,-240.22080993652344,1.7999999523162842],
[-9.300000190734863,-234.77919006347656,1.7999999523162842],[-9.300000190734863,-235.37918090820312,1.7999999523162842],[-9.300000190734863,-234.77919006347656,2.200000047683716],
[-9.300000190734863,-234.77919006347656,2.200000047683716],[-9.300000190734863,-235.37918090820312,1.7999999523162842],[-9.300000190734863,-235.37918090820312,2.200000047683716],
[-8.5,-233.97918701171875,1],[-8.5,-236.17918395996094,1],[-9.300000190734863,-234.77919006347656,1.7999999523162842],
[-9.300000190734863,-234.77919006347656,1.7999999523162842],[-8.5,-236.17918395996094,1],[-9.300000190734863,-235.37918090820312,1.7999999523162842],
[-2.8994948863983154,7,2.7755575615628914e-16],[-7,2.8994948863983154,2.7755575615628914e-16],[-2.8994948863983154,7,0.4000000059604645],
[-2.8994948863983154,7,0.4000000059604645],[-7,2.8994948863983154,2.7755575615628914e-16],[-7,2.8994948863983154,0.4000000059604645],
[2.8994948863983154,7,2.7755575615628914e-16],[-2.8994948863983154,7,2.7755575615628914e-16],[2.8994948863983154,7,0.4000000059604645],
[2.8994948863983154,7,0.4000000059604645],[-2.8994948863983154,7,2.7755575615628914e-16],[-2.8994948863983154,7,0.4000000059604645],
[7,2.8994948863983154,2.7755575615628914e-16],[2.8994948863983154,7,2.7755575615628914e-16],[7,2.8994948863983154,0.4000000059604645],
[7,2.8994948863983154,0.4000000059604645],[2.8994948863983154,7,2.7755575615628914e-16],[2.8994948863983154,7,0.4000000059604645],
[7,-7.479184627532959,2.7755575615628914e-16],[7,2.8994948863983154,2.7755575615628914e-16],[7,-7.479184627532959,0.4000000059604645],
[7,-7.479184627532959,0.4000000059604645],[7,2.8994948863983154,2.7755575615628914e-16],[7,2.8994948863983154,0.4000000059604645],
[7,-32.479183197021484,2.7755575615628914e-16],[7,-17.520814895629883,2.7755575615628914e-16],[7,-32.479183197021484,0.4000000059604645],
[7,-32.479183197021484,0.4000000059604645],[7,-17.520814895629883,2.7755575615628914e-16],[7,-17.520814895629883,0.4000000059604645],
[8.5,-33.979183197021484,1.899999976158142],[8.5,-33.979183197021484,1],[7,-32.479183197021484,0.4000000059604645],
[7,-32.479183197021484,0.4000000059604645],[8.5,-33.979183197021484,1],[8.5,-33.979183197021484,2.7755575615628914e-16],
[7,-32.479183197021484,0.4000000059604645],[8.5,-33.979183197021484,2.7755575615628914e-16],[7,-32.479183197021484,2.7755575615628914e-16],
[8.5,-33.979183197021484,2.200000047683716],[9.300000190734863,-34.7791862487793,2.200000047683716],[8.5,-33.979183197021484,1.899999976158142],
[8.5,-33.979183197021484,1.899999976158142],[9.300000190734863,-34.7791862487793,2.200000047683716],[9.300000190734863,-34.7791862487793,1.7999999523162842],
[8.5,-33.979183197021484,1.899999976158142],[9.300000190734863,-34.7791862487793,1.7999999523162842],[8.5,-33.979183197021484,1],
[7,-57.479183197021484,2.7755575615628914e-16],[7,-42.520816802978516,2.7755575615628914e-16],[7,-57.479183197021484,0.4000000059604645],
[7,-57.479183197021484,0.4000000059604645],[7,-42.520816802978516,2.7755575615628914e-16],[7,-42.520816802978516,0.4000000059604645],
[8.5,-58.979183197021484,1.899999976158142],[8.5,-58.979183197021484,1],[7,-57.479183197021484,0.4000000059604645],
[7,-57.479183197021484,0.4000000059604645],[8.5,-58.979183197021484,1],[8.5,-58.979183197021484,2.7755575615628914e-16],
[7,-57.479183197021484,0.4000000059604645],[8.5,-58.979183197021484,2.7755575615628914e-16],[7,-57.479183197021484,2.7755575615628914e-16],
[8.5,-58.979183197021484,2.200000047683716],[9.300000190734863,-59.7791862487793,2.200000047683716],[8.5,-58.979183197021484,1.899999976158142],
[8.5,-58.979183197021484,1.899999976158142],[9.300000190734863,-59.7791862487793,2.200000047683716],[9.300000190734863,-59.7791862487793,1.7999999523162842],
[8.5,-58.979183197021484,1.899999976158142],[9.300000190734863,-59.7791862487793,1.7999999523162842],[8.5,-58.979183197021484,1],
[7,-82.47918701171875,2.7755575615628914e-16],[7,-67.52081298828125,2.7755575615628914e-16],[7,-82.47918701171875,0.4000000059604645],
[7,-82.47918701171875,0.4000000059604645],[7,-67.52081298828125,2.7755575615628914e-16],[7,-67.52081298828125,0.4000000059604645],
[8.5,-83.97918701171875,1.899999976158142],[8.5,-83.97918701171875,1],[7,-82.47918701171875,0.4000000059604645],
[7,-82.47918701171875,0.4000000059604645],[8.5,-83.97918701171875,1],[8.5,-83.97918701171875,2.7755575615628914e-16],
[7,-82.47918701171875,0.4000000059604645],[8.5,-83.97918701171875,2.7755575615628914e-16],[7,-82.47918701171875,2.7755575615628914e-16],
[8.5,-83.97918701171875,2.200000047683716],[9.300000190734863,-84.77918243408203,2.200000047683716],[8.5,-83.97918701171875,1.899999976158142],
[8.5,-83.97918701171875,1.899999976158142],[9.300000190734863,-84.77918243408203,2.200000047683716],[9.300000190734863,-84.77918243408203,1.7999999523162842],
[8.5,-83.97918701171875,1.899999976158142],[9.300000190734863,-84.77918243408203,1.7999999523162842],[8.5,-83.97918701171875,1],
[7,-107.47918701171875,2.7755575615628914e-16],[7,-92.52081298828125,2.7755575615628914e-16],[7,-107.47918701171875,0.4000000059604645],
[7,-107.47918701171875,0.4000000059604645],[7,-92.52081298828125,2.7755575615628914e-16],[7,-92.52081298828125,0.4000000059604645],
[8.5,-108.97918701171875,1.899999976158142],[8.5,-108.97918701171875,1],[7,-107.47918701171875,0.4000000059604645],
[7,-107.47918701171875,0.4000000059604645],[8.5,-108.97918701171875,1],[8.5,-108.97918701171875,2.7755575615628914e-16],
[7,-107.47918701171875,0.4000000059604645],[8.5,-108.97918701171875,2.7755575615628914e-16],[7,-107.47918701171875,2.7755575615628914e-16],
[8.5,-108.97918701171875,2.200000047683716],[9.300000190734863,-109.77918243408203,2.200000047683716],[8.5,-108.97918701171875,1.899999976158142],
[8.5,-108.97918701171875,1.899999976158142],[9.300000190734863,-109.77918243408203,2.200000047683716],[9.300000190734863,-109.77918243408203,1.7999999523162842],
[8.5,-108.97918701171875,1.899999976158142],[9.300000190734863,-109.77918243408203,1.7999999523162842],[8.5,-108.97918701171875,1],
[7,-132.47918701171875,2.7755575615628914e-16],[7,-117.52081298828125,2.7755575615628914e-16],[7,-132.47918701171875,0.4000000059604645],
[7,-132.47918701171875,0.4000000059604645],[7,-117.52081298828125,2.7755575615628914e-16],[7,-117.52081298828125,0.4000000059604645],
[8.5,-133.97918701171875,1.899999976158142],[8.5,-133.97918701171875,1],[7,-132.47918701171875,0.4000000059604645],
[7,-132.47918701171875,0.4000000059604645],[8.5,-133.97918701171875,1],[8.5,-133.97918701171875,2.7755575615628914e-16],
[7,-132.47918701171875,0.4000000059604645],[8.5,-133.97918701171875,2.7755575615628914e-16],[7,-132.47918701171875,2.7755575615628914e-16],
[8.5,-133.97918701171875,2.200000047683716],[9.300000190734863,-134.77919006347656,2.200000047683716],[8.5,-133.97918701171875,1.899999976158142],
[8.5,-133.97918701171875,1.899999976158142],[9.300000190734863,-134.77919006347656,2.200000047683716],[9.300000190734863,-134.77919006347656,1.7999999523162842],
[8.5,-133.97918701171875,1.899999976158142],[9.300000190734863,-134.77919006347656,1.7999999523162842],[8.5,-133.97918701171875,1],
[7,-157.47918701171875,2.7755575615628914e-16],[7,-142.52081298828125,2.7755575615628914e-16],[7,-157.47918701171875,0.4000000059604645],
[7,-157.47918701171875,0.4000000059604645],[7,-142.52081298828125,2.7755575615628914e-16],[7,-142.52081298828125,0.4000000059604645],
[8.5,-158.97918701171875,1.899999976158142],[8.5,-158.97918701171875,1],[7,-157.47918701171875,0.4000000059604645],
[7,-157.47918701171875,0.4000000059604645],[8.5,-158.97918701171875,1],[8.5,-158.97918701171875,2.7755575615628914e-16],
[7,-157.47918701171875,0.4000000059604645],[8.5,-158.97918701171875,2.7755575615628914e-16],[7,-157.47918701171875,2.7755575615628914e-16],
[8.5,-158.97918701171875,2.200000047683716],[9.300000190734863,-159.77919006347656,2.200000047683716],[8.5,-158.97918701171875,1.899999976158142],
[8.5,-158.97918701171875,1.899999976158142],[9.300000190734863,-159.77919006347656,2.200000047683716],[9.300000190734863,-159.77919006347656,1.7999999523162842],
[8.5,-158.97918701171875,1.899999976158142],[9.300000190734863,-159.77919006347656,1.7999999523162842],[8.5,-158.97918701171875,1],
[7,-182.47918701171875,2.7755575615628914e-16],[7,-167.52081298828125,2.7755575615628914e-16],[7,-182.47918701171875,0.4000000059604645],
[7,-182.47918701171875,0.4000000059604645],[7,-167.52081298828125,2.7755575615628914e-16],[7,-167.52081298828125,0.4000000059604645],
[8.5,-183.97918701171875,1.899999976158142],[8.5,-183.97918701171875,1],[7,-182.47918701171875,0.4000000059604645],
[7,-182.47918701171875,0.4000000059604645],[8.5,-183.97918701171875,1],[8.5,-183.97918701171875,2.7755575615628914e-16],
[7,-182.47918701171875,0.4000000059604645],[8.5,-183.97918701171875,2.7755575615628914e-16],[7,-182.47918701171875,2.7755575615628914e-16],
[8.5,-183.97918701171875,2.200000047683716],[9.300000190734863,-184.77919006347656,2.200000047683716],[8.5,-183.97918701171875,1.899999976158142],
[8.5,-183.97918701171875,1.899999976158142],[9.300000190734863,-184.77919006347656,2.200000047683716],[9.300000190734863,-184.77919006347656,1.7999999523162842],
[8.5,-183.97918701171875,1.899999976158142],[9.300000190734863,-184.77919006347656,1.7999999523162842],[8.5,-183.97918701171875,1],
[7,-207.47918701171875,2.7755575615628914e-16],[7,-192.52081298828125,2.7755575615628914e-16],[7,-207.47918701171875,0.4000000059604645],
[7,-207.47918701171875,0.4000000059604645],[7,-192.52081298828125,2.7755575615628914e-16],[7,-192.52081298828125,0.4000000059604645],
[8.5,-208.97918701171875,1.899999976158142],[8.5,-208.97918701171875,1],[7,-207.47918701171875,0.4000000059604645],
[7,-207.47918701171875,0.4000000059604645],[8.5,-208.97918701171875,1],[8.5,-208.97918701171875,2.7755575615628914e-16],
[7,-207.47918701171875,0.4000000059604645],[8.5,-208.97918701171875,2.7755575615628914e-16],[7,-207.47918701171875,2.7755575615628914e-16],
[8.5,-208.97918701171875,2.200000047683716],[9.300000190734863,-209.77919006347656,2.200000047683716],[8.5,-208.97918701171875,1.899999976158142],
[8.5,-208.97918701171875,1.899999976158142],[9.300000190734863,-209.77919006347656,2.200000047683716],[9.300000190734863,-209.77919006347656,1.7999999523162842],
[8.5,-208.97918701171875,1.899999976158142],[9.300000190734863,-209.77919006347656,1.7999999523162842],[8.5,-208.97918701171875,1],
[7,-232.47918701171875,2.7755575615628914e-16],[7,-217.52081298828125,2.7755575615628914e-16],[7,-232.47918701171875,0.4000000059604645],
[7,-232.47918701171875,0.4000000059604645],[7,-217.52081298828125,2.7755575615628914e-16],[7,-217.52081298828125,0.4000000059604645],
[9.300000190734863,-240.22080993652344,1.7999999523162842],[8.5,-241.02081298828125,1.899999976158142],[8.5,-241.02081298828125,1],
[8.5,-241.02081298828125,1],[8.5,-241.02081298828125,1.899999976158142],[7,-242.52081298828125,0.4000000059604645],
[8.5,-241.02081298828125,1],[7,-242.52081298828125,0.4000000059604645],[8.5,-241.02081298828125,2.7755575615628914e-16],
[8.5,-241.02081298828125,2.7755575615628914e-16],[7,-242.52081298828125,0.4000000059604645],[7,-242.52081298828125,2.7755575615628914e-16],
[9.300000190734863,-240.22080993652344,1.7999999523162842],[9.300000190734863,-240.22080993652344,2.200000047683716],[8.5,-241.02081298828125,1.899999976158142],
[8.5,-241.02081298828125,1.899999976158142],[9.300000190734863,-240.22080993652344,2.200000047683716],[8.5,-241.02081298828125,2.200000047683716],
[0,0,-9.048971124664316e-34],[-0.5,3.469446951953614e-17,-9.048971124664316e-34],[0,0.5,-9.048971124664316e-34],
[0,0.5,-9.048971124664316e-34],[-0.5,3.469446951953614e-17,-9.048971124664316e-34],[-2.8994948863983154,7,2.7755575615628914e-16],
[0,0.5,-9.048971124664316e-34],[-2.8994948863983154,7,2.7755575615628914e-16],[2.8994948863983154,7,2.7755575615628914e-16],
[-0.5,3.469446951953614e-17,-9.048971124664316e-34],[-0.4993147552013397,-0.02616797760128975,2.7755575615628914e-16],[-2.8994948863983154,7,2.7755575615628914e-16],
[-2.8994948863983154,7,2.7755575615628914e-16],[-0.4993147552013397,-0.02616797760128975,2.7755575615628914e-16],[-0.4972609579563141,-0.05226423218846321,2.7755575615628914e-16],
[-2.8994948863983154,7,2.7755575615628914e-16],[-0.4972609579563141,-0.05226423218846321,2.7755575615628914e-16],[-7,-57.479183197021484,2.7755575615628914e-16],
[-7,-57.479183197021484,2.7755575615628914e-16],[-0.4972609579563141,-0.05226423218846321,2.7755575615628914e-16],[-0.4938441812992096,-0.07821723073720932,2.7755575615628914e-16],
[-7,-57.479183197021484,2.7755575615628914e-16],[-0.4938441812992096,-0.07821723073720932,2.7755575615628914e-16],[-7,-67.52081298828125,2.7755575615628914e-16],
[-7,-67.52081298828125,2.7755575615628914e-16],[-0.4938441812992096,-0.07821723073720932,2.7755575615628914e-16],[-0.48907381296157837,-0.10395584255456924,2.7755575615628914e-16],
[-7,-67.52081298828125,2.7755575615628914e-16],[-0.48907381296157837,-0.10395584255456924,2.7755575615628914e-16],[-7,-82.47918701171875,2.7755575615628914e-16],
[-7,-82.47918701171875,2.7755575615628914e-16],[-0.48907381296157837,-0.10395584255456924,2.7755575615628914e-16],[-0.4829629063606262,-0.129409521818161,2.7755575615628914e-16],
[-7,-82.47918701171875,2.7755575615628914e-16],[-0.4829629063606262,-0.129409521818161,2.7755575615628914e-16],[-0.4755282700061798,-0.15450850129127502,2.7755575615628914e-16],
[-0.4755282700061798,-0.15450850129127502,2.7755575615628914e-16],[-0.46679019927978516,-0.1791839748620987,2.7755575615628914e-16],[-7,-82.47918701171875,2.7755575615628914e-16],
[-7,-82.47918701171875,2.7755575615628914e-16],[-0.46679019927978516,-0.1791839748620987,2.7755575615628914e-16],[-0.45677271485328674,-0.20336832106113434,2.7755575615628914e-16],
[-7,-82.47918701171875,2.7755575615628914e-16],[-0.45677271485328674,-0.20336832106113434,2.7755575615628914e-16],[-0.44550326466560364,-0.22699524462223053,2.7755575615628914e-16],
[-7,-82.47918701171875,2.7755575615628914e-16],[-0.44550326466560364,-0.22699524462223053,2.7755575615628914e-16],[-7,-92.52081298828125,2.7755575615628914e-16],
[-7,-92.52081298828125,2.7755575615628914e-16],[-0.44550326466560364,-0.22699524462223053,2.7755575615628914e-16],[-0.4330126941204071,-0.25,2.7755575615628914e-16],
[-7,-92.52081298828125,2.7755575615628914e-16],[-0.4330126941204071,-0.25,2.7755575615628914e-16],[-0.419335275888443,-0.2723195254802704,2.7755575615628914e-16],
[-0.419335275888443,-0.2723195254802704,2.7755575615628914e-16],[-0.404508501291275,-0.29389262199401855,2.7755575615628914e-16],[-7,-92.52081298828125,2.7755575615628914e-16],
[-7,-92.52081298828125,2.7755575615628914e-16],[-0.404508501291275,-0.29389262199401855,2.7755575615628914e-16],[-0.3885729908943176,-0.3146601915359497,2.7755575615628914e-16],
[-7,-92.52081298828125,2.7755575615628914e-16],[-0.3885729908943176,-0.3146601915359497,2.7755575615628914e-16],[-0.3715724050998688,-0.33456531167030334,2.7755575615628914e-16],
[-0.3715724050998688,-0.33456531167030334,2.7755575615628914e-16],[-0.3535533845424652,-0.3535533845424652,2.7755575615628914e-16],[-7,-92.52081298828125,2.7755575615628914e-16],
[-7,-92.52081298828125,2.7755575615628914e-16],[-0.3535533845424652,-0.3535533845424652,2.7755575615628914e-16],[-0.33456531167030334,-0.3715724050998688,2.7755575615628914e-16],
[-7,-92.52081298828125,2.7755575615628914e-16],[-0.33456531167030334,-0.3715724050998688,2.7755575615628914e-16],[-0.3146601915359497,-0.3885729908943176,2.7755575615628914e-16],
[-0.3146601915359497,-0.3885729908943176,2.7755575615628914e-16],[-0.29389262199401855,-0.404508501291275,2.7755575615628914e-16],[-7,-92.52081298828125,2.7755575615628914e-16],
[-7,-92.52081298828125,2.7755575615628914e-16],[-0.29389262199401855,-0.404508501291275,2.7755575615628914e-16],[-0.2723195254802704,-0.419335275888443,2.7755575615628914e-16],
[-7,-92.52081298828125,2.7755575615628914e-16],[-0.2723195254802704,-0.419335275888443,2.7755575615628914e-16],[-0.25,-0.4330126941204071,2.7755575615628914e-16],
[-0.25,-0.4330126941204071,2.7755575615628914e-16],[-0.22699524462223053,-0.44550326466560364,2.7755575615628914e-16],[-7,-92.52081298828125,2.7755575615628914e-16],
[-7,-92.52081298828125,2.7755575615628914e-16],[-0.22699524462223053,-0.44550326466560364,2.7755575615628914e-16],[-7,-107.47918701171875,2.7755575615628914e-16],
[-7,-107.47918701171875,2.7755575615628914e-16],[-0.22699524462223053,-0.44550326466560364,2.7755575615628914e-16],[-0.20336832106113434,-0.45677271485328674,2.7755575615628914e-16],
[-7,-107.47918701171875,2.7755575615628914e-16],[-0.20336832106113434,-0.45677271485328674,2.7755575615628914e-16],[-0.1791839748620987,-0.46679019927978516,2.7755575615628914e-16],
[-0.1791839748620987,-0.46679019927978516,2.7755575615628914e-16],[-0.15450850129127502,-0.4755282700061798,2.7755575615628914e-16],[-7,-107.47918701171875,2.7755575615628914e-16],
[-7,-107.47918701171875,2.7755575615628914e-16],[-0.15450850129127502,-0.4755282700061798,2.7755575615628914e-16],[-0.129409521818161,-0.4829629063606262,2.7755575615628914e-16],
[-7,-107.47918701171875,2.7755575615628914e-16],[-0.129409521818161,-0.4829629063606262,2.7755575615628914e-16],[-0.10395584255456924,-0.48907381296157837,2.7755575615628914e-16],
[-0.10395584255456924,-0.48907381296157837,2.7755575615628914e-16],[-0.07821723073720932,-0.4938441812992096,2.7755575615628914e-16],[-7,-107.47918701171875,2.7755575615628914e-16],
[-7,-107.47918701171875,2.7755575615628914e-16],[-0.07821723073720932,-0.4938441812992096,2.7755575615628914e-16],[-0.05226423218846321,-0.4972609579563141,2.7755575615628914e-16],
[-7,-107.47918701171875,2.7755575615628914e-16],[-0.05226423218846321,-0.4972609579563141,2.7755575615628914e-16],[-0.02616797760128975,-0.4993147552013397,2.7755575615628914e-16],
[-0.02616797760128975,-0.4993147552013397,2.7755575615628914e-16],[0,-0.5,-9.048971124664316e-34],[-7,-107.47918701171875,2.7755575615628914e-16],
[-7,-107.47918701171875,2.7755575615628914e-16],[0,-0.5,-9.048971124664316e-34],[7,-107.47918701171875,2.7755575615628914e-16],
[-7,-107.47918701171875,2.7755575615628914e-16],[7,-107.47918701171875,2.7755575615628914e-16],[-7,-117.52081298828125,2.7755575615628914e-16],
[-7,-117.52081298828125,2.7755575615628914e-16],[7,-107.47918701171875,2.7755575615628914e-16],[7,-117.52081298828125,2.7755575615628914e-16],
[-7,-117.52081298828125,2.7755575615628914e-16],[7,-117.52081298828125,2.7755575615628914e-16],[-7,-132.47918701171875,2.7755575615628914e-16],
[-7,-132.47918701171875,2.7755575615628914e-16],[7,-117.52081298828125,2.7755575615628914e-16],[7,-132.47918701171875,2.7755575615628914e-16],
[-7,-132.47918701171875,2.7755575615628914e-16],[7,-132.47918701171875,2.7755575615628914e-16],[-7,-142.52081298828125,2.7755575615628914e-16],
[-7,-142.52081298828125,2.7755575615628914e-16],[7,-132.47918701171875,2.7755575615628914e-16],[7,-142.52081298828125,2.7755575615628914e-16],
[-7,-142.52081298828125,2.7755575615628914e-16],[7,-142.52081298828125,2.7755575615628914e-16],[-7,-157.47918701171875,2.7755575615628914e-16],
[-7,-157.47918701171875,2.7755575615628914e-16],[7,-142.52081298828125,2.7755575615628914e-16],[7,-157.47918701171875,2.7755575615628914e-16],
[-7,-157.47918701171875,2.7755575615628914e-16],[7,-157.47918701171875,2.7755575615628914e-16],[-7,-167.52081298828125,2.7755575615628914e-16],
[-7,-167.52081298828125,2.7755575615628914e-16],[7,-157.47918701171875,2.7755575615628914e-16],[7,-167.52081298828125,2.7755575615628914e-16],
[-7,-167.52081298828125,2.7755575615628914e-16],[7,-167.52081298828125,2.7755575615628914e-16],[-7,-182.47918701171875,2.7755575615628914e-16],
[-7,-182.47918701171875,2.7755575615628914e-16],[7,-167.52081298828125,2.7755575615628914e-16],[7,-182.47918701171875,2.7755575615628914e-16],
[-7,-182.47918701171875,2.7755575615628914e-16],[7,-182.47918701171875,2.7755575615628914e-16],[-7,-192.52081298828125,2.7755575615628914e-16],
[-7,-192.52081298828125,2.7755575615628914e-16],[7,-182.47918701171875,2.7755575615628914e-16],[7,-192.52081298828125,2.7755575615628914e-16],
[-7,-192.52081298828125,2.7755575615628914e-16],[7,-192.52081298828125,2.7755575615628914e-16],[-7,-207.47918701171875,2.7755575615628914e-16],
[-7,-207.47918701171875,2.7755575615628914e-16],[7,-192.52081298828125,2.7755575615628914e-16],[7,-207.47918701171875,2.7755575615628914e-16],
[-7,-207.47918701171875,2.7755575615628914e-16],[7,-207.47918701171875,2.7755575615628914e-16],[-7,-217.52081298828125,2.7755575615628914e-16],
[-7,-217.52081298828125,2.7755575615628914e-16],[7,-207.47918701171875,2.7755575615628914e-16],[7,-217.52081298828125,2.7755575615628914e-16],
[-7,-217.52081298828125,2.7755575615628914e-16],[7,-217.52081298828125,2.7755575615628914e-16],[-7,-232.47918701171875,2.7755575615628914e-16],
[-7,-232.47918701171875,2.7755575615628914e-16],[7,-217.52081298828125,2.7755575615628914e-16],[7,-232.47918701171875,2.7755575615628914e-16],
[-7,-232.47918701171875,2.7755575615628914e-16],[7,-232.47918701171875,2.7755575615628914e-16],[-7,-242.52081298828125,2.7755575615628914e-16],
[-7,-242.52081298828125,2.7755575615628914e-16],[7,-232.47918701171875,2.7755575615628914e-16],[7,-242.52081298828125,2.7755575615628914e-16],
[-7,-242.52081298828125,2.7755575615628914e-16],[7,-242.52081298828125,2.7755575615628914e-16],[-7,-250,2.7755575615628914e-16],
[-7,-250,2.7755575615628914e-16],[7,-242.52081298828125,2.7755575615628914e-16],[7,-250,2.7755575615628914e-16],
[0,0,-9.048971124664316e-34],[0.5,-3.469446951953614e-17,-9.048971124664316e-34],[0,-0.5,-9.048971124664316e-34],
[0,-0.5,-9.048971124664316e-34],[0.5,-3.469446951953614e-17,-9.048971124664316e-34],[7,-92.52081298828125,2.7755575615628914e-16],
[0,-0.5,-9.048971124664316e-34],[7,-92.52081298828125,2.7755575615628914e-16],[7,-107.47918701171875,2.7755575615628914e-16],
[0.4993147552013397,0.02616797760128975,2.7755575615628914e-16],[2.8994948863983154,7,2.7755575615628914e-16],[0.5,-3.469446951953614e-17,-9.048971124664316e-34],
[0.5,-3.469446951953614e-17,-9.048971124664316e-34],[2.8994948863983154,7,2.7755575615628914e-16],[7,-57.479183197021484,2.7755575615628914e-16],
[0.5,-3.469446951953614e-17,-9.048971124664316e-34],[7,-57.479183197021484,2.7755575615628914e-16],[7,-67.52081298828125,2.7755575615628914e-16],
[7,-67.52081298828125,2.7755575615628914e-16],[7,-57.479183197021484,2.7755575615628914e-16],[8.5,-66.02081298828125,2.7755575615628914e-16],
[8.5,-66.02081298828125,2.7755575615628914e-16],[7,-57.479183197021484,2.7755575615628914e-16],[8.5,-58.979183197021484,2.7755575615628914e-16],
[0.4993147552013397,0.02616797760128975,2.7755575615628914e-16],[0.4972609579563141,0.05226423218846321,2.7755575615628914e-16],[2.8994948863983154,7,2.7755575615628914e-16],
[2.8994948863983154,7,2.7755575615628914e-16],[0.4972609579563141,0.05226423218846321,2.7755575615628914e-16],[0.4938441812992096,0.07821723073720932,2.7755575615628914e-16],
[2.8994948863983154,7,2.7755575615628914e-16],[0.4938441812992096,0.07821723073720932,2.7755575615628914e-16],[0.48907381296157837,0.10395584255456924,2.7755575615628914e-16],
[0.48907381296157837,0.10395584255456924,2.7755575615628914e-16],[0.4829629063606262,0.129409521818161,2.7755575615628914e-16],[2.8994948863983154,7,2.7755575615628914e-16],
[2.8994948863983154,7,2.7755575615628914e-16],[0.4829629063606262,0.129409521818161,2.7755575615628914e-16],[0.4755282700061798,0.15450850129127502,2.7755575615628914e-16],
[2.8994948863983154,7,2.7755575615628914e-16],[0.4755282700061798,0.15450850129127502,2.7755575615628914e-16],[0.46679019927978516,0.1791839748620987,2.7755575615628914e-16],
[0.46679019927978516,0.1791839748620987,2.7755575615628914e-16],[0.45677271485328674,0.20336832106113434,2.7755575615628914e-16],[2.8994948863983154,7,2.7755575615628914e-16],
[2.8994948863983154,7,2.7755575615628914e-16],[0.45677271485328674,0.20336832106113434,2.7755575615628914e-16],[0.44550326466560364,0.22699524462223053,2.7755575615628914e-16],
[2.8994948863983154,7,2.7755575615628914e-16],[0.44550326466560364,0.22699524462223053,2.7755575615628914e-16],[0.4330126941204071,0.25,2.7755575615628914e-16],
[0.4330126941204071,0.25,2.7755575615628914e-16],[0.419335275888443,0.2723195254802704,2.7755575615628914e-16],[2.8994948863983154,7,2.7755575615628914e-16],
[2.8994948863983154,7,2.7755575615628914e-16],[0.419335275888443,0.2723195254802704,2.7755575615628914e-16],[0.404508501291275,0.29389262199401855,2.7755575615628914e-16],
[2.8994948863983154,7,2.7755575615628914e-16],[0.404508501291275,0.29389262199401855,2.7755575615628914e-16],[0.3885729908943176,0.3146601915359497,2.7755575615628914e-16],
[0.3885729908943176,0.3146601915359497,2.7755575615628914e-16],[0.3715724050998688,0.33456531167030334,2.7755575615628914e-16],[2.8994948863983154,7,2.7755575615628914e-16],
[2.8994948863983154,7,2.7755575615628914e-16],[0.3715724050998688,0.33456531167030334,2.7755575615628914e-16],[0.3535533845424652,0.3535533845424652,2.7755575615628914e-16],
[2.8994948863983154,7,2.7755575615628914e-16],[0.3535533845424652,0.3535533845424652,2.7755575615628914e-16],[0.33456531167030334,0.3715724050998688,2.7755575615628914e-16],
[0.33456531167030334,0.3715724050998688,2.7755575615628914e-16],[0.3146601915359497,0.3885729908943176,2.7755575615628914e-16],[2.8994948863983154,7,2.7755575615628914e-16],
[2.8994948863983154,7,2.7755575615628914e-16],[0.3146601915359497,0.3885729908943176,2.7755575615628914e-16],[0.29389262199401855,0.404508501291275,2.7755575615628914e-16],
[2.8994948863983154,7,2.7755575615628914e-16],[0.29389262199401855,0.404508501291275,2.7755575615628914e-16],[0.2723195254802704,0.419335275888443,2.7755575615628914e-16],
[0.2723195254802704,0.419335275888443,2.7755575615628914e-16],[0.25,0.4330126941204071,2.7755575615628914e-16],[2.8994948863983154,7,2.7755575615628914e-16],
[2.8994948863983154,7,2.7755575615628914e-16],[0.25,0.4330126941204071,2.7755575615628914e-16],[0.22699524462223053,0.44550326466560364,2.7755575615628914e-16],
[2.8994948863983154,7,2.7755575615628914e-16],[0.22699524462223053,0.44550326466560364,2.7755575615628914e-16],[0.20336832106113434,0.45677271485328674,2.7755575615628914e-16],
[0.20336832106113434,0.45677271485328674,2.7755575615628914e-16],[0.1791839748620987,0.46679019927978516,2.7755575615628914e-16],[2.8994948863983154,7,2.7755575615628914e-16],
[2.8994948863983154,7,2.7755575615628914e-16],[0.1791839748620987,0.46679019927978516,2.7755575615628914e-16],[0.15450850129127502,0.4755282700061798,2.7755575615628914e-16],
[2.8994948863983154,7,2.7755575615628914e-16],[0.15450850129127502,0.4755282700061798,2.7755575615628914e-16],[0.129409521818161,0.4829629063606262,2.7755575615628914e-16],
[0.129409521818161,0.4829629063606262,2.7755575615628914e-16],[0.10395584255456924,0.48907381296157837,2.7755575615628914e-16],[2.8994948863983154,7,2.7755575615628914e-16],
[2.8994948863983154,7,2.7755575615628914e-16],[0.10395584255456924,0.48907381296157837,2.7755575615628914e-16],[0.07821723073720932,0.4938441812992096,2.7755575615628914e-16],
[2.8994948863983154,7,2.7755575615628914e-16],[0.07821723073720932,0.4938441812992096,2.7755575615628914e-16],[0.05226423218846321,0.4972609579563141,2.7755575615628914e-16],
[0.05226423218846321,0.4972609579563141,2.7755575615628914e-16],[0.02616797760128975,0.4993147552013397,2.7755575615628914e-16],[2.8994948863983154,7,2.7755575615628914e-16],
[2.8994948863983154,7,2.7755575615628914e-16],[0.02616797760128975,0.4993147552013397,2.7755575615628914e-16],[0,0.5,-9.048971124664316e-34],
[-7,2.8994948863983154,2.7755575615628914e-16],[-2.8994948863983154,7,2.7755575615628914e-16],[-7,-7.479184627532959,2.7755575615628914e-16],
[-7,-7.479184627532959,2.7755575615628914e-16],[-2.8994948863983154,7,2.7755575615628914e-16],[-7,-17.520814895629883,2.7755575615628914e-16],
[-7,-7.479184627532959,2.7755575615628914e-16],[-7,-17.520814895629883,2.7755575615628914e-16],[-8.5,-16.020814895629883,2.7755575615628914e-16],
[7,2.8994948863983154,2.7755575615628914e-16],[7,-7.479184627532959,2.7755575615628914e-16],[2.8994948863983154,7,2.7755575615628914e-16],
[2.8994948863983154,7,2.7755575615628914e-16],[7,-7.479184627532959,2.7755575615628914e-16],[7,-17.520814895629883,2.7755575615628914e-16],
[2.8994948863983154,7,2.7755575615628914e-16],[7,-17.520814895629883,2.7755575615628914e-16],[7,-32.479183197021484,2.7755575615628914e-16],
[8.5,-8.979185104370117,2.7755575615628914e-16],[8.5,-16.020814895629883,2.7755575615628914e-16],[7,-7.479184627532959,2.7755575615628914e-16],
[7,-7.479184627532959,2.7755575615628914e-16],[8.5,-16.020814895629883,2.7755575615628914e-16],[7,-17.520814895629883,2.7755575615628914e-16],
[8.5,-33.979183197021484,2.7755575615628914e-16],[8.5,-41.020816802978516,2.7755575615628914e-16],[7,-32.479183197021484,2.7755575615628914e-16],
[7,-32.479183197021484,2.7755575615628914e-16],[8.5,-41.020816802978516,2.7755575615628914e-16],[7,-42.520816802978516,2.7755575615628914e-16],
[7,-32.479183197021484,2.7755575615628914e-16],[7,-42.520816802978516,2.7755575615628914e-16],[2.8994948863983154,7,2.7755575615628914e-16],
[2.8994948863983154,7,2.7755575615628914e-16],[7,-42.520816802978516,2.7755575615628914e-16],[7,-57.479183197021484,2.7755575615628914e-16],
[7,-67.52081298828125,2.7755575615628914e-16],[7,-82.47918701171875,2.7755575615628914e-16],[0.5,-3.469446951953614e-17,-9.048971124664316e-34],
[0.5,-3.469446951953614e-17,-9.048971124664316e-34],[7,-82.47918701171875,2.7755575615628914e-16],[7,-92.52081298828125,2.7755575615628914e-16],
[8.5,-83.97918701171875,2.7755575615628914e-16],[8.5,-91.02081298828125,2.7755575615628914e-16],[7,-82.47918701171875,2.7755575615628914e-16],
[7,-82.47918701171875,2.7755575615628914e-16],[8.5,-91.02081298828125,2.7755575615628914e-16],[7,-92.52081298828125,2.7755575615628914e-16],
[8.5,-108.97918701171875,2.7755575615628914e-16],[8.5,-116.02081298828125,2.7755575615628914e-16],[7,-107.47918701171875,2.7755575615628914e-16],
[7,-107.47918701171875,2.7755575615628914e-16],[8.5,-116.02081298828125,2.7755575615628914e-16],[7,-117.52081298828125,2.7755575615628914e-16],
[8.5,-133.97918701171875,2.7755575615628914e-16],[8.5,-141.02081298828125,2.7755575615628914e-16],[7,-132.47918701171875,2.7755575615628914e-16],
[7,-132.47918701171875,2.7755575615628914e-16],[8.5,-141.02081298828125,2.7755575615628914e-16],[7,-142.52081298828125,2.7755575615628914e-16],
[8.5,-158.97918701171875,2.7755575615628914e-16],[8.5,-166.02081298828125,2.7755575615628914e-16],[7,-157.47918701171875,2.7755575615628914e-16],
[7,-157.47918701171875,2.7755575615628914e-16],[8.5,-166.02081298828125,2.7755575615628914e-16],[7,-167.52081298828125,2.7755575615628914e-16],
[8.5,-183.97918701171875,2.7755575615628914e-16],[8.5,-191.02081298828125,2.7755575615628914e-16],[7,-182.47918701171875,2.7755575615628914e-16],
[7,-182.47918701171875,2.7755575615628914e-16],[8.5,-191.02081298828125,2.7755575615628914e-16],[7,-192.52081298828125,2.7755575615628914e-16],
[8.5,-208.97918701171875,2.7755575615628914e-16],[8.5,-216.02081298828125,2.7755575615628914e-16],[7,-207.47918701171875,2.7755575615628914e-16],
[7,-207.47918701171875,2.7755575615628914e-16],[8.5,-216.02081298828125,2.7755575615628914e-16],[7,-217.52081298828125,2.7755575615628914e-16],
[8.5,-233.97918701171875,2.7755575615628914e-16],[8.5,-241.02081298828125,2.7755575615628914e-16],[7,-232.47918701171875,2.7755575615628914e-16],
[7,-232.47918701171875,2.7755575615628914e-16],[8.5,-241.02081298828125,2.7755575615628914e-16],[7,-242.52081298828125,2.7755575615628914e-16],
[-7,-242.52081298828125,2.7755575615628914e-16],[-8.5,-241.02081298828125,2.7755575615628914e-16],[-7,-232.47918701171875,2.7755575615628914e-16],
[-7,-232.47918701171875,2.7755575615628914e-16],[-8.5,-241.02081298828125,2.7755575615628914e-16],[-8.5,-233.97918701171875,2.7755575615628914e-16],
[-7,-217.52081298828125,2.7755575615628914e-16],[-8.5,-216.02081298828125,2.7755575615628914e-16],[-7,-207.47918701171875,2.7755575615628914e-16],
[-7,-207.47918701171875,2.7755575615628914e-16],[-8.5,-216.02081298828125,2.7755575615628914e-16],[-8.5,-208.97918701171875,2.7755575615628914e-16],
[-7,-192.52081298828125,2.7755575615628914e-16],[-8.5,-191.02081298828125,2.7755575615628914e-16],[-7,-182.47918701171875,2.7755575615628914e-16],
[-7,-182.47918701171875,2.7755575615628914e-16],[-8.5,-191.02081298828125,2.7755575615628914e-16],[-8.5,-183.97918701171875,2.7755575615628914e-16],
[-7,-167.52081298828125,2.7755575615628914e-16],[-8.5,-166.02081298828125,2.7755575615628914e-16],[-7,-157.47918701171875,2.7755575615628914e-16],
[-7,-157.47918701171875,2.7755575615628914e-16],[-8.5,-166.02081298828125,2.7755575615628914e-16],[-8.5,-158.97918701171875,2.7755575615628914e-16],
[-7,-142.52081298828125,2.7755575615628914e-16],[-8.5,-141.02081298828125,2.7755575615628914e-16],[-7,-132.47918701171875,2.7755575615628914e-16],
[-7,-132.47918701171875,2.7755575615628914e-16],[-8.5,-141.02081298828125,2.7755575615628914e-16],[-8.5,-133.97918701171875,2.7755575615628914e-16],
[-7,-117.52081298828125,2.7755575615628914e-16],[-8.5,-116.02081298828125,2.7755575615628914e-16],[-7,-107.47918701171875,2.7755575615628914e-16],
[-7,-107.47918701171875,2.7755575615628914e-16],[-8.5,-116.02081298828125,2.7755575615628914e-16],[-8.5,-108.97918701171875,2.7755575615628914e-16],
[-7,-92.52081298828125,2.7755575615628914e-16],[-8.5,-91.02081298828125,2.7755575615628914e-16],[-7,-82.47918701171875,2.7755575615628914e-16],
[-7,-82.47918701171875,2.7755575615628914e-16],[-8.5,-91.02081298828125,2.7755575615628914e-16],[-8.5,-83.97918701171875,2.7755575615628914e-16],
[-7,-67.52081298828125,2.7755575615628914e-16],[-8.5,-66.02081298828125,2.7755575615628914e-16],[-7,-57.479183197021484,2.7755575615628914e-16],
[-7,-57.479183197021484,2.7755575615628914e-16],[-8.5,-66.02081298828125,2.7755575615628914e-16],[-8.5,-58.979183197021484,2.7755575615628914e-16],
[-7,-57.479183197021484,2.7755575615628914e-16],[-7,-42.520816802978516,2.7755575615628914e-16],[-2.8994948863983154,7,2.7755575615628914e-16],
[-2.8994948863983154,7,2.7755575615628914e-16],[-7,-42.520816802978516,2.7755575615628914e-16],[-7,-32.479183197021484,2.7755575615628914e-16],
[-2.8994948863983154,7,2.7755575615628914e-16],[-7,-32.479183197021484,2.7755575615628914e-16],[-7,-17.520814895629883,2.7755575615628914e-16],
[-7,-42.520816802978516,2.7755575615628914e-16],[-8.5,-41.020816802978516,2.7755575615628914e-16],[-7,-32.479183197021484,2.7755575615628914e-16],
[-7,-32.479183197021484,2.7755575615628914e-16],[-8.5,-41.020816802978516,2.7755575615628914e-16],[-8.5,-33.979183197021484,2.7755575615628914e-16],
[-8.5,-16.020814895629883,2.7755575615628914e-16],[-8.5,-8.979185104370117,2.7755575615628914e-16],[-7,-7.479184627532959,2.7755575615628914e-16] ],
faces=[[2,1,0],[5,4,3],[8,7,6],
[11,10,9],[14,13,12],[17,16,15],
[20,19,18],[23,22,21],[26,25,24],
[29,28,27],[32,31,30],[35,34,33],
[38,37,36],[41,40,39],[44,43,42],
[47,46,45],[50,49,48],[53,52,51],
[56,55,54],[59,58,57],[62,61,60],
[65,64,63],[68,67,66],[71,70,69],
[74,73,72],[77,76,75],[80,79,78],
[83,82,81],[86,85,84],[89,88,87],
[92,91,90],[95,94,93],[98,97,96],
[101,100,99],[104,103,102],[107,106,105],
[110,109,108],[113,112,111],[116,115,114],
[119,118,117],[122,121,120],[125,124,123],
[128,127,126],[131,130,129],[134,133,132],
[137,136,135],[140,139,138],[143,142,141],
[146,145,144],[149,148,147],[152,151,150],
[155,154,153],[158,157,156],[161,160,159],
[164,163,162],[167,166,165],[170,169,168],
[173,172,171],[176,175,174],[179,178,177],
[182,181,180],[185,184,183],[188,187,186],
[191,190,189],[194,193,192],[197,196,195],
[200,199,198],[203,202,201],[206,205,204],
[209,208,207],[212,211,210],[215,214,213],
[218,217,216],[221,220,219],[224,223,222],
[227,226,225],[230,229,228],[233,232,231],
[236,235,234],[239,238,237],[242,241,240],
[245,244,243],[248,247,246],[251,250,249],
[254,253,252],[257,256,255],[260,259,258],
[263,262,261],[266,265,264],[269,268,267],
[272,271,270],[275,274,273],[278,277,276],
[281,280,279],[284,283,282],[287,286,285],
[290,289,288],[293,292,291],[296,295,294],
[299,298,297],[302,301,300],[305,304,303],
[308,307,306],[311,310,309],[314,313,312],
[317,316,315],[320,319,318],[323,322,321],
[326,325,324],[329,328,327],[332,331,330],
[335,334,333],[338,337,336],[341,340,339],
[344,343,342],[347,346,345],[350,349,348],
[353,352,351],[356,355,354],[359,358,357],
[362,361,360],[365,364,363],[368,367,366],
[371,370,369],[374,373,372],[377,376,375],
[380,379,378],[383,382,381],[386,385,384],
[389,388,387],[392,391,390],[395,394,393],
[398,397,396],[401,400,399],[404,403,402],
[407,406,405],[410,409,408],[413,412,411],
[416,415,414],[419,418,417],[422,421,420],
[425,424,423],[428,427,426],[431,430,429],
[434,433,432],[437,436,435],[440,439,438],
[443,442,441],[446,445,444],[449,448,447],
[452,451,450],[455,454,453],[458,457,456],
[461,460,459],[464,463,462],[467,466,465],
[470,469,468],[473,472,471],[476,475,474],
[479,478,477],[482,481,480],[485,484,483],
[488,487,486],[491,490,489],[494,493,492],
[497,496,495],[500,499,498],[503,502,501],
[506,505,504],[509,508,507],[512,511,510],
[515,514,513],[518,517,516],[521,520,519],
[524,523,522],[527,526,525],[530,529,528],
[533,532,531],[536,535,534],[539,538,537],
[542,541,540],[545,544,543],[548,547,546],
[551,550,549],[554,553,552],[557,556,555],
[560,559,558],[563,562,561],[566,565,564],
[569,568,567],[572,571,570],[575,574,573],
[578,577,576],[581,580,579],[584,583,582],
[587,586,585],[590,589,588],[593,592,591],
[596,595,594],[599,598,597],[602,601,600],
[605,604,603],[608,607,606],[611,610,609],
[614,613,612],[617,616,615],[620,619,618],
[623,622,621],[626,625,624],[629,628,627],
[632,631,630],[635,634,633],[638,637,636],
[641,640,639],[644,643,642],[647,646,645],
[650,649,648],[653,652,651],[656,655,654],
[659,658,657],[662,661,660],[665,664,663],
[668,667,666],[671,670,669],[674,673,672],
[677,676,675],[680,679,678],[683,682,681],
[686,685,684],[689,688,687],[692,691,690],
[695,694,693],[698,697,696],[701,700,699],
[704,703,702],[707,706,705],[710,709,708],
[713,712,711],[716,715,714],[719,718,717],
[722,721,720],[725,724,723],[728,727,726],
[731,730,729],[734,733,732],[737,736,735],
[740,739,738],[743,742,741],[746,745,744],
[749,748,747],[752,751,750],[755,754,753],
[758,757,756],[761,760,759],[764,763,762],
[767,766,765],[770,769,768],[773,772,771],
[776,775,774],[779,778,777],[782,781,780],
[785,784,783],[788,787,786],[791,790,789],
[794,793,792],[797,796,795],[800,799,798],
[803,802,801],[806,805,804],[809,808,807],
[812,811,810],[815,814,813],[818,817,816],
[821,820,819],[824,823,822],[827,826,825],
[830,829,828],[833,832,831],[836,835,834],
[839,838,837],[842,841,840],[845,844,843],
[848,847,846],[851,850,849],[854,853,852],
[857,856,855],[860,859,858],[863,862,861],
[866,865,864],[869,868,867],[872,871,870],
[875,874,873],[878,877,876],[881,880,879],
[884,883,882],[887,886,885],[890,889,888],
[893,892,891],[896,895,894],[899,898,897],
[902,901,900],[905,904,903],[908,907,906],
[911,910,909],[914,913,912],[917,916,915],
[920,919,918],[923,922,921],[926,925,924],
[929,928,927],[932,931,930],[935,934,933],
[938,937,936],[941,940,939],[944,943,942],
[947,946,945],[950,949,948],[953,952,951],
[956,955,954],[959,958,957],[962,961,960],
[965,964,963],[968,967,966],[971,970,969],
[974,973,972],[977,976,975],[980,979,978],
[983,982,981],[986,985,984],[989,988,987],
[992,991,990],[995,994,993],[998,997,996],
[1001,1000,999],[1004,1003,1002],[1007,1006,1005],
[1010,1009,1008],[1013,1012,1011],[1016,1015,1014],
[1019,1018,1017],[1022,1021,1020],[1025,1024,1023],
[1028,1027,1026],[1031,1030,1029],[1034,1033,1032],
[1037,1036,1035],[1040,1039,1038],[1043,1042,1041],
[1046,1045,1044],[1049,1048,1047],[1052,1051,1050],
[1055,1054,1053],[1058,1057,1056],[1061,1060,1059],
[1064,1063,1062],[1067,1066,1065],[1070,1069,1068],
[1073,1072,1071],[1076,1075,1074],[1079,1078,1077],
[1082,1081,1080],[1085,1084,1083],[1088,1087,1086],
[1091,1090,1089],[1094,1093,1092],[1097,1096,1095],
[1100,1099,1098],[1103,1102,1101],[1106,1105,1104],
[1109,1108,1107],[1112,1111,1110],[1115,1114,1113],
[1118,1117,1116],[1121,1120,1119],[1124,1123,1122],
[1127,1126,1125],[1130,1129,1128],[1133,1132,1131],
[1136,1135,1134],[1139,1138,1137],[1142,1141,1140],
[1145,1144,1143],[1148,1147,1146],[1151,1150,1149],
[1154,1153,1152],[1157,1156,1155],[1160,1159,1158],
[1163,1162,1161],[1166,1165,1164],[1169,1168,1167],
[1172,1171,1170],[1175,1174,1173],[1178,1177,1176],
[1181,1180,1179],[1184,1183,1182],[1187,1186,1185],
[1190,1189,1188],[1193,1192,1191],[1196,1195,1194],
[1199,1198,1197],[1202,1201,1200],[1205,1204,1203],
[1208,1207,1206],[1211,1210,1209],[1214,1213,1212],
[1217,1216,1215],[1220,1219,1218],[1223,1222,1221],
[1226,1225,1224],[1229,1228,1227],[1232,1231,1230],
[1235,1234,1233],[1238,1237,1236],[1241,1240,1239],
[1244,1243,1242],[1247,1246,1245],[1250,1249,1248],
[1253,1252,1251],[1256,1255,1254],[1259,1258,1257],
[1262,1261,1260],[1265,1264,1263],[1268,1267,1266],
[1271,1270,1269],[1274,1273,1272],[1277,1276,1275],
[1280,1279,1278],[1283,1282,1281],[1286,1285,1284],
[1289,1288,1287],[1292,1291,1290],[1295,1294,1293],
[1298,1297,1296],[1301,1300,1299],[1304,1303,1302],
[1307,1306,1305],[1310,1309,1308],[1313,1312,1311],
[1316,1315,1314],[1319,1318,1317],[1322,1321,1320],
[1325,1324,1323],[1328,1327,1326],[1331,1330,1329],
[1334,1333,1332],[1337,1336,1335],[1340,1339,1338],
[1343,1342,1341],[1346,1345,1344],[1349,1348,1347],
[1352,1351,1350],[1355,1354,1353],[1358,1357,1356],
[1361,1360,1359],[1364,1363,1362],[1367,1366,1365],
[1370,1369,1368],[1373,1372,1371],[1376,1375,1374],
[1379,1378,1377],[1382,1381,1380],[1385,1384,1383],
[1388,1387,1386],[1391,1390,1389],[1394,1393,1392],
[1397,1396,1395],[1400,1399,1398],[1403,1402,1401],
[1406,1405,1404],[1409,1408,1407],[1412,1411,1410],
[1415,1414,1413],[1418,1417,1416],[1421,1420,1419],
[1424,1423,1422],[1427,1426,1425],[1430,1429,1428],
[1433,1432,1431],[1436,1435,1434],[1439,1438,1437],
[1442,1441,1440],[1445,1444,1443],[1448,1447,1446],
[1451,1450,1449],[1454,1453,1452],[1457,1456,1455],
[1460,1459,1458],[1463,1462,1461],[1466,1465,1464],
[1469,1468,1467],[1472,1471,1470],[1475,1474,1473],
[1478,1477,1476],[1481,1480,1479],[1484,1483,1482],
[1487,1486,1485],[1490,1489,1488],[1493,1492,1491],
[1496,1495,1494],[1499,1498,1497],[1502,1501,1500],
[1505,1504,1503],[1508,1507,1506],[1511,1510,1509],
[1514,1513,1512],[1517,1516,1515],[1520,1519,1518],
[1523,1522,1521],[1526,1525,1524],[1529,1528,1527],
[1532,1531,1530],[1535,1534,1533],[1538,1537,1536],
[1541,1540,1539],[1544,1543,1542],[1547,1546,1545],
[1550,1549,1548],[1553,1552,1551],[1556,1555,1554],
[1559,1558,1557],[1562,1561,1560],[1565,1564,1563],
[1568,1567,1566],[1571,1570,1569],[1574,1573,1572],
[1577,1576,1575],[1580,1579,1578],[1583,1582,1581],
[1586,1585,1584],[1589,1588,1587],[1592,1591,1590],
[1595,1594,1593],[1598,1597,1596],[1601,1600,1599],
[1604,1603,1602],[1607,1606,1605],[1610,1609,1608],
[1613,1612,1611],[1616,1615,1614],[1619,1618,1617],
[1622,1621,1620],[1625,1624,1623],[1628,1627,1626],
[1631,1630,1629],[1634,1633,1632],[1637,1636,1635],
[1640,1639,1638],[1643,1642,1641],[1646,1645,1644],
[1649,1648,1647],[1652,1651,1650],[1655,1654,1653],
[1658,1657,1656],[1661,1660,1659],[1664,1663,1662],
[1667,1666,1665],[1670,1669,1668],[1673,1672,1671],
[1676,1675,1674],[1679,1678,1677],[1682,1681,1680],
[1685,1684,1683],[1688,1687,1686],[1691,1690,1689],
[1694,1693,1692],[1697,1696,1695],[1700,1699,1698],
[1703,1702,1701],[1706,1705,1704],[1709,1708,1707],
[1712,1711,1710],[1715,1714,1713],[1718,1717,1716],
[1721,1720,1719],[1724,1723,1722],[1727,1726,1725],
[1730,1729,1728],[1733,1732,1731],[1736,1735,1734],
[1739,1738,1737],[1742,1741,1740],[1745,1744,1743],
[1748,1747,1746],[1751,1750,1749],[1754,1753,1752],
[1757,1756,1755],[1760,1759,1758],[1763,1762,1761],
[1766,1765,1764],[1769,1768,1767],[1772,1771,1770],
[1775,1774,1773],[1778,1777,1776],[1781,1780,1779],
[1784,1783,1782],[1787,1786,1785],[1790,1789,1788],
[1793,1792,1791],[1796,1795,1794],[1799,1798,1797],
[1802,1801,1800],[1805,1804,1803],[1808,1807,1806],
[1811,1810,1809],[1814,1813,1812],[1817,1816,1815],
[1820,1819,1818],[1823,1822,1821],[1826,1825,1824],
[1829,1828,1827],[1832,1831,1830],[1835,1834,1833],
[1838,1837,1836],[1841,1840,1839],[1844,1843,1842],
[1847,1846,1845],[1850,1849,1848],[1853,1852,1851],
[1856,1855,1854],[1859,1858,1857],[1862,1861,1860],
[1865,1864,1863],[1868,1867,1866],[1871,1870,1869],
[1874,1873,1872],[1877,1876,1875],[1880,1879,1878],
[1883,1882,1881],[1886,1885,1884],[1889,1888,1887],
[1892,1891,1890],[1895,1894,1893],[1898,1897,1896],
[1901,1900,1899],[1904,1903,1902],[1907,1906,1905],
[1910,1909,1908],[1913,1912,1911],[1916,1915,1914],
[1919,1918,1917],[1922,1921,1920],[1925,1924,1923],
[1928,1927,1926],[1931,1930,1929],[1934,1933,1932],
[1937,1936,1935],[1940,1939,1938],[1943,1942,1941],
[1946,1945,1944],[1949,1948,1947],[1952,1951,1950],
[1955,1954,1953],[1958,1957,1956],[1961,1960,1959],
[1964,1963,1962],[1967,1966,1965],[1970,1969,1968],
[1973,1972,1971],[1976,1975,1974],[1979,1978,1977],
[1982,1981,1980],[1985,1984,1983],[1988,1987,1986],
[1991,1990,1989],[1994,1993,1992],[1997,1996,1995],
[2000,1999,1998],[2003,2002,2001],[2006,2005,2004],
[2009,2008,2007],[2012,2011,2010],[2015,2014,2013],
[2018,2017,2016],[2021,2020,2019],[2024,2023,2022],
[2027,2026,2025],[2030,2029,2028],[2033,2032,2031],
[2036,2035,2034],[2039,2038,2037],[2042,2041,2040],
[2045,2044,2043],[2048,2047,2046],[2051,2050,2049],
[2054,2053,2052],[2057,2056,2055],[2060,2059,2058],
[2063,2062,2061],[2066,2065,2064],[2069,2068,2067],
[2072,2071,2070],[2075,2074,2073],[2078,2077,2076],
[2081,2080,2079],[2084,2083,2082],[2087,2086,2085],
[2090,2089,2088],[2093,2092,2091],[2096,2095,2094],
[2099,2098,2097],[2102,2101,2100],[2105,2104,2103],
[2108,2107,2106],[2111,2110,2109],[2114,2113,2112],
[2117,2116,2115],[2120,2119,2118],[2123,2122,2121],
[2126,2125,2124],[2129,2128,2127],[2132,2131,2130],
[2135,2134,2133],[2138,2137,2136],[2141,2140,2139],
[2144,2143,2142],[2147,2146,2145],[2150,2149,2148],
[2153,2152,2151],[2156,2155,2154],[2159,2158,2157],
[2162,2161,2160],[2165,2164,2163],[2168,2167,2166],
[2171,2170,2169],[2174,2173,2172],[2177,2176,2175],
[2180,2179,2178],[2183,2182,2181],[2186,2185,2184],
[2189,2188,2187],[2192,2191,2190],[2195,2194,2193],
[2198,2197,2196],[2201,2200,2199],[2204,2203,2202],
[2207,2206,2205],[2210,2209,2208],[2213,2212,2211],
[2216,2215,2214],[2219,2218,2217],[2222,2221,2220],
[2225,2224,2223],[2228,2227,2226],[2231,2230,2229],
[2234,2233,2232],[2237,2236,2235],[2240,2239,2238],
[2243,2242,2241],[2246,2245,2244],[2249,2248,2247],
[2252,2251,2250],[2255,2254,2253],[2258,2257,2256],
[2261,2260,2259],[2264,2263,2262],[2267,2266,2265],
[2270,2269,2268],[2273,2272,2271],[2276,2275,2274],
[2279,2278,2277],[2282,2281,2280],[2285,2284,2283],
[2288,2287,2286],[2291,2290,2289],[2294,2293,2292],
[2297,2296,2295],[2300,2299,2298],[2303,2302,2301],
[2306,2305,2304],[2309,2308,2307],[2312,2311,2310],
[2315,2314,2313],[2318,2317,2316],[2321,2320,2319],
[2324,2323,2322],[2327,2326,2325],[2330,2329,2328],
[2333,2332,2331],[2336,2335,2334],[2339,2338,2337],
[2342,2341,2340],[2345,2344,2343],[2348,2347,2346],
[2351,2350,2349],[2354,2353,2352],[2357,2356,2355],
[2360,2359,2358],[2363,2362,2361],[2366,2365,2364],
[2369,2368,2367],[2372,2371,2370],[2375,2374,2373],
[2378,2377,2376],[2381,2380,2379],[2384,2383,2382],
[2387,2386,2385],[2390,2389,2388],[2393,2392,2391],
[2396,2395,2394],[2399,2398,2397],[2402,2401,2400],
[2405,2404,2403],[2408,2407,2406],[2411,2410,2409],
[2414,2413,2412],[2417,2416,2415],[2420,2419,2418],
[2423,2422,2421],[2426,2425,2424],[2429,2428,2427],
[2432,2431,2430],[2435,2434,2433],[2438,2437,2436],
[2441,2440,2439],[2444,2443,2442],[2447,2446,2445],
[2450,2449,2448],[2453,2452,2451],[2456,2455,2454],
[2459,2458,2457],[2462,2461,2460],[2465,2464,2463],
[2468,2467,2466],[2471,2470,2469],[2474,2473,2472],
[2477,2476,2475],[2480,2479,2478],[2483,2482,2481],
[2486,2485,2484],[2489,2488,2487],[2492,2491,2490],
[2495,2494,2493],[2498,2497,2496],[2501,2500,2499],
[2504,2503,2502],[2507,2506,2505],[2510,2509,2508],
[2513,2512,2511],[2516,2515,2514],[2519,2518,2517],
[2522,2521,2520],[2525,2524,2523],[2528,2527,2526],
[2531,2530,2529],[2534,2533,2532],[2537,2536,2535],
[2540,2539,2538],[2543,2542,2541],[2546,2545,2544],
[2549,2548,2547],[2552,2551,2550],[2555,2554,2553],
[2558,2557,2556],[2561,2560,2559],[2564,2563,2562],
[2567,2566,2565],[2570,2569,2568],[2573,2572,2571],
[2576,2575,2574],[2579,2578,2577],[2582,2581,2580],
[2585,2584,2583],[2588,2587,2586],[2591,2590,2589],
[2594,2593,2592],[2597,2596,2595],[2600,2599,2598],
[2603,2602,2601],[2606,2605,2604],[2609,2608,2607],
[2612,2611,2610],[2615,2614,2613],[2618,2617,2616],
[2621,2620,2619],[2624,2623,2622],[2627,2626,2625],
[2630,2629,2628],[2633,2632,2631],[2636,2635,2634],
[2639,2638,2637],[2642,2641,2640],[2645,2644,2643],
[2648,2647,2646],[2651,2650,2649],[2654,2653,2652],
[2657,2656,2655],[2660,2659,2658],[2663,2662,2661],
[2666,2665,2664],[2669,2668,2667],[2672,2671,2670],
[2675,2674,2673],[2678,2677,2676],[2681,2680,2679],
[2684,2683,2682],[2687,2686,2685],[2690,2689,2688],
[2693,2692,2691],[2696,2695,2694],[2699,2698,2697],
[2702,2701,2700],[2705,2704,2703],[2708,2707,2706],
[2711,2710,2709],[2714,2713,2712],[2717,2716,2715],
[2720,2719,2718],[2723,2722,2721],[2726,2725,2724],
[2729,2728,2727],[2732,2731,2730],[2735,2734,2733],
[2738,2737,2736],[2741,2740,2739],[2744,2743,2742],
[2747,2746,2745],[2750,2749,2748],[2753,2752,2751],
[2756,2755,2754],[2759,2758,2757],[2762,2761,2760],
[2765,2764,2763],[2768,2767,2766],[2771,2770,2769],
[2774,2773,2772],[2777,2776,2775],[2780,2779,2778],
[2783,2782,2781],[2786,2785,2784],[2789,2788,2787],
[2792,2791,2790],[2795,2794,2793],[2798,2797,2796],
[2801,2800,2799],[2804,2803,2802],[2807,2806,2805],
[2810,2809,2808],[2813,2812,2811],[2816,2815,2814],
[2819,2818,2817],[2822,2821,2820],[2825,2824,2823],
[2828,2827,2826],[2831,2830,2829],[2834,2833,2832],
[2837,2836,2835],[2840,2839,2838],[2843,2842,2841],
[2846,2845,2844],[2849,2848,2847],[2852,2851,2850],
[2855,2854,2853],[2858,2857,2856],[2861,2860,2859],
[2864,2863,2862],[2867,2866,2865],[2870,2869,2868],
[2873,2872,2871],[2876,2875,2874],[2879,2878,2877],
[2882,2881,2880],[2885,2884,2883],[2888,2887,2886],
[2891,2890,2889],[2894,2893,2892],[2897,2896,2895],
[2900,2899,2898],[2903,2902,2901],[2906,2905,2904],
[2909,2908,2907],[2912,2911,2910],[2915,2914,2913],
[2918,2917,2916],[2921,2920,2919],[2924,2923,2922],
[2927,2926,2925],[2930,2929,2928],[2933,2932,2931],
[2936,2935,2934],[2939,2938,2937],[2942,2941,2940],
[2945,2944,2943],[2948,2947,2946],[2951,2950,2949],
[2954,2953,2952],[2957,2956,2955],[2960,2959,2958],
[2963,2962,2961],[2966,2965,2964],[2969,2968,2967],
[2972,2971,2970],[2975,2974,2973],[2978,2977,2976],
[2981,2980,2979],[2984,2983,2982],[2987,2986,2985],
[2990,2989,2988],[2993,2992,2991],[2996,2995,2994],
[2999,2998,2997],[3002,3001,3000],[3005,3004,3003],
[3008,3007,3006],[3011,3010,3009],[3014,3013,3012],
[3017,3016,3015],[3020,3019,3018],[3023,3022,3021],
[3026,3025,3024],[3029,3028,3027],[3032,3031,3030],
[3035,3034,3033],[3038,3037,3036],[3041,3040,3039],
[3044,3043,3042],[3047,3046,3045],[3050,3049,3048],
[3053,3052,3051],[3056,3055,3054],[3059,3058,3057],
[3062,3061,3060],[3065,3064,3063],[3068,3067,3066],
[3071,3070,3069],[3074,3073,3072],[3077,3076,3075],
[3080,3079,3078],[3083,3082,3081],[3086,3085,3084],
[3089,3088,3087],[3092,3091,3090],[3095,3094,3093],
[3098,3097,3096],[3101,3100,3099],[3104,3103,3102],
[3107,3106,3105],[3110,3109,3108],[3113,3112,3111],
[3116,3115,3114],[3119,3118,3117],[3122,3121,3120],
[3125,3124,3123],[3128,3127,3126],[3131,3130,3129],
[3134,3133,3132],[3137,3136,3135],[3140,3139,3138],
[3143,3142,3141],[3146,3145,3144],[3149,3148,3147],
[3152,3151,3150],[3155,3154,3153],[3158,3157,3156],
[3161,3160,3159],[3164,3163,3162],[3167,3166,3165],
[3170,3169,3168],[3173,3172,3171],[3176,3175,3174],
[3179,3178,3177],[3182,3181,3180],[3185,3184,3183],
[3188,3187,3186],[3191,3190,3189],[3194,3193,3192],
[3197,3196,3195],[3200,3199,3198],[3203,3202,3201],
[3206,3205,3204],[3209,3208,3207],[3212,3211,3210],
[3215,3214,3213],[3218,3217,3216],[3221,3220,3219],
[3224,3223,3222],[3227,3226,3225],[3230,3229,3228],
[3233,3232,3231],[3236,3235,3234],[3239,3238,3237],
[3242,3241,3240],[3245,3244,3243],[3248,3247,3246],
[3251,3250,3249],[3254,3253,3252],[3257,3256,3255],
[3260,3259,3258],[3263,3262,3261],[3266,3265,3264],
[3269,3268,3267],[3272,3271,3270],[3275,3274,3273],
[3278,3277,3276],[3281,3280,3279],[3284,3283,3282],
[3287,3286,3285],[3290,3289,3288],[3293,3292,3291],
[3296,3295,3294],[3299,3298,3297],[3302,3301,3300],
[3305,3304,3303],[3308,3307,3306],[3311,3310,3309],
[3314,3313,3312],[3317,3316,3315],[3320,3319,3318],
[3323,3322,3321],[3326,3325,3324],[3329,3328,3327],
[3332,3331,3330],[3335,3334,3333],[3338,3337,3336],
[3341,3340,3339],[3344,3343,3342],[3347,3346,3345],
[3350,3349,3348],[3353,3352,3351],[3356,3355,3354],
[3359,3358,3357],[3362,3361,3360],[3365,3364,3363],
[3368,3367,3366],[3371,3370,3369],[3374,3373,3372],
[3377,3376,3375],[3380,3379,3378],[3383,3382,3381],
[3386,3385,3384],[3389,3388,3387],[3392,3391,3390],
[3395,3394,3393],[3398,3397,3396],[3401,3400,3399],
[3404,3403,3402],[3407,3406,3405],[3410,3409,3408],
[3413,3412,3411],[3416,3415,3414],[3419,3418,3417],
[3422,3421,3420],[3425,3424,3423],[3428,3427,3426],
[3431,3430,3429],[3434,3433,3432],[3437,3436,3435],
[3440,3439,3438],[3443,3442,3441],[3446,3445,3444],
[3449,3448,3447],[3452,3451,3450],[3455,3454,3453],
[3458,3457,3456],[3461,3460,3459],[3464,3463,3462],
[3467,3466,3465],[3470,3469,3468],[3473,3472,3471],
[3476,3475,3474],[3479,3478,3477],[3482,3481,3480],
[3485,3484,3483],[3488,3487,3486],[3491,3490,3489],
[3494,3493,3492],[3497,3496,3495],[3500,3499,3498],
[3503,3502,3501],[3506,3505,3504],[3509,3508,3507],
[3512,3511,3510],[3515,3514,3513],[3518,3517,3516],
[3521,3520,3519],[3524,3523,3522],[3527,3526,3525],
[3530,3529,3528],[3533,3532,3531],[3536,3535,3534],
[3539,3538,3537],[3542,3541,3540],[3545,3544,3543],
[3548,3547,3546],[3551,3550,3549],[3554,3553,3552],
[3557,3556,3555],[3560,3559,3558],[3563,3562,3561],
[3566,3565,3564],[3569,3568,3567],[3572,3571,3570],
[3575,3574,3573],[3578,3577,3576],[3581,3580,3579],
[3584,3583,3582],[3587,3586,3585],[3590,3589,3588],
[3593,3592,3591],[3596,3595,3594],[3599,3598,3597],
[3602,3601,3600],[3605,3604,3603],[3608,3607,3606],
[3611,3610,3609],[3614,3613,3612],[3617,3616,3615],
[3620,3619,3618],[3623,3622,3621],[3626,3625,3624],
[3629,3628,3627],[3632,3631,3630],[3635,3634,3633],
[3638,3637,3636],[3641,3640,3639],[3644,3643,3642],
[3647,3646,3645],[3650,3649,3648],[3653,3652,3651],
[3656,3655,3654],[3659,3658,3657],[3662,3661,3660],
[3665,3664,3663],[3668,3667,3666],[3671,3670,3669],
[3674,3673,3672],[3677,3676,3675],[3680,3679,3678],
[3683,3682,3681],[3686,3685,3684],[3689,3688,3687],
[3692,3691,3690],[3695,3694,3693],[3698,3697,3696],
[3701,3700,3699],[3704,3703,3702],[3707,3706,3705],
[3710,3709,3708],[3713,3712,3711],[3716,3715,3714],
[3719,3718,3717],[3722,3721,3720],[3725,3724,3723],
[3728,3727,3726],[3731,3730,3729],[3734,3733,3732],
[3737,3736,3735]]);}

function lite_multipoint_rail_negativeMin() = [-9.300, -250.000, -0.100];
function lite_multipoint_rail_negativeMax() = [9.300, 8.500, 2.200];



// --- MultiBoard push-fit module (inlined from round_tray-v8.scad) ---
module push_fit_object1(scale) {polyhedron(
 points=[[0.4267949163913727,-3.0107696056365967,8.300000190734863],[2.9881601843457606e-16,-3.75,8.300000190734863],[0.6000000238418579,-2.910769462585449,8.399999618530273],
[0.6000000238418579,-2.910769462585449,8.399999618530273],[2.9881601843457606e-16,-3.75,8.300000190734863],[6.938893903907228e-17,-3.950000047683716,8.399999618530273],
[-0.4267949163913727,-3.0107696056365967,8.300000190734863],[0.4267949163913727,-3.0107696056365967,8.300000190734863],[-0.6000000238418579,-2.910769462585449,8.399999618530273],
[-0.6000000238418579,-2.910769462585449,8.399999618530273],[0.4267949163913727,-3.0107696056365967,8.300000190734863],[0.6000000238418579,-2.910769462585449,8.399999618530273],
[2.9881601843457606e-16,-3.75,8.300000190734863],[-0.4267949163913727,-3.0107696056365967,8.300000190734863],[6.938893903907228e-17,-3.950000047683716,8.399999618530273],
[6.938893903907228e-17,-3.950000047683716,8.399999618530273],[-0.4267949163913727,-3.0107696056365967,8.300000190734863],[-0.6000000238418579,-2.910769462585449,8.399999618530273],
[2.9881601843457606e-16,-3.75,8.300000190734863],[0.4267949163913727,-3.0107696056365967,8.300000190734863],[-0.4267949163913727,-3.0107696056365967,8.300000190734863],
[0.699999988079071,-4.449999809265137,8.300000190734863],[0.699999988079071,-4.650000095367432,8.300000190734863],[0.800000011920929,-4.349999904632568,8.399999618530273],
[0.800000011920929,-4.349999904632568,8.399999618530273],[0.699999988079071,-4.650000095367432,8.300000190734863],[0.800000011920929,-4.75,8.399999618530273],
[-0.699999988079071,-4.449999809265137,8.300000190734863],[0.699999988079071,-4.449999809265137,8.300000190734863],[-0.800000011920929,-4.349999904632568,8.399999618530273],
[-0.800000011920929,-4.349999904632568,8.399999618530273],[0.699999988079071,-4.449999809265137,8.300000190734863],[0.800000011920929,-4.349999904632568,8.399999618530273],
[-0.699999988079071,-4.650000095367432,8.300000190734863],[-0.699999988079071,-4.449999809265137,8.300000190734863],[-0.800000011920929,-4.75,8.399999618530273],
[-0.800000011920929,-4.75,8.399999618530273],[-0.699999988079071,-4.449999809265137,8.300000190734863],[-0.800000011920929,-4.349999904632568,8.399999618530273],
[0.699999988079071,-4.650000095367432,8.300000190734863],[-0.699999988079071,-4.650000095367432,8.300000190734863],[0.800000011920929,-4.75,8.399999618530273],
[0.800000011920929,-4.75,8.399999618530273],[-0.699999988079071,-4.650000095367432,8.300000190734863],[-0.800000011920929,-4.75,8.399999618530273],
[0.699999988079071,-4.449999809265137,8.300000190734863],[-0.699999988079071,-4.449999809265137,8.300000190734863],[0.699999988079071,-4.650000095367432,8.300000190734863],
[0.699999988079071,-4.650000095367432,8.300000190734863],[-0.699999988079071,-4.449999809265137,8.300000190734863],[-0.699999988079071,-4.650000095367432,8.300000190734863],
[-6.6099324226379395,2.598330497741699,7.900299072265625],[-6.099999904632568,2.3767027854919434,8.399999618530273],[-2.7380051612854004,6.4702582359313965,7.900299072265625],
[-2.7380051612854004,6.4702582359313965,7.900299072265625],[-6.099999904632568,2.3767027854919434,8.399999618530273],[-2.526702642440796,5.949999809265137,8.399999618530273],
[-2.7380051612854004,6.4702582359313965,7.900299072265625],[-2.526702642440796,5.949999809265137,8.399999618530273],[-2.737846612930298,6.4702534675598145,7.900410175323486],
[-6.610133171081543,2.598139762878418,7.900102615356445],[-6.610133171081543,-2.8777408599853516,7.900102615356445],[-6.6099324226379395,2.598330497741699,7.900299072265625],
[-6.6099324226379395,2.598330497741699,7.900299072265625],[-6.610133171081543,-2.8777408599853516,7.900102615356445],[-6.099999904632568,2.3767027854919434,8.399999618530273],
[-6.099999904632568,2.3767027854919434,8.399999618530273],[-6.610133171081543,-2.8777408599853516,7.900102615356445],[-6.099999904632568,-2.6767027378082275,8.399999618530273],
[-6.610133171081543,-2.8777408599853516,7.900102615356445],[-6.610135078430176,-2.8778727054595947,7.900008678436279],[-6.099999904632568,-2.6767027378082275,8.399999618530273],
[-6.099999904632568,-2.6767027378082275,8.399999618530273],[-6.610135078430176,-2.8778727054595947,7.900008678436279],[-2.7380075454711914,-6.75,7.900000095367432],
[-6.099999904632568,-2.6767027378082275,8.399999618530273],[-2.7380075454711914,-6.75,7.900000095367432],[-2.526702642440796,-6.25,8.399999618530273],
[-2.7380075454711914,-6.75,7.900000095367432],[2.7380075454711914,-6.75,7.900008678436279],[-2.526702642440796,-6.25,8.399999618530273],
[-2.526702642440796,-6.25,8.399999618530273],[2.7380075454711914,-6.75,7.900008678436279],[2.526702642440796,-6.25,8.399999618530273],
[6.099999904632568,-2.6767027378082275,8.399999618530273],[6.610133171081543,-2.8777408599853516,7.900102615356445],[6.099999904632568,2.3767027854919434,8.399999618530273],
[6.099999904632568,2.3767027854919434,8.399999618530273],[6.610133171081543,-2.8777408599853516,7.900102615356445],[6.6099324226379395,2.598330497741699,7.900299072265625],
[6.6099324226379395,2.598330497741699,7.900299072265625],[6.610133171081543,-2.8777408599853516,7.900102615356445],[6.610133171081543,2.598139762878418,7.900102615356445],
[2.526702642440796,-6.25,8.399999618530273],[2.7380075454711914,-6.75,7.900008678436279],[6.099999904632568,-2.6767027378082275,8.399999618530273],
[6.099999904632568,-2.6767027378082275,8.399999618530273],[2.7380075454711914,-6.75,7.900008678436279],[6.610135078430176,-2.8778727054595947,7.900008678436279],
[6.099999904632568,-2.6767027378082275,8.399999618530273],[6.610135078430176,-2.8778727054595947,7.900008678436279],[6.610133171081543,-2.8777408599853516,7.900102615356445],
[2.737846612930298,6.4702534675598145,7.900410175323486],[2.526702642440796,5.949999809265137,8.399999618530273],[2.7380051612854004,6.4702582359313965,7.900299072265625],
[2.7380051612854004,6.4702582359313965,7.900299072265625],[2.526702642440796,5.949999809265137,8.399999618530273],[6.099999904632568,2.3767027854919434,8.399999618530273],
[2.7380051612854004,6.4702582359313965,7.900299072265625],[6.099999904632568,2.3767027854919434,8.399999618530273],[6.6099324226379395,2.598330497741699,7.900299072265625],
[-2.526702642440796,5.949999809265137,8.399999618530273],[2.526702642440796,5.949999809265137,8.399999618530273],[-2.737846612930298,6.4702534675598145,7.900410175323486],
[-2.737846612930298,6.4702534675598145,7.900410175323486],[2.526702642440796,5.949999809265137,8.399999618530273],[2.737846612930298,6.4702534675598145,7.900410175323486],
[-6.610135078430176,-2.8778727054595947,7.900008678436279],[-6.610133171081543,-2.8777408599853516,7.900102615356445],[-6.75,-2.7959415912628174,1],
[-6.75,-2.7959415912628174,1],[-6.610133171081543,-2.8777408599853516,7.900102615356445],[-6.610133171081543,2.598139762878418,7.900102615356445],
[-6.75,-2.7959415912628174,1],[-6.610133171081543,2.598139762878418,7.900102615356445],[-6.75,2.7959415912628174,1],
[-6.610133171081543,2.598139762878418,7.900102615356445],[-6.6099324226379395,2.598330497741699,7.900299072265625],[-6.75,2.7959415912628174,1],
[-6.75,2.7959415912628174,1],[-6.6099324226379395,2.598330497741699,7.900299072265625],[-2.7380051612854004,6.4702582359313965,7.900299072265625],
[-6.75,2.7959415912628174,1],[-2.7380051612854004,6.4702582359313965,7.900299072265625],[-2.7959415912628174,6.75,1],
[-2.7380051612854004,6.4702582359313965,7.900299072265625],[-2.737846612930298,6.4702534675598145,7.900410175323486],[-2.7959415912628174,6.75,1],
[-2.7959415912628174,6.75,1],[-2.737846612930298,6.4702534675598145,7.900410175323486],[2.737846612930298,6.4702534675598145,7.900410175323486],
[-2.7959415912628174,6.75,1],[2.737846612930298,6.4702534675598145,7.900410175323486],[2.7959415912628174,6.75,1],
[2.7959415912628174,6.75,1],[2.737846612930298,6.4702534675598145,7.900410175323486],[2.7380051612854004,6.4702582359313965,7.900299072265625],
[6.938893903907228e-17,-3.950000047683716,8.399999618530273],[0.800000011920929,-4.349999904632568,8.399999618530273],[0.6000000238418579,-2.910769462585449,8.399999618530273],
[0.6000000238418579,-2.910769462585449,8.399999618530273],[0.800000011920929,-4.349999904632568,8.399999618530273],[6.099999904632568,-2.6767027378082275,8.399999618530273],
[0.6000000238418579,-2.910769462585449,8.399999618530273],[6.099999904632568,-2.6767027378082275,8.399999618530273],[6.099999904632568,2.3767027854919434,8.399999618530273],
[0.800000011920929,-4.349999904632568,8.399999618530273],[6.938893903907228e-17,-3.950000047683716,8.399999618530273],[-0.800000011920929,-4.349999904632568,8.399999618530273],
[-0.800000011920929,-4.349999904632568,8.399999618530273],[6.938893903907228e-17,-3.950000047683716,8.399999618530273],[-0.6000000238418579,-2.910769462585449,8.399999618530273],
[-0.800000011920929,-4.349999904632568,8.399999618530273],[-0.6000000238418579,-2.910769462585449,8.399999618530273],[-6.099999904632568,-2.6767027378082275,8.399999618530273],
[-6.099999904632568,-2.6767027378082275,8.399999618530273],[-0.6000000238418579,-2.910769462585449,8.399999618530273],[-6.099999904632568,2.3767027854919434,8.399999618530273],
[-6.099999904632568,2.3767027854919434,8.399999618530273],[-0.6000000238418579,-2.910769462585449,8.399999618530273],[-2.526702642440796,5.949999809265137,8.399999618530273],
[-2.526702642440796,5.949999809265137,8.399999618530273],[-0.6000000238418579,-2.910769462585449,8.399999618530273],[0.6000000238418579,-2.910769462585449,8.399999618530273],
[-2.526702642440796,5.949999809265137,8.399999618530273],[0.6000000238418579,-2.910769462585449,8.399999618530273],[2.526702642440796,5.949999809265137,8.399999618530273],
[2.526702642440796,5.949999809265137,8.399999618530273],[0.6000000238418579,-2.910769462585449,8.399999618530273],[6.099999904632568,2.3767027854919434,8.399999618530273],
[6.099999904632568,-2.6767027378082275,8.399999618530273],[0.800000011920929,-4.349999904632568,8.399999618530273],[2.526702642440796,-6.25,8.399999618530273],
[2.526702642440796,-6.25,8.399999618530273],[0.800000011920929,-4.349999904632568,8.399999618530273],[0.800000011920929,-4.75,8.399999618530273],
[2.526702642440796,-6.25,8.399999618530273],[0.800000011920929,-4.75,8.399999618530273],[-0.800000011920929,-4.75,8.399999618530273],
[2.526702642440796,-6.25,8.399999618530273],[-0.800000011920929,-4.75,8.399999618530273],[-2.526702642440796,-6.25,8.399999618530273],
[-2.526702642440796,-6.25,8.399999618530273],[-0.800000011920929,-4.75,8.399999618530273],[-0.800000011920929,-4.349999904632568,8.399999618530273],
[-2.526702642440796,-6.25,8.399999618530273],[-0.800000011920929,-4.349999904632568,8.399999618530273],[-6.099999904632568,-2.6767027378082275,8.399999618530273],
[2.7380075454711914,-6.75,7.900008678436279],[2.7959415912628174,-6.75,1],[6.610135078430176,-2.8778727054595947,7.900008678436279],
[6.610135078430176,-2.8778727054595947,7.900008678436279],[2.7959415912628174,-6.75,1],[6.75,-2.7959415912628174,1],
[-2.7380075454711914,-6.75,7.900000095367432],[-6.610135078430176,-2.8778727054595947,7.900008678436279],[-2.7959415912628174,-6.75,1],
[-2.7959415912628174,-6.75,1],[-6.610135078430176,-2.8778727054595947,7.900008678436279],[-6.75,-2.7959415912628174,1],
[6.610133171081543,2.598139762878418,7.900102615356445],[6.75,2.7959415912628174,1],[6.6099324226379395,2.598330497741699,7.900299072265625],
[6.6099324226379395,2.598330497741699,7.900299072265625],[6.75,2.7959415912628174,1],[2.7380051612854004,6.4702582359313965,7.900299072265625],
[2.7380051612854004,6.4702582359313965,7.900299072265625],[6.75,2.7959415912628174,1],[2.7959415912628174,6.75,1],
[6.610135078430176,-2.8778727054595947,7.900008678436279],[6.75,-2.7959415912628174,1],[6.610133171081543,-2.8777408599853516,7.900102615356445],
[6.610133171081543,-2.8777408599853516,7.900102615356445],[6.75,-2.7959415912628174,1],[6.610133171081543,2.598139762878418,7.900102615356445],
[6.610133171081543,2.598139762878418,7.900102615356445],[6.75,-2.7959415912628174,1],[6.75,2.7959415912628174,1],
[2.7959415912628174,-6.75,0],[6.75,-2.7959415912628174,0],[2.7959415912628174,-6.75,1],
[2.7959415912628174,-6.75,1],[6.75,-2.7959415912628174,0],[6.75,-2.7959415912628174,1],
[2.7380075454711914,-6.75,7.900008678436279],[-2.7380075454711914,-6.75,7.900000095367432],[2.7959415912628174,-6.75,1],
[2.7959415912628174,-6.75,1],[-2.7380075454711914,-6.75,7.900000095367432],[-2.7959415912628174,-6.75,1],
[2.7959415912628174,-6.75,1],[-2.7959415912628174,-6.75,1],[2.7959415912628174,-6.75,0],
[2.7959415912628174,-6.75,0],[-2.7959415912628174,-6.75,1],[-2.7959415912628174,-6.75,0],
[-6.75,-2.7959415912628174,0],[-2.7959415912628174,-6.75,0],[-6.75,-2.7959415912628174,1],
[-6.75,-2.7959415912628174,1],[-2.7959415912628174,-6.75,0],[-2.7959415912628174,-6.75,1],
[-6.75,2.7959415912628174,0],[-6.75,-2.7959415912628174,0],[-6.75,2.7959415912628174,1],
[-6.75,2.7959415912628174,1],[-6.75,-2.7959415912628174,0],[-6.75,-2.7959415912628174,1],
[-2.7959415912628174,6.75,0],[-6.75,2.7959415912628174,0],[-2.7959415912628174,6.75,1],
[-2.7959415912628174,6.75,1],[-6.75,2.7959415912628174,0],[-6.75,2.7959415912628174,1],
[2.7959415912628174,6.75,0],[-2.7959415912628174,6.75,0],[2.7959415912628174,6.75,1],
[2.7959415912628174,6.75,1],[-2.7959415912628174,6.75,0],[-2.7959415912628174,6.75,1],
[6.75,2.7959415912628174,0],[2.7959415912628174,6.75,0],[6.75,2.7959415912628174,1],
[6.75,2.7959415912628174,1],[2.7959415912628174,6.75,0],[2.7959415912628174,6.75,1],
[6.75,-2.7959415912628174,0],[6.75,2.7959415912628174,0],[6.75,-2.7959415912628174,1],
[6.75,-2.7959415912628174,1],[6.75,2.7959415912628174,0],[6.75,2.7959415912628174,1],
[6.75,-2.7959415912628174,0],[-6.75,-2.7959415912628174,0],[6.75,2.7959415912628174,0],
[6.75,2.7959415912628174,0],[-6.75,-2.7959415912628174,0],[-6.75,2.7959415912628174,0],
[6.75,2.7959415912628174,0],[-6.75,2.7959415912628174,0],[2.7959415912628174,6.75,0],
[2.7959415912628174,6.75,0],[-6.75,2.7959415912628174,0],[-2.7959415912628174,6.75,0],
[2.7959415912628174,-6.75,0],[-2.7959415912628174,-6.75,0],[6.75,-2.7959415912628174,0],
[6.75,-2.7959415912628174,0],[-2.7959415912628174,-6.75,0],[-6.75,-2.7959415912628174,0] ],
 faces=[[0,1,2],[3,4,5],[6,7,8],
[9,10,11],[12,13,14],[15,16,17],
[18,19,20],[21,22,23],[24,25,26],
[27,28,29],[30,31,32],[33,34,35],
[36,37,38],[39,40,41],[42,43,44],
[45,46,47],[48,49,50],[51,52,53],
[54,55,56],[57,58,59],[60,61,62],
[63,64,65],[66,67,68],[69,70,71],
[72,73,74],[75,76,77],[78,79,80],
[81,82,83],[84,85,86],[87,88,89],
[90,91,92],[93,94,95],[96,97,98],
[99,100,101],[102,103,104],[105,106,107],
[108,109,110],[111,112,113],[114,115,116],
[117,118,119],[120,121,122],[123,124,125],
[126,127,128],[129,130,131],[132,133,134],
[135,136,137],[138,139,140],[141,142,143],
[144,145,146],[147,148,149],[150,151,152],
[153,154,155],[156,157,158],[159,160,161],
[162,163,164],[165,166,167],[168,169,170],
[171,172,173],[174,175,176],[177,178,179],
[180,181,182],[183,184,185],[186,187,188],
[189,190,191],[192,193,194],[195,196,197],
[198,199,200],[201,202,203],[204,205,206],
[207,208,209],[210,211,212],[213,214,215],
[216,217,218],[219,220,221],[222,223,224],
[225,226,227],[228,229,230],[231,232,233],
[234,235,236],[237,238,239],[240,241,242],
[243,244,245],[246,247,248],[249,250,251],
[252,253,254],[255,256,257],[258,259,260],
[261,262,263],[264,265,266],[267,268,269],
[270,271,272],[273,274,275],[276,277,278],
[279,280,281],[282,283,284],[285,286,287],
[288,289,290],[291,292,293],[294,295,296],
[297,298,299]]);}

// --- openGrid snap modules (inlined from round_tray-v8.scad) ---
// --- MultiBoard Simplicity PegClick mount (plate part of the official 25mm x 1MU PegClick Hook 3012897) ---
// X = out of the tray wall (0 = wall, 6.2 = flush with the back of the plate), Y = sideways (centered), Z = up.
// Bounding box: X [-0.3, 6.2], Y [-2.9, 2.9], Z [0, 36.8]
module multiboard_pegclick_mount() {polyhedron(
 points=[[3.3468,-0.7787,28.6193],[3.6417,-0.7838,28.6973],[3.5348,-1.0549,28.8240],[3.2290,-1.3900,28.9386],[3.1830,2.5115,32.3070],[1.8330,2.9000,31.6271],[1.8330,2.1229,32.9729],[3.7146,-1.9815,29.4036],[3.6715,-1.8800,29.3333],[3.9381,-1.8689,29.4039],[3.8290,-1.9937,29.4435],[3.3568,-1.9817,29.3078],[3.1160,-2.0002,29.2594],[3.4688,-1.4697,29.0438],[3.4038,-1.8888,29.2667],[3.4787,-1.9769,29.3366],[3.5986,-1.9764,29.3685],[3.9396,-2.0151,29.4886],[4.0431,-2.0473,29.5388],[4.2035,-1.8555,29.4785],[4.1378,-2.0919,29.5943],[4.2233,-2.1504,29.6557],[4.5992,-1.8311,29.5979],[4.2962,-2.2205,29.7202],[4.3570,-2.3000,29.7867],[4.4089,-2.3897,29.8565],[4.4552,-2.4940,29.9331],[4.5897,-2.5423,30.0088],[4.4964,-2.6141,30.0175],[4.6111,-2.4830,29.9819],[4.6340,-2.4286,29.9585],[4.6583,-2.3790,29.9384],[0.4432,-2.1587,27.3598],[0.0958,-2.3396,27.0423],[0.3274,-2.0931,27.1844],[0.4432,-2.0361,27.2920],[0.6749,-1.9222,27.5070],[4.7412,-2.2559,29.8969],[4.7116,-2.2931,29.9077],[4.7732,-2.2225,29.8892],[4.8076,-2.1926,29.8847],[4.8444,-2.1667,29.8834],[4.8832,-2.1448,29.8853],[4.9917,-1.8015,29.7261],[4.6079,-1.4181,29.3607],[4.9822,-1.3915,29.4826],[4.6116,-1.2385,29.2577],[4.9778,-1.2132,29.3767],[4.6163,-1.0094,29.1263],[4.9719,-0.9858,29.2417],[4.8050,-0.7894,29.0654],[5.0911,-0.7872,29.1712],[5.3249,-0.9580,29.3642],[5.3751,-0.7836,29.2824],[5.6571,-0.7786,29.3991],[1.3697,2.5738,33.4196],[1.3697,2.6346,33.3284],[1.2539,2.7897,33.3094],[1.2539,2.7269,33.4039],[0.9065,-1.9175,27.7832],[0.4432,-2.2849,27.4342],[0.3274,-2.3486,27.3305],[0.6749,-2.0381,27.5715],[1.1381,-1.7968,27.9948],[0.6749,-2.1576,27.6418],[5.3411,-1.1835,29.5033],[5.3535,-1.3603,29.6124],[4.9242,-2.1266,29.8903],[4.9665,-2.1123,29.8983],[5.0093,-2.1017,29.9088],[5.0955,-2.0893,29.9356],[5.1854,-2.0863,29.9700],[5.3809,-1.7668,29.8631],[5.2798,-2.0910,30.0116],[5.3784,-2.1020,30.0595],[5.4819,-2.1187,30.1138],[5.7398,-1.4868,29.8545],[5.5897,-2.1400,30.1737],[5.7013,-2.1653,30.2388],[5.8159,-2.1938,30.3084],[4.5168,-0.7902,28.9651],[4.2580,-1.0288,29.0182],[4.2427,-1.2593,29.1464],[4.2307,-1.4400,29.2470],[4.2268,-0.7895,28.8703],[0.6749,-2.6171,27.9508],[0.4432,-2.8820,27.8562],[0.3841,-2.9000,27.7926],[0.3274,-2.8427,27.6727],[1.1381,-1.8340,34.2837],[0.9065,-1.9570,34.4940],[1.1381,-1.9352,34.2238],[1.3697,-1.8059,34.0177],[0.0958,-0.7812,35.8154],[-0.0200,-0.9462,35.9066],[0.2116,-0.9074,35.6733],[-0.0103,-0.9554,9.4656],[-0.0103,-2.6102,8.5102],[0.0186,-2.5221,8.4220],[0.0186,-0.9231,9.3452],[3.9351,-0.7874,28.7810],[4.0179,-1.0394,28.9502],[3.7768,-1.0481,28.8855],[0.6749,2.8344,34.1786],[0.9065,2.6749,34.0074],[0.7309,2.9000,34.0500],[0.6217,2.9000,34.1936],[6.1190,-1.0999,35.5799],[5.7225,-1.2151,35.0830],[5.7225,-1.5177,34.8537],[5.7225,-1.6690,34.7390],[0.4432,0.0256,26.7883],[0.2116,-0.1274,26.5462],[0.0958,-0.1306,26.4245],[0.0958,0.0277,26.4228],[5.3260,2.5115,33.2095],[4.5330,2.9000,31.6101],[4.5330,2.1229,33.0180],[3.7470,-1.2800,29.0100],[1.2539,-2.8010,33.2921],[1.1381,-2.8969,33.3647],[1.2374,-2.9000,33.1698],[1.3697,-2.7051,33.2195],[4.2268,0.7895,28.8703],[3.9351,0.7874,28.7810],[1.1381,1.7968,34.3052],[1.3697,1.6762,34.0935],[1.1381,1.9029,34.2431],[0.9065,2.0303,34.4507],[0.6749,2.1576,34.6582],[0.5252,-0.7874,2.9614],[0.5252,-2.1512,3.7488],[0.4108,-2.1859,3.7141],[0.4108,-0.8001,2.9140],[5.3751,0.7836,29.2824],[5.3411,1.1835,29.5033],[5.6571,0.7786,29.3991],[5.7398,1.4868,29.8545],[5.3535,1.3603,29.6124],[4.8317,-1.0097,34.3283],[4.9756,-1.0387,34.4507],[4.9757,1.0387,34.4508],[4.8315,1.0096,34.3281],[0.1307,-0.8642,2.6748],[0.1307,-2.3610,3.5390],[0.0660,-2.4383,3.4617],[0.0660,-0.8925,2.5692],[1.6014,1.5556,33.8818],[1.3697,1.7756,34.0356],[1.3565,2.5115,7.2536],[1.3565,2.4143,7.3978],[1.4940,2.4942,7.2457],[1.3565,2.6086,7.1095],[4.9917,1.8015,29.7261],[5.3809,1.7668,29.8631],[5.1681,2.0863,29.9630],[5.0641,2.0926,29.9250],[5.8159,2.1938,30.3084],[5.6782,2.1599,30.2251],[5.5423,2.1302,30.1470],[4.6841,-2.3339,29.9215],[0.6749,2.1938,27.6638],[0.9065,2.0645,27.8700],[0.6749,2.0800,27.5957],[0.4432,2.2030,27.3854],[0.2116,2.3260,27.1751],[5.2845,2.0914,30.0138],[5.4103,2.1067,30.0759],[5.0165,2.1002,29.9107],[4.9716,2.1109,29.8994],[4.9288,2.1249,29.8911],[4.8875,2.1427,29.8857],[4.8478,2.1646,29.8834],[4.8101,2.1907,29.8845],[4.7757,2.2200,29.8888],[4.7445,2.2522,29.8960],[4.5992,1.8311,29.5979],[4.7163,2.2868,29.9058],[4.6907,2.3235,29.9178],[4.6472,2.4006,29.9470],[4.6124,2.4798,29.9805],[4.5823,2.5647,30.0192],[4.4989,2.6223,30.0231],[4.4605,2.5078,29.9430],[4.4176,2.4073,29.8697],[4.3696,2.3197,29.8024],[4.3162,2.2442,29.7407],[4.2563,2.1793,29.6832],[4.2035,1.8555,29.4785],[4.6079,1.4181,29.3607],[4.2307,1.4400,29.2470],[4.6116,1.2385,29.2577],[4.2427,1.2593,29.1464],[4.6178,0.9331,29.0825],[4.2632,0.9520,28.9755],[4.5168,0.7902,28.9651],[4.0255,0.9623,28.9081],[3.7869,0.9708,28.8440],[3.6417,0.7838,28.6973],[3.5474,0.9774,28.7830],[3.3468,0.7787,28.6193],[3.4976,1.2874,28.9471],[3.2290,1.3900,28.9386],[3.2117,1.9917,29.2774],[1.1381,-0.3738,34.7716],[1.3697,-0.4597,34.5265],[1.3697,-0.3499,34.5311],[1.1381,-0.2564,34.7765],[5.7225,1.3664,34.9683],[5.7225,1.2151,35.0830],[6.1190,1.0999,35.5799],[5.7225,1.5177,34.8537],[4.8050,0.7894,29.0654],[3.9381,1.8689,29.4039],[4.1878,2.1235,29.6286],[4.1096,2.0768,29.5766],[4.0230,2.0399,29.5283],[3.9308,2.0129,29.4847],[3.8341,1.9944,29.4454],[3.7271,1.9824,29.4076],[3.6715,1.8800,29.3333],[3.6043,1.9766,29.3698],[3.4632,1.9774,29.3325],[3.4038,1.8888,29.2667],[3.3850,1.9804,29.3139],[3.3013,1.9851,29.2956],[4.9699,0.9100,29.1966],[5.0911,0.7872,29.1712],[4.9778,1.2132,29.3767],[5.3193,0.8828,29.3178],[2.8160,1.9716,33.0946],[3.0126,1.9716,33.1015],[2.6194,1.9716,33.0878],[2.0296,1.9716,33.0672],[2.2262,1.9716,33.0740],[0.6749,0.1568,27.0340],[0.3274,0.1701,26.6692],[0.4432,0.1657,26.7908],[1.3565,-1.9547,7.9514],[1.2190,-1.9547,8.0076],[1.4940,-2.1229,7.7660],[1.4940,-1.7048,8.0872],[4.9822,1.3915,29.4826],[5.8063,-0.7771,29.4633],[6.1190,-0.7771,29.6000],[5.8880,-1.4947,29.9260],[6.1190,-2.2715,30.4956],[5.7225,-2.2611,30.3656],[5.9207,-2.3056,30.4927],[5.9207,-2.3905,30.6123],[6.1190,-2.5858,30.9928],[5.7225,-2.7175,30.9401],[5.9207,-2.7302,31.0908],[5.7225,-2.9000,31.1700],[5.5242,-2.7047,30.7895],[5.7225,-2.5349,30.7103],[5.9207,-2.5603,30.8515],[0.9440,-2.9000,6.6771],[1.2190,-2.8029,6.8292],[1.0815,-2.8029,6.8373],[0.9440,-2.7057,7.0135],[5.3260,-2.9000,30.8500],[5.2269,-2.4713,30.3573],[5.3260,-2.4840,30.4279],[5.2269,-2.6857,30.5636],[5.3260,-2.2761,30.2168],[5.2269,-2.2570,30.1509],[5.3260,-2.1721,30.1113],[5.2269,-2.1498,30.0477],[5.5242,-2.2166,30.2384],[5.5242,-2.3142,30.3487],[5.1277,-2.1276,29.9841],[5.0286,-2.1053,29.9206],[1.3697,0.0201,27.7628],[1.3697,0.1301,27.7636],[1.6014,0.1212,28.0068],[1.1381,0.0215,27.5191],[5.0286,-2.2189,30.0191],[4.9295,-2.1998,29.9531],[4.8304,-2.1807,29.8872],[4.8304,-2.4205,30.0748],[4.7312,-2.4078,30.0042],[4.6321,-2.6475,30.1118],[4.7312,-2.6539,30.1871],[4.5695,-2.6067,30.0391],[4.5507,-2.6764,30.0730],[4.5330,-2.7516,30.1106],[4.5330,-2.9000,30.2101],[4.9295,-2.9000,30.5300],[4.9295,-2.4332,30.1454],[5.0286,-2.4459,30.2160],[4.9295,-2.6666,30.3377],[5.1277,-2.2379,30.0850],[5.1277,-2.6793,30.4883],[1.1381,2.7580,28.7335],[1.2539,2.6687,28.8111],[1.3697,2.5794,28.8887],[5.0286,-2.6730,30.4130],[6.1190,-2.9000,31.4900],[4.8304,-2.6602,30.2624],[5.1277,-2.4586,30.2867],[5.7225,-2.3524,30.4805],[5.5242,-2.5095,30.5691],[5.3260,-2.6920,30.6389],[4.1955,-2.7119,30.0850],[5.6239,-1.7180,2.9340],[5.5715,-1.8418,2.9881],[5.5715,-1.8042,2.9234],[5.5715,-1.7667,2.8587],[5.6762,-1.6318,2.9446],[5.5191,-1.8904,2.9128],[5.4668,-1.9766,2.9021],[3.8580,-2.8393,30.1972],[4.1955,-2.7746,30.1335],[4.1955,-2.8373,30.1819],[0.1307,2.3610,3.5390],[0.1307,0.8642,2.6748],[0.0660,0.8925,2.5692],[0.0660,2.4383,3.4617],[3.1830,-2.8434,30.2278],[3.5205,-2.8413,30.2125],[0.0186,-0.9231,2.4548],[0.0186,0.9231,2.4548],[3.5205,-2.7827,30.1538],[3.1830,-2.7867,30.1640],[3.5205,-2.7240,30.0952],[3.1830,-2.7301,30.1002],[3.5205,-2.6654,30.0365],[3.1830,-2.6735,30.0365],[3.5205,-2.6067,29.9778],[3.1830,-2.6168,29.9727],[3.5205,-2.5481,29.9192],[3.1830,-2.5602,29.9090],[3.5205,-2.4894,29.8605],[3.1830,-2.5035,29.8452],[3.5205,-2.4308,29.8019],[3.1830,-2.4469,29.7815],[3.5205,-2.3721,29.7432],[3.1830,-2.3903,29.7177],[3.5205,-2.3135,29.6845],[3.1830,-2.3336,29.6540],[3.5205,-2.1961,29.5672],[3.1830,-2.2204,29.5265],[3.5205,-2.0788,29.4499],[3.1830,-2.1071,29.3990],[4.1955,-2.5866,29.9880],[3.8580,-2.7180,30.0901],[4.1955,-2.6492,30.0365],[3.8580,-2.7787,30.1436],[4.1955,-2.4612,29.8911],[3.8580,-2.5966,29.9829],[4.1955,-2.5239,29.9396],[3.8580,-2.6573,30.0365],[4.1955,-2.3358,29.7941],[4.1955,-2.3985,29.8426],[3.8580,-2.4146,29.8222],[1.6014,-2.5036,29.2098],[1.3697,-2.6943,29.0637],[1.6014,-2.4500,29.1227],[1.8330,-2.3172,29.3635],[5.9905,1.3023,3.9732],[6.0952,1.0297,3.9288],[5.9905,1.2898,3.9089],[5.8857,1.5498,3.8889],[5.9905,1.2773,3.8446],[3.8580,-2.4753,29.8758],[3.8580,-2.5360,29.9294],[4.1955,-2.2731,29.7457],[4.1955,-2.1477,29.6487],[3.8580,-2.1719,29.6080],[3.8580,-2.0506,29.5008],[2.5080,-2.1636,29.2971],[1.8330,-2.1229,29.0271],[2.6767,-2.1495,29.3226],[2.8455,-2.1353,29.3481],[2.6767,-2.2567,29.4654],[2.8455,-2.2446,29.4857],[2.6767,-2.3639,29.6082],[2.8455,-2.3538,29.6234],[2.6767,-2.4175,29.6795],[2.8455,-2.4084,29.6923],[2.6767,-2.4711,29.7509],[2.8455,-2.4630,29.7611],[2.6767,-2.5247,29.8223],[2.8455,-2.5177,29.8300],[2.6767,-2.5783,29.8937],[2.8455,-2.5723,29.8988],[2.6767,-2.6319,29.9651],[2.8455,-2.6269,29.9676],[2.6767,-2.6856,30.0365],[2.8455,-2.6815,30.0365],[2.6767,-2.7392,30.1079],[2.8455,-2.7361,30.1053],[2.6767,-2.7928,30.1793],[2.8455,-2.7908,30.1742],[2.6767,-2.8464,30.2507],[2.8455,-2.8454,30.2430],[3.0142,-2.8444,30.2354],[2.1705,-2.1918,29.2462],[2.3392,-2.1777,29.2717],[2.1705,-2.2930,29.4043],[2.3392,-2.2809,29.4246],[2.1705,-2.3942,29.5623],[2.3392,-2.3841,29.5776],[2.1705,-2.4447,29.6413],[2.3392,-2.4357,29.6541],[2.1705,-2.4953,29.7204],[2.3392,-2.4873,29.7306],[2.1705,-2.5459,29.7994],[2.3392,-2.5389,29.8070],[2.1705,-2.5965,29.8784],[2.3392,-2.5904,29.8835],[2.1705,-2.6471,29.9574],[2.3392,-2.6420,29.9600],[2.1705,-2.6977,30.0365],[2.3392,-2.6936,30.0365],[2.1705,-2.7482,30.1155],[2.3392,-2.7452,30.1130],[2.1705,-2.7988,30.1945],[2.3392,-2.7968,30.1894],[2.1705,-2.8494,30.2736],[2.3392,-2.8484,30.2659],[2.5080,-2.8474,30.2583],[2.0017,-2.4043,29.5470],[1.8330,-2.5115,29.7000],[2.0017,-2.3051,29.3839],[2.0017,-2.2060,29.2208],[2.0017,-2.6026,29.8733],[1.8330,-2.7057,30.0365],[2.0017,-2.5034,29.7102],[2.0017,-2.5530,29.7918],[5.8063,0.7771,29.4633],[2.0017,-2.4538,29.6286],[2.0017,-2.8009,30.1996],[1.8330,-2.9000,30.3729],[0.3274,2.7231,34.7182],[0.4432,2.6505,34.6223],[0.3274,2.8427,34.6273],[0.2116,2.7957,34.8141],[2.0017,-2.7017,30.0365],[3.8580,-2.2933,29.7151],[3.8580,-2.3540,29.7687],[3.0142,-2.2325,29.5061],[3.0142,-2.1212,29.3735],[3.0142,-2.3437,29.6387],[3.0142,-2.3994,29.7050],[3.0142,-2.4550,29.7713],[3.0142,-2.5106,29.8376],[3.0142,-2.5662,29.9039],[3.0142,-2.6219,29.9702],[3.0142,-2.6775,30.0365],[3.0142,-2.7331,30.1028],[3.0142,-2.7887,30.1691],[2.0017,-2.8504,30.2812],[1.3565,-2.2201,7.6861],[1.4940,-2.3086,7.5058],[1.2190,-2.2201,7.7423],[2.0017,-2.7513,30.1180],[1.1381,1.8340,28.0163],[1.3697,1.7110,28.2266],[1.1381,1.7273,27.9554],[0.9065,1.8433,27.7414],[2.0017,-2.6521,29.9549],[2.5080,-2.7948,30.1844],[2.5080,-2.7422,30.1104],[2.5080,-2.6896,30.0365],[2.5080,-2.6370,29.9625],[2.5080,-2.5844,29.8886],[2.5080,-2.5318,29.8147],[2.5080,-2.4792,29.7407],[2.5080,-2.4266,29.6668],[2.5080,-2.3740,29.5929],[2.5080,-2.2688,29.4450],[3.1830,-1.3854,28.9250],[1.8330,-0.7771,28.2500],[0.7690,2.1229,3.7771],[0.7690,0.7771,3.0000],[0.6456,0.7797,2.9903],[0.6456,2.1301,3.7699],[6.2000,0.7697,5.3920],[6.2000,0.7697,4.0129],[5.7810,1.8349,5.5040],[5.9905,1.3023,5.4480],[5.3620,2.9000,5.6160],[5.5715,2.3674,5.5600],[5.3620,2.9000,3.8540],[0.4432,0.9991,26.8832],[0.3274,1.0255,26.7693],[0.6749,0.9463,27.1110],[6.1190,2.9000,31.4900],[5.9207,2.7302,31.0908],[5.9207,2.8151,31.2104],[5.7225,2.9000,31.1700],[0.0186,-2.5221,3.3780],[3.8580,2.1113,29.5544],[3.8580,2.0506,29.5008],[3.5205,2.0788,29.4499],[0.9065,-1.0162,34.9424],[1.1381,-0.8406,34.7334],[0.9065,-0.8934,34.9612],[0.6749,-0.9463,35.1890],[6.1476,-0.8816,5.9584],[6.1476,-0.8846,5.8794],[6.1476,-0.8907,5.7216],[6.1476,-0.8755,6.1161],[6.1476,-0.8786,6.0373],[6.1476,-0.8664,6.3529],[6.1476,-0.8725,6.1951],[6.2000,-0.7697,6.0187],[5.7810,1.7863,5.6699],[5.6762,2.0404,5.7001],[5.7810,1.7377,5.8357],[5.8857,1.5321,5.6396],[0.9440,0.7771,8.8000],[1.2190,0.9453,8.6868],[1.0815,0.9453,8.6948],[0.9440,1.1135,8.6057],[0.9065,2.6793,28.2961],[0.9065,2.5808,28.2202],[0.6749,2.6316,27.9617],[0.6749,2.7363,28.0423],[5.9905,1.2780,5.6093],[6.0952,1.0239,5.5790],[5.9905,1.2537,5.7705],[0.9065,-0.1479,35.0228],[1.1381,-0.1390,34.7796],[0.9065,-0.0228,35.0245],[0.6749,-0.0242,35.2681],[0.0660,-2.4383,8.3383],[0.0660,-0.8925,9.2308],[0.9065,0.8878,34.9620],[1.1381,0.8353,34.7340],[0.9065,1.0162,34.9424],[0.6749,0.9403,35.1900],[4.5330,-2.1229,33.0180],[5.3260,-1.9716,34.0579],[5.1277,-1.9716,33.8321],[4.9295,-1.9716,33.6062],[4.7312,-1.9716,33.3804],[4.5330,-2.9000,31.6101],[3.1830,-2.5115,32.3070],[3.9694,1.5177,33.5138],[3.9694,1.2151,33.7665],[4.5330,1.5177,33.5643],[3.9694,1.8203,33.2612],[3.9694,1.6690,33.3875],[0.9065,1.9570,27.8060],[0.6749,1.9594,27.5273],[-0.0200,-1.5953,35.7301],[-0.0200,-1.7622,35.6684],[0.0958,-1.6755,35.5736],[0.0958,-1.5271,35.6283],[5.3620,2.0990,2.8160],[5.5715,1.7667,2.8587],[5.3620,1.3690,2.4160],[5.5715,1.2103,2.5498],[5.7810,1.4344,2.9014],[5.7810,0.6690,2.4660],[5.8857,0.9723,2.7506],[5.9905,0.6840,2.6910],[5.3620,0.6390,2.0160],[6.0952,0.8137,2.8844],[6.0952,0.6915,2.8035],[5.9905,1.1020,2.9440],[6.1476,0.7740,2.9179],[6.1476,0.6952,2.8597],[6.2000,0.7344,2.9514],[6.2000,0.6990,2.9160],[6.2000,0.7697,2.9867],[6.1476,0.8528,2.9760],[6.0952,0.9359,2.9654],[5.9905,0.8930,2.8175],[5.4144,2.5791,3.6046],[5.3620,2.4995,3.3350],[5.4144,2.6261,3.6694],[5.4144,2.6730,3.7343],[5.4668,2.5461,3.7443],[5.4668,2.5899,3.8091],[5.5191,2.4599,3.8191],[5.5715,2.2923,3.7644],[5.6239,2.1999,3.8390],[5.6239,2.1654,3.7744],[5.5715,2.2548,3.6997],[5.6239,2.1310,3.7097],[5.5715,2.2172,3.6350],[5.6239,2.0966,3.6451],[5.5715,2.1797,3.5703],[5.6239,2.0622,3.5804],[5.5715,2.1421,3.5056],[5.6239,2.0278,3.5158],[5.5715,2.1046,3.4409],[5.6239,1.9934,3.4511],[5.5715,2.0671,3.3762],[5.6239,1.9589,3.3865],[5.5715,2.0295,3.3115],[5.6239,1.9245,3.3219],[5.5715,1.9920,3.2468],[5.6239,1.8901,3.2572],[5.5715,1.9169,3.1174],[5.6239,1.8213,3.1279],[5.5715,1.8418,2.9881],[5.6239,1.7524,2.9986],[-0.0103,-0.9554,2.3344],[-0.0103,0.9554,2.3344],[0.6749,-2.8344,28.1214],[0.6749,-2.7269,28.0348],[0.9065,-2.5717,28.2134],[5.6762,1.6631,3.0092],[5.7810,1.4844,3.0304],[5.7810,1.5345,3.1594],[5.8857,1.3433,3.1804],[5.8857,1.3808,3.3092],[5.9905,1.1771,3.3300],[5.9905,1.1896,3.3943],[6.0952,0.9797,3.4150],[6.0952,0.9859,3.4792],[5.9905,1.2147,3.5229],[6.0952,0.9984,3.6077],[6.0952,0.9922,3.5434],[5.9905,1.2272,3.5873],[5.8857,1.4372,3.5024],[5.8857,1.4559,3.5668],[5.7810,1.6596,3.4819],[5.7810,1.6847,3.5464],[5.7286,1.7709,3.4717],[5.7286,1.7990,3.5362],[5.6762,1.8821,3.4614],[5.6762,1.9134,3.5260],[5.4144,2.2037,3.0860],[5.4144,2.2975,3.2156],[5.4144,2.3445,3.2805],[5.4668,2.2395,3.2908],[5.4668,2.2833,3.3556],[5.5191,2.1752,3.3659],[5.5191,2.2158,3.4306],[5.4668,2.0204,2.9669],[5.4144,2.1098,2.9563],[5.4668,2.1081,3.0965],[5.4668,2.1957,3.2260],[5.5191,2.0938,3.2364],[5.5191,2.1345,3.3012],[5.8857,1.3057,3.0515],[5.7286,1.5738,3.0198],[1.4940,-2.9000,5.2850],[1.6081,-2.8472,5.2643],[1.7222,-2.8319,5.2561],[1.9505,-2.8012,5.2397],[6.0952,0.9484,3.0938],[5.9905,1.1271,3.0727],[6.0952,0.9609,3.2223],[6.2000,0.7697,3.4998],[6.0952,1.0110,3.7361],[6.0952,-0.9874,6.0558],[0.9440,-2.8000,5.1850],[0.9440,-2.9000,5.2850],[0.7690,-2.9000,5.2850],[0.7690,-2.8000,5.1850],[6.0952,1.0047,3.6719],[5.9905,1.2647,3.7802],[6.0952,1.0235,3.8646],[6.0952,1.0172,3.8004],[5.9905,1.2522,3.7159],[5.8857,1.4935,3.6957],[5.8857,1.4747,3.6313],[5.7810,1.7097,3.6109],[5.7810,1.8349,3.9335],[0.6749,2.6171,34.3492],[0.4432,2.7675,34.5346],[5.6762,2.0699,3.8490],[5.5715,2.3674,3.8937],[0.9065,-1.8433,34.5586],[0.6749,-1.9594,34.7727],[1.3697,-1.7110,34.0734],[1.1381,-1.7273,34.3446],[5.7286,1.9117,3.7944],[5.7286,1.9398,3.8590],[5.7810,1.8098,3.8690],[5.7810,1.7848,3.8045],[5.7286,1.8835,3.7299],[5.7810,1.7598,3.7399],[5.7286,1.8554,3.6653],[5.7810,1.7347,3.6754],[5.7286,1.8272,3.6008],[5.4144,2.7199,3.7991],[5.5715,2.3299,3.8290],[1.4940,1.2867,8.4085],[1.4940,0.7771,8.8000],[2.4070,1.4500,8.1240],[1.4940,2.1229,7.7660],[1.4940,1.7048,8.0872],[5.8857,1.5310,3.8245],[5.8857,1.5122,3.7601],[0.5252,0.7874,2.9614],[0.5252,2.1512,3.7488],[0.9440,2.1229,8.0229],[1.2190,2.2201,7.7423],[1.0815,2.2201,7.7985],[0.9440,2.3172,7.6865],[1.0815,2.5115,7.3179],[0.9440,2.5115,7.3500],[1.0815,2.4143,7.4781],[1.0815,2.6086,7.1577],[1.2190,2.5115,7.2857],[5.4144,2.4383,3.4101],[5.4144,2.4853,3.4750],[5.4668,2.3709,3.4852],[5.4668,2.4147,3.5499],[5.5191,2.2972,3.5601],[5.5191,2.3379,3.6249],[1.7222,2.4912,5.1116],[1.4940,2.7500,5.2350],[1.9505,2.5049,5.1038],[1.7222,2.7637,5.2272],[1.7222,2.6274,5.1694],[5.4144,2.3914,3.3453],[5.4668,2.3271,3.4204],[5.4144,2.5322,3.5398],[5.4668,2.4585,3.6147],[5.4668,2.5023,3.6795],[5.5191,2.3785,3.6896],[5.6762,1.7257,3.1384],[5.7286,1.6301,3.1489],[5.6762,1.7883,3.2676],[5.7286,1.6864,3.2780],[5.7810,1.5845,3.2884],[5.6762,1.8195,3.3322],[5.7286,1.7146,3.3426],[5.7810,1.6096,3.3529],[5.8857,1.3996,3.3736],[5.6762,1.8508,3.3968],[5.7286,1.7427,3.4071],[5.7810,1.6346,3.4174],[5.8857,1.4184,3.4380],[5.9905,1.2022,3.4586],[5.6762,1.9447,3.5906],[5.6762,1.9760,3.6552],[5.6762,2.0073,3.7198],[5.6762,2.0386,3.7844],[5.5191,2.4192,3.7543],[5.5191,2.2565,3.4954],[5.5191,2.0125,3.1070],[5.5191,1.9311,2.9775],[5.9905,1.1521,3.2013],[6.0952,0.9734,3.3508],[5.9905,1.2397,3.6516],[1.2190,-2.7000,5.1850],[1.3565,-2.7750,5.2350],[1.1502,-2.8125,5.2350],[5.1148,-1.0524,34.5821],[5.1148,1.0524,34.5821],[5.4144,2.3571,6.3843],[5.3620,2.1229,7.0160],[5.4144,2.3116,6.4713],[5.4144,2.2660,6.5582],[5.4668,2.1663,6.5379],[5.4668,2.1238,6.6242],[5.5191,2.0271,6.6034],[5.5191,1.9876,6.6892],[5.5715,1.8939,6.6677],[5.5715,1.8575,6.7529],[5.6239,1.7668,6.7309],[5.6239,1.7334,6.8155],[5.6762,1.6458,6.7929],[5.5715,1.7846,6.9233],[5.7810,1.4463,6.8307],[5.7810,1.4706,6.7477],[5.8857,1.2954,6.7025],[5.7810,1.4949,6.6648],[5.8857,1.3136,6.6208],[5.7810,1.5192,6.5819],[5.8857,1.3318,6.5390],[5.7810,1.5435,6.4990],[5.8857,1.3500,6.4572],[5.7810,1.5677,6.4161],[5.8857,1.3682,6.3755],[5.7810,1.5920,6.3332],[5.8857,1.3864,6.2937],[5.7810,1.6163,6.2503],[5.8857,1.4047,6.2119],[5.7810,1.6406,6.1673],[5.8857,1.4229,6.1302],[5.7810,1.6649,6.0844],[5.8857,1.4411,6.0484],[5.7810,1.6892,6.0015],[5.8857,1.4593,5.9666],[5.8857,1.4957,5.8031],[5.4668,2.5487,5.7607],[5.4144,2.6758,5.7759],[0.9065,-0.8878,27.3380],[1.1381,-0.8353,27.5660],[0.9065,-1.0162,27.3576],[0.6749,-0.9403,27.1100],[5.4144,2.5847,5.9497],[5.4668,2.4637,5.9334],[5.4668,2.3787,6.1061],[5.5191,2.2638,6.0887],[5.5191,2.2244,6.1745],[5.5715,2.1125,6.1565],[5.5715,2.0760,6.2417],[5.6239,1.9672,6.2231],[5.6239,1.9338,6.3077],[5.6762,1.8280,6.2886],[5.6762,1.7976,6.3726],[0.0958,2.3875,27.0700],[0.4432,2.0755,27.3133],[0.2116,2.1916,27.0993],[0.0958,2.2496,26.9923],[5.6239,2.1675,5.7153],[5.5715,2.2946,5.7304],[5.6239,2.1007,5.8846],[5.5715,2.2217,5.9008],[5.6239,2.0340,6.0538],[5.5715,2.1489,6.0713],[5.6239,2.0006,6.1385],[5.7810,1.0922,7.1068],[5.3620,0.7771,8.0500],[5.9905,0.7185,7.0495],[0.9065,0.1479,27.2772],[1.1381,0.1390,27.5204],[0.9065,0.0228,27.2755],[0.6749,0.0242,27.0319],[5.9905,1.2294,5.9318],[5.9905,1.2173,6.0124],[5.9905,1.2052,6.0930],[5.9905,1.1930,6.1736],[5.9905,1.1809,6.2542],[5.9905,1.1687,6.3349],[5.9905,1.1566,6.4155],[5.9905,1.1444,6.4961],[5.9905,1.1323,6.5767],[5.9905,1.1202,6.6573],[5.9905,1.1080,6.7380],[6.0952,1.0117,5.7379],[6.2000,0.7697,6.0187],[3.5752,-2.4141,4.8196],[3.3200,-2.9000,5.2850],[3.3200,-2.4019,5.0317],[3.3200,-1.9039,4.7783],[3.1829,-0.7771,28.5785],[1.8330,0.7771,28.2500],[3.1829,0.7771,28.5785],[3.3200,0.6390,4.1350],[3.3200,1.2714,4.4567],[3.8305,1.2958,3.9465],[4.3410,1.3202,3.4363],[6.0952,0.9996,5.8969],[6.0952,0.9935,5.9764],[6.0952,0.9631,6.3737],[6.2000,0.7697,6.6453],[6.0952,0.9753,6.2148],[6.0952,0.9692,6.2943],[6.0952,0.9449,6.6122],[6.0952,0.9389,6.6916],[6.0952,0.9571,6.4532],[6.0952,0.9510,6.5327],[5.4668,1.9963,6.8833],[5.5191,1.9087,6.8607],[5.5715,1.8211,6.8381],[5.5191,1.9481,6.7749],[5.4144,2.0839,6.9059],[5.4144,2.1294,6.8190],[5.4668,2.0388,6.7970],[5.5191,2.4217,5.7456],[5.9905,-0.9133,6.8937],[6.1476,-0.7039,6.7994],[5.7810,-0.7380,7.3830],[5.6762,1.9797,5.8683],[5.6762,1.9190,6.0364],[5.6762,1.8887,6.1204],[5.6762,1.8583,6.2045],[5.4144,2.4481,6.2105],[5.4144,2.4026,6.2974],[5.4668,2.2938,6.2788],[5.4668,2.2513,6.3652],[5.5191,2.1454,6.3460],[5.5191,2.1060,6.4318],[5.5715,2.0032,6.4121],[5.5715,1.9668,6.4973],[5.6239,1.8670,6.4770],[5.6239,1.8336,6.5616],[5.6762,1.7369,6.5407],[5.6762,1.7065,6.6248],[5.4144,2.4937,6.1236],[5.4668,2.3362,6.1925],[1.3697,-1.3875,28.0470],[1.1381,-1.5912,27.8811],[1.1381,-1.4871,27.8267],[1.3697,-1.2902,27.9960],[5.4668,2.2088,6.4515],[5.4144,2.1750,6.7320],[5.4144,2.2205,6.6451],[5.4668,2.0813,6.7106],[5.5715,2.0396,6.3269],[5.6239,1.9004,6.3923],[5.6762,1.7673,6.4567],[5.5715,1.9303,6.5825],[5.6239,1.8002,6.6463],[5.6762,1.6762,6.7089],[5.5191,2.0665,6.5176],[5.5191,2.1849,6.2603],[5.5191,2.3427,5.9171],[6.0952,0.9874,6.0558],[6.0952,0.9814,6.1353],[5.9905,0.9133,6.8937],[6.2000,0.6990,6.7160],[1.2539,-2.7897,28.9906],[1.2539,-2.7269,28.8961],[1.3697,-2.5738,28.8804],[1.3697,-2.6346,28.9716],[0.2116,-1.6140,26.8305],[0.0958,-1.7966,26.7752],[-0.0200,-1.9063,26.6906],[4.5330,-1.5177,33.5643],[4.7312,-1.8203,33.5133],[4.7312,-1.6690,33.6463],[4.7312,-1.5177,33.7792],[0.9440,-0.7771,8.8000],[0.9440,-1.1135,8.6057],[1.0815,-0.9453,8.6948],[1.2190,-0.9453,8.6868],[5.1277,-1.2151,34.4603],[5.3260,-1.2151,34.6678],[4.9295,-1.2151,34.2527],[1.8330,1.1135,33.5558],[2.0296,1.2151,33.5219],[2.0296,1.5177,33.3400],[2.0296,1.6690,33.2491],[0.6456,2.1301,8.0301],[0.6456,0.7797,8.8097],[0.7690,0.7771,8.8000],[0.7690,2.1229,8.0229],[5.5715,-1.7846,6.9233],[5.3620,-0.7771,8.0500],[5.3620,-2.1229,7.0160],[5.7810,-1.0922,7.1068],[5.9905,-1.1080,6.7380],[6.2000,-0.7697,6.6453],[6.2000,-0.6990,6.7160],[5.4144,-2.4026,6.2974],[5.3620,-2.9000,5.6160],[5.4668,-2.3787,6.1061],[5.4144,-2.4481,6.2105],[5.4144,-2.4937,6.1236],[5.4668,-2.4637,5.9334],[5.5191,-2.3427,5.9171],[5.5191,-2.4217,5.7456],[5.5715,-2.2946,5.7304],[5.6239,-2.1675,5.7153],[5.6762,-2.0404,5.7001],[5.6239,-2.1007,5.8846],[5.6762,-1.9797,5.8683],[5.6239,-2.0340,6.0538],[5.6762,-1.9190,6.0364],[5.6239,-2.0006,6.1385],[5.6762,-1.8887,6.1204],[5.6239,-1.9672,6.2231],[5.6762,-1.8583,6.2045],[5.6239,-1.9338,6.3077],[5.6762,-1.8280,6.2886],[5.6239,-1.9004,6.3923],[5.6762,-1.7976,6.3726],[5.6239,-1.8336,6.5616],[5.6762,-1.7369,6.5407],[5.6239,-1.7668,6.7309],[5.6762,-1.6762,6.7089],[5.7810,-1.4463,6.8307],[5.4668,-2.0388,6.7970],[5.4144,-2.1294,6.8190],[5.4144,-2.3571,6.3843],[5.4144,-2.3116,6.4713],[5.4144,-2.2205,6.6451],[4.5330,-0.9125,34.1107],[4.6839,-0.9670,34.2149],[4.6837,0.9670,34.2148],[4.5330,0.9125,34.1107],[5.4668,-2.1238,6.6242],[5.4668,-2.2088,6.4515],[5.5191,-2.1060,6.4318],[5.5191,-2.1454,6.3460],[5.5715,-2.0396,6.3269],[5.5715,-2.0760,6.2417],[5.8857,-1.3136,6.6208],[3.8305,1.9526,4.2878],[3.5752,2.4141,4.8196],[3.8305,2.9000,4.9273],[4.0857,2.4385,4.3954],[5.7810,-1.5435,6.4990],[5.7810,-1.5920,6.3332],[5.7810,-1.6163,6.2503],[5.7810,-1.6406,6.1673],[5.7810,-1.6649,6.0844],[5.7810,-1.6892,6.0015],[5.7810,-1.7377,5.8357],[5.7810,-1.7863,5.6699],[5.4144,-2.3914,3.3453],[5.4668,-2.2833,3.3556],[5.4144,-2.4383,3.4101],[5.4144,-2.4853,3.4750],[5.4144,-2.5791,3.6046],[5.3620,-2.4995,3.3350],[5.4144,-2.2037,3.0860],[5.4144,-2.2506,3.1508],[5.4144,-2.2975,3.2156],[5.4144,-2.3445,3.2805],[0.6749,-2.8390,34.1748],[0.6217,-2.9000,34.1936],[0.7309,-2.9000,34.0500],[0.9065,-2.6793,34.0039],[5.7810,-1.8349,5.5040],[5.5715,-2.3674,5.5600],[6.0952,-0.9510,6.5327],[6.0952,-0.9389,6.6916],[0.6749,1.3232,35.0736],[0.9065,1.1319,34.8973],[0.9065,1.2469,34.8499],[0.6749,1.4454,35.0232],[5.8857,-1.3500,6.4572],[5.9905,-1.1566,6.4155],[5.9905,-1.1809,6.2542],[5.8857,-1.3864,6.2937],[5.9905,-1.1930,6.1736],[5.8857,-1.4047,6.2119],[5.9905,-1.2052,6.0930],[5.8857,-1.4229,6.1302],[5.9905,-1.2173,6.0124],[5.8857,-1.4411,6.0484],[5.9905,-1.2294,5.9318],[5.8857,-1.4593,5.9666],[5.9905,-1.2537,5.7705],[5.8857,-1.4957,5.8031],[5.9905,-1.2780,5.6093],[5.8857,-1.5321,5.6396],[5.9905,-1.3023,5.4480],[6.1476,-0.8604,6.5107],[6.0952,-0.9753,6.2148],[6.0952,-0.9814,6.1353],[6.2000,-0.7697,5.3920],[6.0952,-0.9935,5.9764],[6.0952,-1.0239,5.5790],[6.1476,-0.8968,5.5638],[6.0952,-1.0117,5.7379],[6.0952,-0.9996,5.8969],[5.4668,-2.5487,5.7607],[5.4144,-2.6758,5.7759],[5.9905,-0.6840,2.6910],[5.7810,-0.6690,2.4660],[6.0952,-0.6915,2.8035],[6.1476,-0.6953,2.8597],[6.2000,-0.6990,2.9160],[6.1190,-2.1229,34.8540],[5.7225,-1.9716,34.5096],[5.5242,-1.9716,34.2838],[5.4144,-2.5847,5.9497],[5.5715,-1.8575,6.7529],[5.5715,-1.9303,6.5825],[1.0815,1.1135,8.5897],[1.2190,1.1135,8.5736],[1.0815,1.2818,8.4845],[5.7810,-1.4949,6.6648],[5.5715,-2.3674,3.8937],[5.7810,-1.8349,3.9335],[5.3620,-2.9000,3.8540],[5.4668,-2.2938,6.2788],[5.4668,-2.3362,6.1925],[5.5191,-2.2244,6.1745],[5.5191,-2.2638,6.0887],[5.5715,-2.1489,6.0713],[5.5715,-2.2217,5.9008],[5.4668,-2.2513,6.3652],[5.5715,-2.0032,6.4121],[5.5715,-2.1125,6.1565],[3.8305,-2.9000,4.9273],[3.8305,-1.9526,4.2878],[4.0857,-2.4385,4.3954],[5.5191,-2.1849,6.2603],[5.5191,-2.0271,6.6034],[5.5191,-1.9481,6.7749],[6.0952,-0.9631,6.3737],[5.9905,-1.1323,6.5767],[5.3620,-2.0990,2.8160],[5.4144,-2.1098,2.9563],[5.4668,-2.0204,2.9669],[5.4144,-2.1567,3.0212],[6.1190,2.5858,30.9928],[5.7225,2.5349,30.7103],[5.9207,2.5603,30.8515],[5.9207,2.3905,30.6123],[5.6239,-1.7524,2.9986],[5.5715,-1.8793,3.0527],[5.6239,-1.7869,3.0633],[5.5715,-1.9169,3.1174],[5.6239,-1.8213,3.1279],[5.5715,-1.9544,3.1821],[5.6239,-1.8557,3.1926],[5.5715,-1.9920,3.2468],[5.6239,-1.8901,3.2572],[5.5715,-2.0295,3.3115],[5.6239,-1.9245,3.3219],[5.5715,-2.0671,3.3762],[5.6239,-1.9589,3.3865],[5.5715,-2.1046,3.4409],[5.6239,-1.9934,3.4511],[5.5715,-2.1421,3.5056],[5.6239,-2.0278,3.5158],[5.5715,-2.2172,3.6350],[5.6239,-2.0966,3.6451],[5.5715,-2.2923,3.7644],[5.6239,-2.1654,3.7744],[5.6762,-2.0386,3.7844],[1.8330,-2.1229,32.9729],[3.0126,-1.8203,33.2104],[2.8160,-1.8203,33.1999],[2.2262,-1.8203,33.1686],[2.0296,-1.8203,33.1581],[2.6194,-1.8203,33.1895],[2.4228,-1.8203,33.1790],[5.7810,-1.7347,3.6754],[5.8857,-1.4935,3.6957],[5.7810,-1.7848,3.8045],[5.8857,-1.4559,3.5668],[5.9905,-1.2272,3.5873],[5.9905,-1.2147,3.5229],[6.0952,-0.9922,3.5434],[6.0952,-0.9859,3.4792],[6.0952,-0.9734,3.3508],[6.0952,-0.9797,3.4150],[5.9905,-1.1896,3.3943],[5.9905,-1.1771,3.3300],[5.8857,-1.3996,3.3736],[5.8857,-1.3808,3.3092],[5.7810,-1.6096,3.3529],[5.7810,-1.5845,3.2884],[5.7286,-1.7146,3.3426],[5.7286,-1.6864,3.2780],[5.6762,-1.8195,3.3322],[5.6762,-1.7883,3.2676],[5.4668,-2.3271,3.4204],[5.5191,-2.1752,3.3659],[5.5191,-2.1345,3.3012],[5.4668,-2.5461,3.7443],[5.4144,-2.6730,3.7343],[5.4668,-2.4585,3.6147],[5.4668,-2.3709,3.4852],[5.5191,-2.2565,3.4954],[5.5191,-2.2158,3.4306],[5.7286,-1.9117,3.7944],[5.8857,-1.5310,3.8245],[1.0815,-1.1135,8.5897],[1.2190,-1.1135,8.5736],[1.0815,-1.2818,8.4845],[5.9905,-1.3023,3.9732],[5.9905,-1.2773,3.8446],[6.0952,-1.0235,3.8646],[5.9905,-1.2522,3.7159],[6.0952,-1.0110,3.7361],[6.2000,-0.7697,3.4998],[6.2000,-0.7697,4.0129],[6.0952,-0.9609,3.2223],[6.2000,-0.7697,2.9867],[3.3200,2.9000,5.2850],[3.3200,1.9039,4.7783],[6.0952,-0.9672,3.2865],[6.0952,-0.9484,3.0938],[6.0952,-0.9546,3.1581],[5.9905,-1.1396,3.1370],[5.9905,-1.1521,3.2013],[5.8857,-1.3433,3.1804],[5.8857,-1.3621,3.2448],[5.7810,-1.5595,3.2239],[6.0952,-0.9421,3.0296],[6.0952,-0.9359,2.9654],[6.1476,-0.8528,2.9760],[1.1381,1.4871,34.4733],[1.3697,1.2902,34.3040],[1.3697,1.3875,34.2530],[1.1381,1.5912,34.4189],[5.9905,-1.1145,3.0084],[5.9905,-1.1271,3.0727],[5.8857,-1.3057,3.0515],[5.8857,-1.3245,3.1159],[5.7810,-1.5094,3.0949],[5.7810,-1.5345,3.1594],[5.7286,-1.6301,3.1489],[5.7286,-1.6582,3.2134],[5.6762,-1.7570,3.2030],[5.9905,-1.1020,2.9440],[5.8857,-1.2870,2.9871],[5.7810,-1.4844,3.0304],[5.7286,-1.6019,3.0843],[5.6762,-1.7257,3.1384],[5.7810,-1.4344,2.9014],[5.4144,-2.0629,2.8915],[5.7810,-1.4594,2.9659],[5.7286,-1.5738,3.0198],[5.6762,-1.6944,3.0738],[5.7286,-1.5456,2.9552],[5.4668,-2.1957,3.2260],[5.4668,-2.1519,3.1613],[5.5191,-2.0531,3.1717],[5.5191,-2.0125,3.1070],[5.4668,-2.2395,3.2908],[5.4668,-2.1081,3.0965],[5.4668,-2.0643,3.0317],[5.5191,-1.9718,3.0422],[5.6762,-1.9760,3.6552],[5.7286,-1.8554,3.6653],[5.6762,-1.9134,3.5260],[5.7286,-1.7990,3.5362],[5.7810,-1.6847,3.5464],[5.6762,-1.8821,3.4614],[5.7286,-1.7709,3.4717],[5.7810,-1.6596,3.4819],[5.8857,-1.4372,3.5024],[5.6762,-1.8508,3.3968],[5.7286,-1.7427,3.4071],[5.7810,-1.6346,3.4174],[5.8857,-1.4184,3.4380],[5.9905,-1.2022,3.4586],[5.6762,-1.6631,3.0092],[5.5191,-1.9311,2.9775],[5.5191,-2.0938,3.2364],[5.5191,-2.3379,3.6249],[5.5191,-2.4192,3.7543],[6.0952,-0.9985,3.6077],[5.9905,-1.1646,3.2656],[1.4940,2.3086,7.5058],[1.3565,2.2201,7.6861],[5.3620,-0.6390,2.0160],[5.5715,-1.2103,2.5498],[5.7810,-1.0517,2.6837],[0.9440,2.9000,6.6771],[0.9440,2.7057,7.0135],[1.0815,2.8029,6.8373],[1.2190,2.8029,6.8292],[5.8857,-0.9723,2.7506],[5.9905,-0.8930,2.8175],[6.0952,-0.8137,2.8844],[6.1476,-0.7740,2.9179],[6.2000,-0.7344,2.9514],[1.3697,0.0949,34.5368],[1.1381,0.1014,34.7802],[1.3697,-0.0201,34.5372],[1.6014,-0.0187,34.2936],[0.2111,0.8390,9.0311],[0.2111,-0.8390,9.0311],[0.3052,-0.8174,8.9507],[0.3052,0.8174,8.9507],[4.3410,2.0014,3.7972],[4.8515,2.0502,3.3066],[4.8515,1.3446,2.9262],[1.0815,-1.4500,8.3793],[0.9440,-1.4500,8.4115],[1.0815,-1.6182,8.2742],[1.2190,-1.4500,8.3472],[1.3697,2.6943,33.2364],[1.2218,2.9000,33.2002],[1.1381,2.8851,33.3825],[4.3410,2.9000,4.5695],[4.8515,2.9000,4.2118],[4.5962,2.4629,3.9713],[1.8364,-2.2323,4.9881],[2.1787,-1.8646,4.7913],[1.9505,-2.3073,5.0131],[4.8515,2.4751,3.7592],[0.4432,-1.2682,26.9553],[0.3274,-1.3022,26.8434],[0.6749,-1.2000,27.1790],[3.3200,-2.9000,6.0690],[3.3200,-2.1229,7.4690],[3.3200,-2.3930,6.9824],[3.1830,2.0505,29.3352],[3.1160,2.0002,29.2594],[2.5080,2.1110,29.2232],[2.8455,2.0807,29.2792],[3.0142,2.0656,29.3072],[2.6767,2.0958,29.2512],[4.3410,1.4500,7.7490],[3.3200,0.7771,8.4610],[3.3200,2.1229,7.4690],[3.9694,-1.8203,33.2612],[3.9694,-1.2151,33.7665],[3.9694,-1.3664,33.6402],[3.9694,-1.5177,33.5138],[3.4058,-1.5177,33.4633],[4.3410,-1.4500,7.7490],[3.3200,-0.7771,8.4610],[4.5330,2.9000,30.2101],[4.5330,2.7516,30.1106],[4.1955,2.7746,30.1335],[3.5205,2.7827,30.1538],[3.1830,2.7867,30.1640],[3.8580,2.7787,30.1436],[0.7690,-0.7771,3.0000],[0.7690,-2.1229,3.7771],[0.6456,-2.1301,3.7699],[0.6456,-0.7797,2.9903],[4.3410,-2.9000,4.5695],[4.3410,-2.0014,3.7972],[4.8515,-2.0502,3.3066],[4.5962,-2.4629,3.9713],[0.2116,0.9074,26.6267],[-0.0200,0.9462,26.3934],[0.0958,0.9303,26.5107],[0.2116,1.0519,26.6554],[4.8515,-2.4751,3.7592],[4.8304,2.7801,30.3562],[4.9293,2.6666,30.3376],[4.8304,2.6602,30.2624],[4.7312,2.6539,30.1871],[4.8515,-2.9000,4.2118],[3.8305,-1.2958,3.9465],[3.3200,-1.2714,4.4567],[3.3200,-0.6390,4.1350],[4.3410,-1.3202,3.4363],[3.8168,-1.2163,33.7463],[3.9628,-1.1678,33.8052],[4.8515,-1.3446,2.9262],[5.3620,-1.3690,2.4160],[3.2059,-1.8308,4.7428],[3.2059,-2.3654,5.0139],[3.2059,-2.6327,5.1495],[0.4108,0.8001,8.8860],[0.4108,-0.8001,8.8860],[0.5252,-0.7874,8.8386],[0.5252,0.7874,8.8386],[2.9776,-2.6633,5.1659],[3.0918,-2.3960,5.0303],[3.0918,-2.6480,5.1577],[2.9776,-2.4267,5.0467],[3.0918,-1.8921,4.7756],[2.9776,-1.9533,4.8084],[3.0918,-1.3881,4.5209],[2.9776,-1.4800,4.5702],[2.7494,-1.6639,4.6686],[2.8635,-1.5719,4.6194],[2.7494,-2.0759,4.8741],[2.6352,-2.1372,4.9069],[2.6352,-2.5186,5.0959],[2.4070,-2.5799,5.1288],[2.4070,-2.7399,5.2069],[2.1787,-2.7706,5.2233],[1.7222,-2.7637,5.2272],[1.6081,-2.7944,5.2436],[1.7222,-2.6274,5.1694],[1.1381,0.6078,27.5438],[1.1381,0.4909,27.5352],[0.9065,0.3976,27.2879],[0.9065,0.5221,27.2969],[1.7222,-2.4912,5.1116],[1.6081,-2.6887,5.2022],[1.6081,-2.5831,5.1608],[1.7222,-2.3549,5.0537],[3.2059,-1.2962,4.4717],[1.4940,-2.7500,5.2350],[2.8635,-1.1293,4.3975],[2.4070,-1.6195,4.6600],[2.6352,-1.7558,4.7178],[2.1787,-2.1235,4.9147],[2.4070,-1.9396,4.8163],[2.1787,-2.3823,5.0381],[1.9505,-2.5049,5.1038],[1.9505,-2.7024,5.1944],[0.4108,-2.1859,8.0859],[0.5252,-2.1512,8.0512],[1.4940,-2.6000,5.1850],[2.8635,-2.4573,5.0631],[2.8635,-2.6787,5.1741],[2.7494,-2.6940,5.1823],[2.7494,-2.4880,5.0795],[2.8635,-2.0146,4.8413],[2.6352,-2.7093,5.1905],[6.1190,0.7771,29.6000],[2.4070,-2.2597,4.9725],[2.1787,-2.6412,5.1616],[2.8635,-2.5115,6.8821],[2.4070,-2.9000,6.3730],[1.3697,-1.7756,28.2644],[1.1381,-1.9029,28.0569],[1.3697,-1.6762,28.2065],[1.6014,-1.5556,28.4182],[1.4940,-2.6971,6.9614],[2.1787,-2.5115,7.0518],[1.4940,-2.9000,6.6771],[1.9505,-2.5115,7.1084],[1.4940,-0.7771,8.8000],[2.4070,-1.4500,8.1240],[5.7225,-1.8203,34.6243],[1.6014,2.7131,32.7380],[1.8330,2.1229,33.2729],[1.7231,2.9000,32.1481],[1.6014,2.8193,32.5519],[0.4432,1.1357,26.9114],[0.4108,2.1859,8.0859],[0.5252,2.1512,8.0512],[3.2059,2.5115,6.7973],[2.8635,2.5115,6.8821],[1.4940,2.9000,6.6771],[1.4940,2.6971,6.9614],[1.9505,2.5115,7.1084],[2.7494,1.6639,4.6686],[2.8635,2.0146,4.8413],[2.8635,1.5719,4.6194],[2.9776,1.4800,4.5702],[2.8635,1.1292,4.3975],[2.6352,1.7558,4.7178],[3.0918,1.3881,4.5209],[4.9291,2.4331,30.1451],[4.8304,2.4205,30.0748],[4.7312,2.4078,30.0042],[-0.0200,2.5570,35.2712],[0.1247,2.7272,34.9764],[0.2554,2.9000,34.6771],[1.4940,-1.2867,8.4085],[2.4070,2.9000,6.3730],[3.3200,2.9000,6.0690],[3.0918,1.8921,4.7756],[3.0918,2.3960,5.0303],[2.9776,1.9533,4.8084],[2.9776,2.4267,5.0467],[2.8635,2.4573,5.0631],[0.1307,0.8642,9.1252],[0.1307,-0.8642,9.1252],[2.7494,2.4880,5.0795],[2.6352,2.5186,5.0959],[2.6352,2.1372,4.9069],[2.4070,2.2597,4.9725],[2.4070,1.9396,4.8163],[2.1787,2.1235,4.9147],[2.1787,1.8646,4.7913],[1.9505,2.1097,4.9225],[1.9505,2.3073,5.0131],[1.8364,2.2323,4.9881],[1.4940,2.6000,5.1850],[5.8809,-1.0872,35.3433],[5.6343,-1.0751,35.0983],[5.6182,1.0743,35.0823],[5.3790,-1.0635,34.8446],[1.9505,2.7024,5.1944],[1.4940,2.9000,5.2850],[2.4070,2.5799,5.1288],[2.1787,2.6412,5.1616],[0.9065,1.1371,27.4048],[1.1381,1.0686,27.6285],[0.9065,1.0162,27.3576],[0.6749,1.2057,27.1811],[2.1787,2.3823,5.0381],[2.4070,1.6195,4.6600],[2.7494,2.0759,4.8741],[0.5647,2.9000,28.0313],[0.6496,2.9000,28.1432],[0.6749,2.8390,28.1252],[0.4432,2.8919,27.8643],[0.2111,0.8390,2.7689],[0.2111,-0.8390,2.7689],[1.0815,-2.7500,5.1850],[1.0127,-2.8375,5.2350],[0.2116,2.4524,27.2515],[0.3274,2.3877,27.3546],[0.0958,2.5170,27.1484],[0.2111,-2.2921,8.1921],[0.3052,-2.2333,8.1333],[0.7690,2.8000,5.1850],[0.9440,2.8000,5.1850],[1.0815,2.7500,5.1850],[1.2190,2.7000,5.1850],[1.3565,2.7750,5.2350],[1.2190,2.8000,5.2350],[0.9065,2.2754,28.0041],[0.9065,2.3787,28.0742],[1.1381,2.3295,28.3309],[1.1381,2.2325,28.2649],[1.0127,2.8375,5.2350],[1.1502,2.8125,5.2350],[0.9440,2.9000,5.2850],[1.2190,2.4143,7.4379],[1.3565,2.3172,7.5419],[1.0815,2.3172,7.6383],[1.0815,2.7057,6.9975],[1.2190,2.6086,7.1336],[1.2190,2.3172,7.5901],[1.3565,2.7057,6.9653],[1.2190,2.7057,6.9814],[1.3565,2.8029,6.8212],[1.3565,0.9453,8.6788],[1.3565,1.1135,8.5575],[1.2190,1.2818,8.4604],[1.0815,1.4500,8.3793],[1.0815,1.6182,8.2742],[0.9440,1.7865,8.2172],[0.9440,1.4500,8.4115],[1.2190,1.9547,8.0076],[1.0815,1.9547,8.0639],[1.2190,1.7865,8.1208],[1.3565,1.7865,8.0726],[1.3565,1.9547,7.9514],[1.3565,1.6182,8.1939],[1.3565,1.4500,8.3151],[0.4432,-1.1357,26.9114],[0.2116,-1.3363,26.7316],[1.2190,1.4500,8.3472],[1.3565,1.2818,8.4363],[1.2190,1.6182,8.2340],[1.0815,1.7865,8.1690],[5.3260,-2.5115,33.2095],[6.1190,-2.9000,33.3561],[0.9440,-2.1229,8.0229],[1.3565,-1.6182,8.1939],[1.2190,-1.6182,8.2340],[1.3565,-1.7865,8.0726],[1.3565,-1.4500,8.3151],[0.9440,-1.7865,8.2172],[1.0815,-1.7865,8.1690],[1.0815,-1.9547,8.0639],[-0.0200,0.9462,35.9066],[0.0958,0.9167,35.7919],[0.2116,0.8941,35.6757],[0.0958,1.0716,35.7600],[1.2190,-1.2818,8.4604],[1.3565,-0.9453,8.6788],[1.3565,-1.1135,8.5575],[1.3565,-1.2818,8.4363],[1.2190,-1.7865,8.1208],[1.3697,-1.6112,34.1305],[1.6014,-1.5880,33.8631],[1.3565,-2.6086,7.1095],[1.2190,-2.6086,7.1336],[1.3565,-2.7057,6.9653],[1.2190,-2.5115,7.2857],[1.0815,-2.5115,7.3179],[1.0815,-2.7057,6.9975],[1.2190,-2.7057,6.9814],[1.0815,-2.6086,7.1577],[1.0815,-2.4143,7.4781],[0.9440,-2.5115,7.3500],[0.9440,-2.3172,7.6865],[-0.0200,-2.9000,25.8999],[-0.0200,-2.1939,25.8999],[-0.0200,-2.9000,27.1229],[-0.0200,2.1939,25.8999],[-0.0200,2.9000,25.8999],[-0.0200,2.9000,27.1229],[-0.0200,-2.9000,11.4000],[-0.0200,-2.9000,9.6771],[-0.0200,-2.1229,11.0229],[-0.0200,-1.4699,11.4000],[-0.0200,-2.0447,11.4000],[-0.0200,2.9000,11.4000],[-0.0200,1.4699,11.4000],[-0.0200,2.1229,11.0229],[-0.0200,2.9000,9.6771],[-0.0200,-0.9885,9.5890],[-0.0200,-2.7005,8.6005],[1.2190,-2.4143,7.4379],[1.0815,-2.3172,7.6383],[1.3565,-2.5115,7.2536],[0.1307,-2.3610,8.2610],[1.4940,-2.4942,7.2457],[1.3565,-2.3172,7.5419],[1.2190,-2.3172,7.5901],[1.3565,-2.4143,7.3978],[4.1955,2.2731,29.7457],[4.1955,2.3358,29.7941],[4.1955,2.3985,29.8426],[1.3565,-2.8029,6.8212],[1.0815,-2.2201,7.7985],[0.2116,-0.8941,26.6243],[-0.0200,-0.9462,26.3934],[0.0958,-0.9167,26.5081],[0.0958,-1.0716,26.5400],[0.7690,2.9000,6.6771],[0.3052,-0.8174,2.8493],[0.3052,-2.2333,3.6667],[0.2111,-2.2921,3.6079],[0.7690,-2.1229,8.0229],[0.7690,-0.7771,8.8000],[-0.0200,-2.9000,8.2551],[-0.0200,2.9000,8.2551],[-0.0200,2.7005,8.6005],[-0.0200,0.9885,9.5890],[1.6014,-0.8368,28.0269],[1.3697,-0.8966,27.8038],[1.6014,-0.7303,28.0220],[5.5242,1.8203,34.4021],[5.7225,1.8203,34.6243],[6.1190,2.1229,34.8540],[5.3260,1.8203,34.1799],[0.7690,-2.9000,6.6771],[-0.0200,-2.9000,3.5450],[-0.0200,-2.7005,3.1995],[-0.0162,-2.9000,3.6996],[-0.0103,-2.6102,3.2898],[-0.0049,-2.9000,3.8528],[0.0140,-2.9000,4.0030],[0.0401,-2.9000,4.1488],[0.0732,-2.9000,4.2888],[0.1130,-2.9000,4.4216],[0.1591,-2.9000,4.5460],[0.2111,-2.9000,4.6608],[0.2685,-2.9000,4.7648],[0.3306,-2.9000,4.8570],[0.3971,-2.9000,4.9366],[0.4671,-2.9000,5.0028],[0.5400,-2.9000,5.0550],[0.6151,-2.9000,5.0926],[0.6532,-2.9000,5.1059],[0.6917,-2.9000,5.1153],[0.7303,-2.9000,5.1210],[0.7690,-2.9000,5.1229],[0.4432,-1.2742,35.3427],[0.6749,-1.2057,35.1189],[0.4432,-1.1357,35.3886],[0.0958,-1.3770,35.6782],[0.3274,-1.3085,35.4545],[2.0017,2.7017,30.0365],[2.1705,2.6977,30.0365],[2.0017,2.6026,29.8733],[1.8330,2.7057,30.0365],[2.0017,2.8009,30.1996],[0.3052,0.8174,2.8493],[-0.0200,-0.9885,2.2110],[-0.0200,0.9885,2.2110],[0.3274,1.3022,35.4566],[0.2116,1.3363,35.5684],[0.4432,1.1357,35.3886],[0.6749,1.2000,35.1210],[0.4432,1.2682,35.3447],[0.7303,2.9000,5.1210],[0.7690,2.9000,5.1229],[0.6917,2.9000,5.1153],[0.6532,2.9000,5.1059],[0.6151,2.9000,5.0926],[0.5400,2.9000,5.0550],[0.4671,2.9000,5.0028],[0.4108,2.1859,3.7141],[0.3971,2.9000,4.9366],[0.3306,2.9000,4.8570],[0.3052,2.2333,3.6667],[0.2685,2.9000,4.7648],[0.2111,2.2921,3.6079],[0.2111,2.9000,4.6608],[0.1591,2.9000,4.5460],[0.1130,2.9000,4.4216],[0.0732,2.9000,4.2888],[0.0401,2.9000,4.1488],[0.0186,2.5221,3.3780],[0.0140,2.9000,4.0030],[-0.0049,2.9000,3.8528],[-0.0103,2.6102,3.2898],[-0.0162,2.9000,3.6996],[-0.0200,2.7005,3.1995],[-0.0200,2.9000,3.5450],[2.0296,1.8203,33.1581],[1.1381,-0.0215,34.7809],[0.9065,0.1079,35.0236],[0.6749,0.1144,35.2670],[-0.0162,2.9000,8.1004],[-0.0103,2.6102,8.5102],[-0.0049,2.9000,7.9472],[0.0186,2.5221,8.4220],[0.0140,2.9000,7.7970],[0.0401,2.9000,7.6512],[0.0660,2.4383,8.3383],[0.0732,2.9000,7.5112],[0.1307,2.3610,8.2610],[0.1130,2.9000,7.3784],[0.1591,2.9000,7.2540],[0.2111,2.2921,8.1921],[0.2111,2.9000,7.1392],[0.2685,2.9000,7.0352],[0.3052,2.2333,8.1333],[0.3306,2.9000,6.9430],[0.3971,2.9000,6.8634],[0.4671,2.9000,6.7972],[0.5400,2.9000,6.7450],[0.6151,2.9000,6.7074],[0.6532,2.9000,6.6941],[0.6917,2.9000,6.6847],[0.7303,2.9000,6.6790],[3.7238,1.4619,29.1079],[0.4108,0.8001,2.9140],[0.0958,-0.9303,35.7893],[0.2116,-1.0519,35.6446],[3.5205,2.0202,29.3913],[0.4432,-2.7675,27.7654],[1.9821,-1.1734,33.5407],[2.1361,-1.2315,33.5252],[2.1361,1.2315,33.5252],[1.8330,-1.1135,33.5558],[-0.0103,0.9554,9.4656],[0.0186,0.9231,9.3452],[0.7303,-2.9000,6.6790],[0.6917,-2.9000,6.6847],[0.6456,-2.1301,8.0301],[0.6532,-2.9000,6.6941],[0.6151,-2.9000,6.7074],[0.5400,-2.9000,6.7450],[0.4671,-2.9000,6.7972],[0.3971,-2.9000,6.8634],[0.3306,-2.9000,6.9430],[0.2685,-2.9000,7.0352],[0.2111,-2.9000,7.1392],[0.1591,-2.9000,7.2540],[0.1130,-2.9000,7.3784],[0.0732,-2.9000,7.5112],[0.0401,-2.9000,7.6512],[0.0140,-2.9000,7.7970],[-0.0049,-2.9000,7.9472],[-0.0162,-2.9000,8.1004],[0.4432,-0.1657,35.5092],[0.6749,-0.1568,35.2660],[0.4432,-0.0256,35.5117],[0.3274,-0.1701,35.6308],[1.2539,-2.5976,28.7101],[1.1381,-2.6830,28.6303],[1.2819,-2.5115,28.6385],[1.3697,-2.5122,28.7900],[0.7690,2.9000,5.2850],[0.9065,0.7701,27.3224],[0.6749,0.6849,27.0730],[0.6749,0.8159,27.0905],[0.9065,0.8934,27.3388],[4.3932,-0.9852,34.0237],[4.3910,0.9863,34.0223],[4.2514,-1.0521,33.9438],[4.2466,1.0542,33.9412],[4.1078,-1.1130,33.8710],[4.1003,1.1160,33.8675],[3.9525,1.1715,33.8009],[3.8035,1.2204,33.7414],[3.6700,-1.2583,33.6942],[3.6538,1.2626,33.6890],[3.5219,-1.2938,33.6486],[3.5037,1.2977,33.6435],[3.3711,-1.3227,33.6091],[3.3536,1.3255,33.6048],[3.2179,-1.3443,33.5757],[3.2021,1.3461,33.5726],[3.0627,-1.3578,33.5487],[3.0491,1.3586,33.5467],[2.9059,-1.3625,33.5282],[2.8951,1.3626,33.5271],[2.7483,-1.3576,33.5145],[2.7404,1.3571,33.5140],[2.5922,-1.3425,33.5076],[2.5854,1.3416,33.5075],[2.4379,-1.3168,33.5073],[2.4318,1.3155,33.5074],[2.2857,-1.2799,33.5132],[2.2820,1.2788,33.5135],[6.1190,2.2715,30.4956],[5.8880,1.4947,29.9260],[4.6321,2.7738,30.2009],[4.5560,2.6555,30.0628],[4.6321,2.6475,30.1118],[4.9289,2.1997,29.9527],[5.0286,2.4459,30.2160],[5.0286,2.2189,30.0191],[5.1277,2.4586,30.2867],[5.1277,2.2379,30.0850],[5.2269,2.4713,30.3573],[5.2269,2.2570,30.1509],[5.3260,2.4840,30.4279],[5.3260,2.2761,30.2168],[5.5242,2.5095,30.5691],[5.5242,2.3142,30.3487],[5.7225,2.3524,30.4805],[4.8304,2.1807,29.8872],[5.5242,2.7047,30.7895],[5.5242,2.8024,30.8998],[5.7225,2.8087,31.0551],[5.3260,2.6920,30.6389],[5.3260,2.9000,30.8500],[5.2269,2.6857,30.5636],[5.3260,2.7960,30.7445],[4.9295,2.9000,30.5300],[5.1277,2.7897,30.5892],[5.2269,2.7928,30.6668],[4.7312,2.7769,30.2786],[0.9065,-1.1319,27.4027],[1.1381,-1.0637,27.6264],[5.0286,2.7865,30.5115],[5.0286,2.6730,30.4130],[5.1277,2.6793,30.4883],[5.7225,2.7175,30.9401],[6.1190,2.9000,33.3561],[4.9295,1.0638,34.3820],[5.1277,1.2151,34.4603],[5.1277,1.0638,34.5859],[5.3260,1.0638,34.7898],[5.1277,1.3664,34.3346],[5.3260,1.2151,34.6678],[5.3260,1.3664,34.5459],[5.1277,1.5177,34.2090],[5.3260,1.5177,34.4239],[5.1277,1.8203,33.9577],[4.7312,1.0638,34.1781],[4.7312,1.2151,34.0451],[4.7312,1.3664,33.9122],[4.9295,1.2151,34.2527],[4.9295,1.3664,34.1234],[4.7312,1.8203,33.5133],[4.7312,1.5177,33.7792],[4.9295,1.5177,33.9941],[5.5242,1.5177,34.6388],[5.5242,1.3664,34.7571],[5.5242,1.2151,34.8754],[4.9295,1.8203,33.7355],[1.6014,-0.8368,34.2731],[1.3697,-0.8966,34.4962],[1.6014,-0.9316,34.2241],[1.8330,-0.7771,34.0500],[4.9295,-1.8203,33.7355],[4.9295,-1.6690,33.8648],[4.9295,-1.5177,33.9941],[4.7312,-1.2151,34.0451],[0.0660,0.8925,9.2308],[5.1277,-1.5177,34.2090],[5.3260,-1.5177,34.4239],[5.3260,-1.6690,34.3019],[5.5242,-1.6690,34.5204],[5.5242,-1.8203,34.4021],[5.3260,-1.8203,34.1799],[5.1277,-1.8203,33.9577],[5.1277,-1.6690,34.0834],[5.5242,-1.2151,34.8754],[5.5242,-1.5177,34.6388],[1.8330,-2.9000,31.6271],[2.2262,-1.3664,33.4521],[2.0296,-1.3664,33.4309],[2.0296,-1.2151,33.5219],[2.4228,-1.3664,33.4733],[2.6194,-1.3664,33.4946],[2.8160,-1.3664,33.5158],[3.0126,-1.3664,33.5370],[3.4058,-1.3664,33.5794],[1.3697,-0.0949,27.7632],[1.1381,-0.1014,27.5198],[1.6014,0.0187,28.0064],[3.0126,-1.5177,33.4281],[2.8160,-1.5177,33.4105],[2.6194,-1.5177,33.3929],[2.4228,-1.5177,33.3752],[2.2262,-1.5177,33.3576],[2.0296,-1.5177,33.3400],[1.1381,1.0637,34.6736],[3.4058,-1.8203,33.2312],[3.9694,1.9716,33.1349],[3.4058,1.9716,33.1152],[3.4058,1.8203,33.2312],[3.4058,1.6690,33.3473],[3.4058,1.5177,33.4633],[3.0126,1.5177,33.4281],[2.8160,1.5177,33.4105],[2.6194,1.5177,33.3929],[2.4228,1.5177,33.3752],[2.2262,1.5177,33.3576],[0.6749,-2.0800,34.7043],[0.9065,-2.0645,34.4300],[2.2262,1.8203,33.1686],[2.4228,1.8203,33.1790],[2.4228,1.9716,33.0809],[2.6194,1.8203,33.1895],[2.8160,1.8203,33.1999],[3.0126,1.8203,33.2104],[1.6014,2.6237,29.4094],[1.8330,2.3172,29.3635],[1.6014,2.5133,29.2258],[1.3697,2.7051,29.0805],[3.0126,1.6690,33.3192],[2.8160,1.6690,33.3052],[2.6194,1.6690,33.2912],[2.4228,1.6690,33.2771],[2.2262,1.6690,33.2631],[0.9065,-0.1079,27.2764],[0.6749,-0.1144,27.0330],[3.0142,2.1212,29.3735],[2.8455,2.1353,29.3481],[3.0142,2.1768,29.4398],[2.8455,2.1900,29.4169],[3.0142,2.2325,29.5061],[2.8455,2.2446,29.4857],[3.0142,2.2881,29.5724],[2.8455,2.2992,29.5546],[3.0142,2.3437,29.6387],[2.8455,2.3538,29.6234],[3.0142,2.3994,29.7050],[2.8455,2.4084,29.6923],[3.0142,2.4550,29.7713],[2.8455,2.4630,29.7611],[3.0142,2.5106,29.8376],[2.8455,2.5177,29.8300],[3.0142,2.5662,29.9039],[2.8455,2.5723,29.8988],[3.0142,2.6775,30.0365],[2.8455,2.6815,30.0365],[3.0142,2.7887,30.1691],[2.8455,2.7908,30.1742],[2.5080,2.7948,30.1844],[2.6767,2.7928,30.1793],[2.5080,2.6896,30.0365],[2.3392,2.6936,30.0365],[2.3392,2.5904,29.8835],[2.1705,2.5965,29.8784],[2.1705,2.5459,29.7994],[2.0017,2.5530,29.7918],[2.0017,2.5034,29.7102],[2.0017,2.4043,29.5470],[2.0017,2.4538,29.6286],[2.1705,2.4447,29.6413],[2.1705,2.3942,29.5623],[2.3392,2.4357,29.6541],[2.3392,2.3841,29.5776],[2.5080,2.4266,29.6668],[2.5080,2.3740,29.5929],[2.6767,2.4175,29.6795],[2.6767,2.3639,29.6082],[1.3697,-0.7828,27.7940],[0.4432,-2.0755,34.9867],[3.8580,2.1719,29.6080],[3.5205,2.1375,29.5086],[3.5205,2.1961,29.5672],[3.1830,2.1637,29.4627],[3.1830,2.2204,29.5265],[4.1955,2.1477,29.6487],[4.1955,2.2104,29.6972],[3.8580,2.3540,29.7687],[3.8580,2.4146,29.8222],[3.5205,2.3721,29.7432],[3.5205,2.4308,29.8019],[3.1830,2.3903,29.7177],[3.1830,2.4469,29.7815],[4.1955,2.4612,29.8911],[3.8580,2.4753,29.8758],[3.5205,2.4894,29.8605],[3.1830,2.5035,29.8452],[4.1955,2.5239,29.9396],[3.8580,2.5360,29.9294],[3.5205,2.5481,29.9192],[3.1830,2.5602,29.9090],[4.1955,2.6492,30.0365],[3.8580,2.6573,30.0365],[3.5205,2.6654,30.0365],[3.1830,2.6735,30.0365],[1.8330,2.9000,30.3729],[2.1705,2.7988,30.1945],[2.3392,2.7968,30.1894],[1.8330,2.5115,29.7000],[2.0017,2.3547,29.4655],[2.1705,2.3436,29.4833],[2.3392,2.3325,29.5011],[2.5080,2.3214,29.5189],[2.6767,2.3103,29.5368],[2.0017,2.2060,29.2208],[1.8330,2.1229,29.0271],[2.0017,2.3051,29.3839],[2.1705,2.2930,29.4043],[2.3392,2.1261,29.1952],[2.0017,2.1564,29.1392],[2.1705,2.1412,29.1672],[2.3392,2.1777,29.2717],[2.1705,2.1918,29.2462],[2.3392,2.2293,29.3482],[2.1705,2.2424,29.3252],[2.3392,2.2809,29.4246],[3.1830,2.3336,29.6540],[3.5205,2.3135,29.6845],[3.8580,2.2933,29.7151],[3.1830,2.2770,29.5902],[3.5205,2.2548,29.6259],[3.8580,2.2326,29.6615],[3.1830,2.1071,29.3990],[2.6767,2.1495,29.3226],[2.6767,2.2031,29.3940],[2.6767,2.2567,29.4654],[2.0017,2.2555,29.3023],[2.1705,2.4953,29.7204],[2.3392,2.4873,29.7306],[2.5080,2.4792,29.7407],[2.6767,2.4711,29.7509],[2.6767,2.6856,30.0365],[2.6767,2.5783,29.8937],[2.5080,2.5844,29.8886],[2.6767,2.5247,29.8223],[2.5080,2.5318,29.8147],[2.3392,2.5389,29.8070],[0.6749,2.7269,34.2652],[0.9065,2.5717,34.0866],[0.4432,2.8820,34.4438],[2.5080,2.1636,29.2971],[2.5080,2.2162,29.3711],[2.5080,2.2688,29.4450],[3.1830,1.3854,28.9250],[0.0958,-1.6561,26.7190],[-0.0200,-1.6929,26.6052],[0.9065,-2.5808,34.0798],[0.6749,-2.6316,34.3383],[0.6749,-2.7363,34.2577],[0.2116,-1.3427,35.5664],[0.6456,-0.7797,8.8097],[1.0223,-2.8473,33.6441],[1.1381,-2.7580,33.5665],[1.2539,-2.6687,33.4889],[1.3697,-2.5794,33.4113],[1.2819,-2.5115,33.6615],[-0.0200,-0.7771,-0.0000],[-0.0200,0.7771,-0.0000],[-0.0200,2.1229,0.7771],[-0.0200,-2.9000,2.1229],[-0.0200,-2.1229,0.7771],[-0.0200,2.9000,2.1229],[0.2554,-2.9000,34.6771],[0.1247,-2.7272,34.9764],[-0.0200,-2.5570,35.2712],[0.5060,-2.9000,34.3463],[0.3839,-2.9000,34.5076],[0.8288,-2.9000,33.8969],[1.0069,-2.9000,33.5985],[0.9206,-2.9000,33.7464],[1.0881,-2.9000,33.4531],[1.4968,-2.9000,32.6323],[1.3723,-2.9000,32.8962],[1.6134,-2.9000,32.3808],[1.7244,-2.9000,32.1452],[1.8330,-2.9000,31.9271],[1.7231,-2.9000,30.1519],[1.6102,-2.9000,29.9119],[1.3627,-2.9000,29.3837],[1.4911,-2.9000,29.6552],[1.0675,-2.9000,28.8094],[1.2218,-2.9000,29.0998],[0.7309,-2.9000,28.2500],[0.9047,-2.9000,28.5270],[0.6496,-2.9000,28.1432],[0.5647,-2.9000,28.0313],[0.2884,-2.9000,27.6664],[-0.0200,-2.9000,27.2625],[0.1892,-2.9000,27.5358],[-0.0215,-2.9000,25.8459],[-0.0332,-2.9000,25.7382],[-0.0259,-2.9000,25.7919],[-0.0565,-2.9000,25.6325],[-0.0434,-2.9000,25.6850],[-0.0910,-2.9000,25.5299],[-0.0724,-2.9000,25.5807],[-0.1365,-2.9000,25.4316],[-0.1124,-2.9000,25.4801],[-0.1923,-2.9000,25.3388],[-0.1632,-2.9000,25.3845],[-0.2578,-2.9000,25.2526],[-0.2239,-2.9000,25.2948],[-0.0200,-2.9000,11.4000],[-0.0215,-2.9000,11.4541],[-0.0259,-2.9000,11.5081],[-0.0332,-2.9000,11.5618],[-0.0434,-2.9000,11.6150],[-0.0565,-2.9000,11.6675],[-0.0724,-2.9000,11.7193],[-0.0910,-2.9000,11.7701],[-0.1124,-2.9000,11.8199],[-0.1365,-2.9000,11.8684],[-0.1632,-2.9000,11.9156],[-0.1923,-2.9000,11.9612],[-0.2239,-2.9000,12.0052],[-0.2578,-2.9000,12.0474],[-0.2940,-2.9000,12.0877],[1.2539,2.5976,33.5899],[1.1381,2.6830,33.6697],[1.2819,2.5115,33.6615],[1.3697,2.5122,33.5100],[0.0958,-2.5170,35.1516],[0.2116,-2.4524,35.0485],[0.4432,-2.3231,34.8424],[0.0958,-2.3875,35.2300],[1.3697,1.0001,27.8522],[1.6014,0.9316,28.0759],[1.3697,0.8966,27.8038],[-0.0200,2.9000,11.4000],[-0.0215,2.9000,11.4541],[-0.0332,2.9000,11.5618],[-0.0259,2.9000,11.5081],[-0.0565,2.9000,11.6675],[-0.0434,2.9000,11.6150],[-0.0910,2.9000,11.7701],[-0.0724,2.9000,11.7193],[-0.1365,2.9000,11.8684],[-0.1124,2.9000,11.8199],[-0.1923,2.9000,11.9612],[-0.1632,2.9000,11.9156],[-0.2578,2.9000,12.0474],[-0.2239,2.9000,12.0052],[0.9047,2.9000,33.7730],[0.5060,2.9000,34.3463],[1.0675,2.9000,33.4906],[1.3627,2.9000,32.9163],[1.4911,2.9000,32.6448],[1.6102,2.9000,32.3881],[1.8330,2.9000,31.9271],[1.7244,2.9000,30.1548],[1.6134,2.9000,29.9192],[1.4969,2.9000,29.6677],[1.3723,2.9000,29.4038],[1.2374,2.9000,29.1302],[1.0881,2.9000,28.8469],[1.0069,2.9000,28.7015],[0.9206,2.9000,28.5536],[0.8288,2.9000,28.4031],[0.7309,2.9000,28.2500],[0.3841,2.9000,27.7926],[0.2884,2.9000,27.6664],[0.1892,2.9000,27.5358],[-0.0200,2.9000,27.2625],[-0.0215,2.9000,25.8459],[-0.0259,2.9000,25.7919],[-0.0332,2.9000,25.7382],[-0.0434,2.9000,25.6850],[-0.0565,2.9000,25.6325],[-0.0724,2.9000,25.5807],[-0.0910,2.9000,25.5299],[-0.1124,2.9000,25.4801],[-0.1365,2.9000,25.4316],[-0.1632,2.9000,25.3845],[-0.1923,2.9000,25.3388],[-0.2239,2.9000,25.2948],[-0.2578,2.9000,25.2526],[1.8330,-2.1229,33.2729],[1.6014,-2.5133,33.0742],[1.6014,-2.6237,32.8906],[1.3697,-2.8266,33.0243],[1.6014,-2.7318,32.7056],[1.6014,-2.8330,32.5274],[1.5575,-2.3172,33.4672],[1.0064,-2.7057,33.8557],[1.1381,2.1345,28.2005],[1.3697,2.0864,28.4557],[1.3697,1.9936,28.3969],[1.1381,2.0353,28.1376],[1.6014,-2.4008,33.2561],[0.2116,-2.8173,34.7980],[0.3274,-2.8582,34.6152],[0.4432,-2.8919,34.4357],[1.1381,-2.5197,33.8330],[1.3697,-2.3600,33.6622],[1.6014,-2.2004,33.4913],[1.6014,-2.1140,33.5459],[1.6014,-2.0273,33.6000],[1.3697,-2.1784,33.7846],[1.3697,-2.0864,33.8443],[1.1381,-2.2325,34.0351],[1.1381,-2.1345,34.0995],[0.9065,-2.2754,34.2959],[0.9065,-2.1706,34.3640],[0.6749,-2.3059,34.5655],[0.6749,-2.1938,34.6362],[0.3274,-2.1335,35.0937],[0.2116,-2.0549,35.2725],[0.2116,-2.1916,35.2007],[0.0958,-2.1093,35.3811],[0.0958,-1.9668,35.4498],[-0.0200,-2.0888,35.5271],[-0.0200,-1.9268,35.6007],[0.0958,-2.6441,35.0693],[0.2116,-2.6981,34.8850],[0.3274,-2.7442,34.7026],[0.4432,-2.7827,34.5229],[-0.0200,-2.4041,35.3622],[0.2116,-2.5765,34.9685],[0.3274,-2.6277,34.7868],[0.4432,-2.6711,34.6072],[0.0958,-2.2496,35.3078],[-0.0200,-2.2479,35.4475],[0.0958,-1.8221,35.5140],[-0.0200,-1.4263,35.7855],[-0.0200,-1.2553,35.8347],[0.4432,-1.4115,35.2928],[0.3274,-1.4500,35.4046],[0.4432,-1.5474,35.2391],[0.3274,-1.5901,35.3506],[0.4432,-1.6819,35.1815],[0.3274,-1.7286,35.2924],[0.4432,-1.8148,35.1202],[0.3274,-1.8655,35.2301],[0.4432,-1.9461,35.0553],[0.3274,-2.0005,35.1639],[1.1381,-1.0686,34.6715],[0.9065,-1.2573,34.8454],[0.9065,-1.1371,34.8952],[0.6749,-1.3344,35.0691],[0.9065,-1.3766,34.7931],[0.6749,-1.4620,35.0161],[0.9065,-1.4949,34.7382],[0.6749,-1.5884,34.9598],[0.9065,-1.6122,34.6807],[0.6749,-1.7135,34.9005],[0.9065,-1.7284,34.6209],[0.6749,-1.8372,34.8381],[1.3697,-0.1301,34.5364],[1.3697,1.5805,34.1478],[1.6014,1.4666,33.9327],[0.9065,-1.2469,27.4501],[0.6749,-1.4454,27.2768],[0.6749,-1.3232,27.2264],[0.4432,-0.9991,35.4168],[0.3274,-1.0255,35.5307],[1.3697,-1.1032,34.3981],[1.3697,-1.0001,34.4478],[1.1381,-1.1803,34.6217],[1.3697,-1.2058,34.3471],[1.1381,-1.2912,34.5701],[1.3697,-1.3080,34.2948],[1.1381,-1.4015,34.5165],[1.3697,-1.4096,34.2412],[1.1381,-1.5109,34.4610],[1.3697,-1.5107,34.1865],[1.1381,-1.6195,34.4037],[1.2539,-2.6628,28.8026],[1.1381,-2.8191,28.8205],[1.1381,-2.7518,28.7248],[1.3697,-1.9001,33.9609],[1.1381,-2.0353,34.1624],[1.3697,-1.9936,33.9031],[0.3274,2.1335,27.2063],[1.6014,-1.0261,34.1744],[1.6014,-1.3083,34.0215],[1.6014,-1.2145,34.0731],[1.6014,-1.1204,34.1241],[0.2116,-1.4885,35.5165],[0.2116,-1.6328,35.4621],[0.2116,-1.7754,35.4032],[0.2116,-1.9161,35.3400],[0.3274,-2.3877,34.9454],[0.4432,2.2849,34.8658],[0.6749,2.0381,34.7285],[0.9065,1.9175,34.5168],[0.3274,2.3486,34.9695],[0.2116,2.4122,35.0733],[1.6014,-1.6766,33.8115],[0.3274,-2.5088,34.8678],[0.4432,-2.4412,34.7670],[0.4432,-2.5572,34.6886],[0.4432,-2.2030,34.9146],[0.6749,-2.4163,34.4922],[0.6749,-2.5249,34.4165],[0.9065,-2.3787,34.2258],[0.9065,-2.4805,34.1537],[1.1381,-2.4252,33.9018],[1.1381,-2.3295,33.9691],[1.3697,-2.2696,33.7238],[1.6014,-1.4019,33.9693],[1.6014,-1.4951,33.9165],[1.6014,-1.7648,33.7594],[1.6014,-1.8527,33.7067],[1.6014,-1.9402,33.6536],[0.0958,-1.0784,35.7585],[0.3274,-0.8845,35.5574],[0.4432,-0.8616,35.4414],[0.3274,-0.7427,35.5801],[0.4432,-0.7234,35.4624],[0.3274,-0.6002,35.5987],[0.4432,-0.5846,35.4796],[0.3274,-0.4572,35.6134],[0.4432,-0.4453,35.4931],[0.3274,-0.3138,35.6241],[0.4432,-0.3056,35.5030],[1.1381,1.6944,34.3628],[0.3274,0.2745,35.6263],[0.3274,0.1242,35.6321],[0.4432,0.1209,35.5104],[0.4432,0.2673,35.5051],[0.3274,0.4245,35.6162],[0.4432,0.4134,35.4957],[0.3274,0.5741,35.6017],[0.4432,0.5592,35.4823],[0.3274,0.7232,35.5828],[0.4432,0.7044,35.4649],[0.3274,0.8716,35.5596],[0.4432,0.8490,35.4435],[0.3274,1.0191,35.5320],[0.4432,0.9928,35.4180],[1.1381,0.7137,34.7467],[1.3697,0.6686,34.5145],[1.3697,0.5543,34.5216],[1.6014,0.5167,34.2858],[1.6014,0.4097,34.2887],[1.8330,0.7771,34.0500],[1.6014,0.3027,34.2910],[1.6014,0.1956,34.2925],[1.6014,0.0884,34.2934],[1.3697,0.2099,34.5350],[1.1381,0.2243,34.7775],[0.9065,0.2386,35.0201],[0.6749,0.2530,35.2626],[-0.0200,-0.6330,35.9580],[0.0958,-0.4811,35.8539],[-0.0200,-0.3172,35.9888],[0.0958,-0.6315,35.8370],[0.2116,-0.7620,35.6977],[0.0958,-0.1790,35.8740],[-0.0200,-0.0000,35.9991],[0.0958,-0.3302,35.8663],[0.2116,-0.4691,35.7337],[0.2116,-0.6158,35.7179],[0.0958,0.1306,35.8755],[-0.0200,0.3172,35.9888],[0.0958,-0.0277,35.8772],[0.2116,-0.1746,35.7524],[0.2116,-0.3220,35.7452],[0.0958,0.4467,35.8572],[-0.0200,0.6330,35.9580],[0.0958,0.2888,35.8689],[0.2116,0.1274,35.7538],[0.0958,0.7608,35.8187],[0.0958,0.6040,35.8404],[0.2116,0.4356,35.7367],[0.2116,0.2816,35.7476],[-0.0200,1.2553,35.8347],[0.0958,-2.2070,26.9694],[0.2116,-2.1500,27.0769],[0.2116,0.7420,35.7008],[0.2116,0.5891,35.7211],[0.2116,1.0454,35.6460],[1.3697,0.8966,34.4962],[1.6014,-0.1212,34.2932],[1.3697,0.7828,34.5060],[1.6014,0.6236,34.2822],[1.6014,-0.7349,34.2778],[1.6014,-0.6329,34.2819],[1.6014,-0.5307,34.2854],[1.3697,-0.5693,34.5208],[1.1381,-0.4909,34.7648],[0.9065,-0.3976,35.0121],[0.9065,-0.2728,35.0187],[0.6749,-0.2892,35.2609],[0.9065,-1.8083,27.7221],[1.1381,-1.6944,27.9372],[1.3697,-0.7878,34.5056],[0.6749,-0.8159,35.2095],[0.4432,-0.1209,26.7896],[0.6749,0.8039,35.2113],[0.9065,0.7588,34.9790],[0.6749,0.6669,35.2291],[0.9065,0.6293,34.9933],[1.1381,0.5918,34.7575],[0.6749,0.5293,35.2436],[0.9065,0.4994,35.0049],[1.1381,0.4695,34.7662],[1.3697,0.4396,34.5275],[0.6749,0.3913,35.2548],[0.9065,0.3691,35.0138],[1.1381,0.3470,34.7729],[1.3697,0.3249,34.5319],[1.2819,2.5115,28.6385],[1.0223,2.8473,28.6559],[0.2116,2.1500,35.2231],[0.3274,2.0931,35.1156],[0.0958,2.3396,35.2577],[0.0958,2.2070,35.3306],[-0.0200,-0.6330,26.3420],[0.0958,-0.6040,26.4596],[0.2116,-0.5891,26.5789],[0.0958,-0.7608,26.4813],[1.6014,-2.7131,29.5620],[1.6014,-2.6094,29.3852],[1.6014,-0.4284,34.2883],[0.6749,-0.4215,35.2526],[0.6749,-0.5534,35.2413],[0.9065,-0.5221,35.0031],[0.6749,-0.6849,35.2270],[0.9065,-0.6463,34.9916],[1.1381,-0.6078,34.7562],[0.9065,-0.7701,34.9776],[1.3697,-0.2401,34.5343],[1.6014,-0.3261,34.2905],[1.1381,-0.7244,34.7457],[1.3697,-0.6786,34.5138],[1.6014,0.7303,34.2780],[1.6014,-0.2237,34.2922],[0.0958,2.6095,35.0922],[0.0958,2.4759,35.1771],[-0.0200,2.4041,35.3622],[0.9065,1.8083,34.5779],[0.2116,2.0187,35.2906],[0.3274,1.9653,35.1816],[0.3274,1.8357,35.2440],[0.4432,1.7859,35.1339],[0.4432,1.6585,35.1918],[0.6749,1.5664,34.9699],[0.9065,1.3610,34.8001],[1.1381,1.1705,34.6262],[1.3697,0.9956,34.4499],[1.6014,0.8368,34.2731],[1.6014,0.9274,34.2262],[1.6014,1.0179,34.1787],[1.6014,1.1081,34.1307],[1.3697,1.1924,34.3538],[1.1381,1.3823,34.5260],[0.9065,1.5867,34.6935],[0.9065,1.6981,34.6368],[0.6749,1.8049,34.8547],[0.6749,1.9222,34.7930],[0.4432,2.0361,35.0080],[0.0958,-2.8683,27.3900],[0.3274,-2.7231,27.5818],[0.4432,-2.6505,27.6777],[0.2116,-2.7957,27.4859],[0.2116,2.5427,34.9908],[0.2116,2.6706,34.9044],[0.3274,2.4759,34.8894],[1.6014,-1.3774,28.3170],[1.6014,-1.4666,28.3673],[1.3697,-1.5805,28.1522],[1.6014,1.1981,34.0820],[0.3839,2.9000,34.5076],[1.0064,2.7057,33.8557],[1.1381,2.5154,33.8362],[1.3697,2.3559,33.6650],[1.5575,2.3172,33.4672],[1.6014,2.1964,33.4938],[1.6014,2.1061,33.5508],[1.6014,2.0154,33.6074],[1.3697,2.2613,33.7294],[1.3697,2.1658,33.7928],[1.1381,2.4165,33.9080],[1.1381,2.3162,33.9783],[0.9065,2.4667,34.1637],[0.4432,2.5309,34.7068],[0.3274,2.6007,34.8056],[0.4432,2.4090,34.7880],[1.6014,1.8326,33.7188],[1.6014,1.9242,33.6633],[0.4432,1.5297,35.2463],[0.3274,1.7045,35.3028],[0.2116,1.8855,35.3542],[0.0958,2.0722,35.3995],[-0.0200,2.2479,35.4475],[0.3274,1.4377,35.4092],[0.2116,1.4759,35.5210],[0.2116,1.6140,35.4694],[0.0958,1.6561,35.5810],[0.0958,1.7966,35.5248],[-0.0200,1.7622,35.6684],[-0.0200,1.9268,35.6007],[0.0958,1.3704,35.6803],[-0.0200,1.4263,35.7855],[-0.0200,1.5953,35.7301],[0.0958,1.5140,35.6329],[0.0958,1.9353,35.4643],[-0.0200,2.0888,35.5271],[0.2116,2.2793,35.1518],[0.2116,1.7506,35.4138],[0.3274,1.5718,35.3579],[0.4432,1.9118,35.0726],[0.4432,1.3995,35.2973],[0.6749,2.5052,34.4305],[0.9065,2.3600,34.2387],[1.1381,2.2147,34.0469],[1.3697,2.0695,33.8551],[0.6749,2.3913,34.5092],[0.9065,2.2516,34.3116],[1.1381,2.1119,34.1140],[1.3697,1.9723,33.9164],[0.6749,2.2754,34.5851],[0.9065,2.1417,34.3823],[1.1381,2.0080,34.1794],[1.3697,1.8743,33.9766],[1.6014,1.7406,33.7737],[1.6014,1.6483,33.8280],[0.6749,1.6863,34.9137],[1.3697,1.4843,34.2010],[1.6014,1.2879,34.0328],[0.9065,1.4743,34.7479],[1.1381,1.2767,34.5769],[1.6014,1.3774,33.9830],[1.3697,1.0942,34.4025],[0.9065,2.8539,33.8293],[1.0223,2.7685,33.7495],[1.0223,2.8408,33.6530],[1.1381,2.7518,33.5752],[1.2539,2.6628,33.4974],[1.6014,2.3413,33.3504],[1.6014,2.3959,33.2640],[1.6014,2.4500,33.1773],[1.6014,2.5036,33.0902],[1.3697,2.8109,33.0501],[1.1381,2.8191,33.4795],[1.6014,2.6094,32.9148],[0.2116,-2.4122,27.2267],[0.0958,-2.4759,27.1229],[1.1381,1.9352,28.0762],[-0.0200,1.2553,26.4653],[0.0958,1.0783,26.5415],[0.3274,0.8845,26.7426],[0.4432,0.8616,26.8586],[0.3274,0.7427,26.7199],[0.4432,0.7234,26.8376],[0.3274,0.6002,26.7013],[0.4432,0.5846,26.8204],[0.3274,0.4572,26.6866],[0.4432,0.4453,26.8069],[0.3274,0.3138,26.6759],[0.4432,0.3056,26.7970],[0.3274,-0.2745,26.6737],[0.3274,-0.1242,26.6679],[0.4432,-0.2673,26.7949],[0.3274,-0.4245,26.6838],[0.4432,-0.4134,26.8043],[0.3274,-0.5741,26.6983],[0.4432,-0.5592,26.8177],[0.3274,-0.7232,26.7172],[0.4432,-0.7044,26.8351],[0.3274,-0.8716,26.7404],[0.4432,-0.8490,26.8565],[0.3274,-1.0191,26.7680],[0.4432,-0.9928,26.8820],[1.1381,-0.7137,27.5533],[1.3697,-0.6686,27.7855],[1.3697,-0.5543,27.7784],[1.6014,-0.5167,28.0142],[1.6014,-0.4097,28.0113],[1.6014,-0.3027,28.0090],[1.6014,-0.1956,28.0075],[1.6014,-0.0884,28.0066],[1.3697,-0.2099,27.7650],[1.1381,-0.2243,27.5225],[0.9065,-0.2386,27.2799],[0.6749,-0.2530,27.0374],[0.0958,0.7812,26.4846],[-0.0200,0.6330,26.3420],[0.0958,0.4811,26.4461],[-0.0200,0.3172,26.3112],[0.0958,0.6315,26.4630],[0.2116,0.7620,26.6023],[0.0958,0.1790,26.4260],[-0.0200,-0.0000,26.3009],[0.0958,0.3302,26.4337],[0.2116,0.4691,26.5663],[0.2116,0.6158,26.5821],[-0.0200,-0.3172,26.3112],[0.2116,0.3220,26.5548],[0.2116,0.1746,26.5476],[0.0958,-0.4467,26.4428],[0.0958,-0.2888,26.4311],[1.3697,-2.8109,29.2499],[0.2116,-0.4356,26.5633],[0.2116,-0.2816,26.5524],[-0.0200,-1.2553,26.4653],[0.2116,-0.7420,26.5992],[0.2116,-1.0454,26.6540],[1.6014,-0.6236,28.0178],[1.6014,0.7349,28.0222],[1.6014,0.8368,28.0269],[1.6014,0.6329,28.0181],[1.6014,0.5307,28.0146],[1.3697,0.5692,27.7792],[1.3697,0.4597,27.7735],[1.1381,0.3738,27.5284],[0.9065,0.2728,27.2813],[0.6749,0.2892,27.0391],[1.3697,0.7878,27.7944],[1.1381,0.8406,27.5666],[0.6749,-0.8039,27.0888],[0.9065,-0.7588,27.3210],[0.6749,-0.6669,27.0709],[0.9065,-0.6293,27.3067],[1.1381,-0.5918,27.5425],[0.6749,-0.5293,27.0564],[0.9065,-0.4994,27.2951],[1.1381,-0.4695,27.5338],[1.3697,-0.4396,27.7726],[0.6749,-0.3913,27.0452],[0.9065,-0.3691,27.2862],[1.1381,-0.3470,27.5271],[1.3697,-0.3249,27.7681],[1.1381,0.2564,27.5235],[1.3697,0.3499,27.7689],[1.6014,0.4284,28.0117],[0.6749,0.4215,27.0474],[0.6749,0.5534,27.0587],[0.9065,0.6463,27.3084],[1.3697,0.2401,27.7657],[1.6014,0.3261,28.0095],[1.1381,0.7244,27.5543],[1.3697,0.6786,27.7862],[1.6014,0.2237,28.0078],[1.6014,2.7318,29.5944],[1.6014,2.8330,29.7726],[0.0958,-2.7404,27.2968],[-0.0200,-2.7126,27.1296],[0.0958,-2.6095,27.2078],[-0.0200,-2.5190,27.0057],[0.3274,-1.9653,27.1184],[0.4432,-1.9118,27.2274],[0.4432,-1.7859,27.1661],[0.6749,-1.6863,27.3863],[0.6749,-1.5664,27.3301],[0.9065,-1.4743,27.5521],[0.9065,-1.3610,27.4999],[1.1381,-1.2767,27.7231],[1.1381,-1.1705,27.6738],[1.3697,-1.0942,27.8975],[1.3697,-0.9956,27.8501],[1.6014,-0.9274,28.0738],[1.6014,-1.0179,28.1213],[1.6014,-1.1081,28.1693],[1.3697,-1.1924,27.9462],[1.1381,-1.3823,27.7740],[0.9065,-1.5867,27.6065],[0.9065,-1.6981,27.6632],[0.6749,-1.8049,27.4453],[0.2116,-2.5427,27.3092],[0.3274,-2.6007,27.4944],[0.2116,-2.6706,27.3956],[0.3274,-2.4759,27.4106],[0.6749,-2.5052,27.8695],[0.9065,-2.3600,28.0613],[0.9065,-2.2516,27.9884],[1.1381,-2.1119,28.1860],[1.1381,-2.0080,28.1206],[1.3697,-1.8743,28.3234],[1.6014,-1.6483,28.4720],[1.3697,-1.4843,28.0991],[0.9065,-2.6749,28.2926],[1.0064,-2.7057,28.4443],[1.1381,-2.5154,28.4638],[1.3697,-2.3559,28.6350],[1.5575,-2.3172,28.8328],[1.6014,-2.1964,28.8062],[1.6014,-2.1061,28.7492],[1.6014,-2.0154,28.6926],[1.3697,-2.2613,28.5706],[1.3697,-2.1658,28.5072],[1.1381,-2.4165,28.3920],[1.1381,-2.3162,28.3217],[0.9065,-2.4667,28.1363],[1.6014,-1.8326,28.5812],[1.6014,-1.9242,28.6367],[0.4432,-1.6585,27.1082],[0.3274,-1.8357,27.0560],[0.2116,-2.0187,27.0094],[-0.0200,-2.3198,26.8911],[0.4432,-1.5297,27.0537],[0.3274,-1.7045,26.9972],[0.2116,-1.8855,26.9459],[0.0958,-2.0722,26.9005],[-0.0200,-2.1154,26.7860],[0.3274,-1.4377,26.8908],[0.2116,-1.4759,26.7790],[0.0958,-1.3704,26.6197],[-0.0200,-1.4758,26.5300],[0.0958,-1.5140,26.6671],[0.0958,-1.9353,26.8357],[0.2116,-1.7506,26.8862],[0.3274,-1.5718,26.9421],[1.2539,2.8010,29.0079],[1.1381,2.8969,28.9353],[0.4432,-2.5309,27.5932],[0.6749,-2.3913,27.7908],[0.4432,-2.4090,27.5120],[0.6749,-2.2754,27.7149],[0.9065,-2.1417,27.9177],[0.9065,-2.0303,27.8493],[0.4432,-1.3995,27.0027],[1.1381,-2.2147,28.2531],[1.3697,-2.0695,28.4449],[1.0223,-2.7685,28.5505],[0.9065,-2.8539,28.4707],[1.3697,-1.9723,28.3836],[1.6014,-1.7406,28.5263],[1.6014,-1.2879,28.2672],[1.6014,-1.1981,28.2180],[1.0223,-2.8408,28.6470],[1.6014,-2.3413,28.9496],[1.6014,-2.3959,29.0360],[1.1381,-2.8851,28.9175],[1.6014,-2.8193,29.7481],[-0.0200,-2.1229,36.0229],[-0.0200,0.7771,36.8000],[-0.0200,-0.7771,36.8000],[-0.0200,2.1229,36.0229],[0.2116,1.3427,26.7336],[0.3274,1.3085,26.8455],[0.4432,1.2742,26.9573],[0.0958,1.3770,26.6218],[0.0958,1.5271,26.6717],[0.2116,1.4885,26.7835],[-0.0200,1.4758,26.5300],[1.6014,1.5880,28.4369],[1.3697,1.6112,28.1695],[-0.0200,2.7126,27.1296],[-0.0200,2.5190,27.0057],[-0.0200,2.3198,26.8911],[-0.0200,2.1154,26.7860],[-0.0200,1.9063,26.6906],[-0.0200,1.6929,26.6052],[1.0064,2.7057,28.4443],[1.1381,2.5197,28.4670],[1.3697,2.3600,28.6378],[1.5575,2.3172,28.8328],[1.6014,2.2004,28.8087],[1.6014,2.1140,28.7541],[1.6014,2.0273,28.7000],[1.3697,2.1784,28.5154],[0.9065,2.1706,27.9360],[0.6749,2.3059,27.7345],[0.4432,2.3231,27.4576],[0.2116,2.0549,27.0275],[0.0958,2.1093,26.9189],[0.0958,1.9668,26.8501],[0.4432,2.7827,27.7771],[0.4432,2.6711,27.6928],[0.6749,2.5249,27.8835],[0.4432,2.5572,27.6114],[0.6749,2.4163,27.8078],[0.4432,2.4412,27.5330],[0.3274,2.8582,27.6848],[0.0958,2.8904,27.4067],[0.2116,2.8173,27.5020],[0.3274,2.7442,27.5974],[0.0958,2.7686,27.3168],[0.0958,2.6441,27.2307],[0.2116,2.5765,27.3314],[0.3274,2.5088,27.4322],[0.0958,1.8221,26.7859],[0.0958,1.6755,26.7264],[0.2116,1.6328,26.8379],[0.3274,1.5901,26.9494],[0.3274,1.4500,26.8954],[0.4432,1.5474,27.0609],[0.4432,1.4115,27.0072],[0.6749,1.4620,27.2839],[0.6749,1.3344,27.2309],[0.9065,1.3766,27.5069],[0.9065,1.2573,27.4546],[1.1381,1.2912,27.7299],[1.1381,1.1803,27.6783],[1.3697,1.2058,27.9529],[1.3697,1.1032,27.9019],[1.6014,1.1204,28.1759],[1.6014,1.0261,28.1256],[1.6014,1.3083,28.2785],[1.6014,1.2145,28.2269],[0.9065,1.4949,27.5618],[0.6749,1.5884,27.3402],[0.4432,1.6819,27.1185],[0.3274,1.7286,27.0076],[0.2116,1.7754,26.8968],[0.9065,1.6122,27.6193],[0.6749,1.7135,27.3995],[0.4432,1.8148,27.1798],[0.3274,1.8655,27.0699],[0.2116,1.9161,26.9600],[1.1381,1.4015,27.7835],[1.3697,1.3080,28.0052],[0.9065,1.7284,27.6791],[0.6749,1.8372,27.4619],[0.4432,1.9461,27.2447],[0.3274,2.0005,27.1361],[1.1381,1.5109,27.8390],[1.3697,1.4096,28.0588],[1.1381,1.6195,27.8963],[1.3697,1.5107,28.1135],[1.6014,1.4019,28.3307],[1.6014,1.4951,28.3835],[1.6014,1.9402,28.6464],[1.3697,1.8059,28.2823],[1.6014,1.6766,28.4885],[0.9065,2.4805,28.1463],[1.1381,2.4252,28.3982],[1.3697,2.2696,28.5762],[0.3274,2.6277,27.5132],[0.2116,2.6981,27.4150],[1.3697,1.9001,28.3391],[1.6014,1.8527,28.5933],[1.6014,1.7648,28.5406],[1.3697,2.8266,29.2757],[1.6014,2.4008,29.0439],[-0.2940,-2.9000,25.2123],[-0.2940,2.9000,25.2123],[-0.2940,2.9000,12.0877],[-0.3000,0.7566,-0.0000],[-0.3000,-0.7948,0.0102],[-0.3000,2.1229,36.0229],[-0.3000,2.5375,35.3049],[-0.3000,0.8373,36.7652],[-0.3000,-0.7074,36.8000],[-0.3000,2.1052,0.7668],[-0.3000,-2.5375,35.3049],[-0.3000,-2.8339,34.7916],[-0.3000,-2.9000,31.4269],[-0.3000,-2.9000,2.1229],[-0.3000,-2.9000,3.5262],[-0.3000,-2.9000,3.6786],[-0.3000,-2.9000,3.8288],[-0.3000,-2.9000,4.0922],[-0.3000,-2.9000,4.4535],[-0.3000,-2.9000,4.6132],[-0.3000,-2.9000,4.7697],[-0.3000,-2.9000,4.9213],[-0.3000,-2.9000,5.0662],[-0.3000,-2.9000,5.2027],[-0.3000,-2.9000,5.3295],[-0.3000,-2.9000,5.4453],[-0.3000,-2.9000,5.5493],[-0.3000,-2.9000,25.2063],[-0.3000,-2.9000,25.2081],[-0.3000,-2.9000,5.6405],[-0.3000,-2.9000,5.7185],[-0.3000,-2.9000,25.2120],[-0.3000,-2.9000,25.3319],[-0.3000,-2.9000,5.7525],[-0.3000,-2.9000,5.7830],[-0.3000,-2.9000,26.7743],[-0.3000,-2.9000,5.8100],[-0.3000,-2.9000,5.9710],[-0.3000,-2.9000,6.3287],[-0.3000,-2.9000,7.1221],[-0.3000,-2.9000,7.1393],[-0.3000,-2.9000,7.1706],[-0.3000,-2.9000,7.2162],[-0.3000,-2.9000,7.2758],[-0.3000,-2.9000,7.3492],[-0.3000,-2.9000,7.4359],[-0.3000,-2.9000,7.5352],[-0.3000,-2.9000,7.6460],[-0.3000,-2.9000,7.7671],[-0.3000,-2.9000,7.8972],[-0.3000,-2.9000,8.0346],[-0.3000,-2.9000,8.1776],[-0.3000,-2.9000,8.3244],[-0.3000,-2.9000,9.6827],[-0.3000,-2.9000,12.0600],[-0.3000,-2.9000,11.9637],[-0.3000,2.8898,2.1052],[-0.3000,2.9000,3.5262],[-0.3000,2.9000,9.5775],[-0.3000,2.9000,12.0937],[-0.3000,2.9000,12.0919],[-0.3000,2.9000,32.5598],[-0.3000,2.9000,12.0880],[-0.3000,2.9000,11.7036],[-0.3000,2.9000,31.9684],[-0.3000,2.9000,25.2081],[-0.3000,2.9000,25.2120],[-0.3000,2.9000,25.2217],[-0.3000,2.9000,26.3123],[-0.3000,2.9000,30.3029],[-0.3000,-2.1332,0.7948],[-0.3000,-2.0627,36.0578],[-0.3000,1.9933,25.2063],[-0.3000,-1.9933,12.0937],[-0.3000,-0.7771,-0.0000],[-0.3000,-2.1229,0.7771],[-0.3000,2.8339,34.7916],[-0.3000,0.7771,36.8000],[-0.3000,0.7771,-0.0000],[-0.3000,-2.1229,36.0229],[-0.3000,-2.9000,32.5598],[-0.3000,-2.9000,3.9753],[-0.3000,-2.9000,4.2399],[-0.3000,-2.9000,25.2217],[-0.3000,-2.9000,26.3123],[-0.3000,-2.9000,30.3029],[-0.3000,-2.9000,11.4332],[-0.3000,-2.9000,12.0928],[-0.3000,2.1229,0.7771],[-0.3000,2.9000,2.1229],[-0.3000,2.9000,12.0784],[-0.3000,2.9000,9.6827],[-0.3000,2.9000,31.4269],[-0.3000,2.9000,25.2063],[-0.3000,2.9000,25.3319],[-0.3000,2.9000,26.7743],[-0.3000,-0.7771,36.8000],[-0.3000,2.9000,34.6771],[-0.3000,-2.9000,34.6771],[-0.3000,-2.9000,30.4119],[-0.3000,-2.9000,30.5128],[-0.3000,-2.9000,30.6063],[-0.3000,-2.9000,30.6926],[-0.3000,-2.9000,30.7721],[-0.3000,-2.9000,30.8452],[-0.3000,-2.9000,30.9123],[-0.3000,-2.9000,30.9736],[-0.3000,-2.9000,31.0294],[-0.3000,-2.9000,31.0799],[-0.3000,-2.9000,31.1256],[-0.3000,-2.9000,31.1664],[-0.3000,-2.9000,31.2028],[-0.3000,-2.9000,31.2348],[-0.3000,-2.9000,31.2626],[-0.3000,-2.9000,31.2864],[-0.3000,-2.9000,31.3063],[-0.3000,-2.9000,31.3225],[-0.3000,-2.9000,31.3350],[-0.3000,-2.9000,31.3440],[-0.3000,-2.9000,31.3496],[-0.3000,-2.9000,31.3517],[-0.3000,-2.9000,12.0937],[-0.3000,-2.9000,12.0934],[-0.3000,2.9000,9.5875],[-0.3000,2.9000,11.9681],[-0.3000,2.9000,30.4119],[-0.3000,2.9000,30.5128],[-0.3000,2.9000,30.6063],[-0.3000,2.9000,30.6926],[-0.3000,2.9000,30.7721],[-0.3000,2.9000,30.8452],[-0.3000,2.9000,30.9123],[-0.3000,2.9000,30.9736],[-0.3000,2.9000,31.0294],[-0.3000,2.9000,31.0799],[-0.3000,2.9000,31.1256],[-0.3000,2.9000,31.1664],[-0.3000,2.9000,31.2028],[-0.3000,2.9000,31.2348],[-0.3000,2.9000,31.2626],[-0.3000,2.9000,31.2864],[-0.3000,2.9000,31.3063],[-0.3000,2.9000,31.3517],[-0.3000,2.9000,31.3225],[-0.3000,2.9000,31.3350],[-0.3000,2.9000,31.3496],[-0.3000,2.9000,31.3440]],
 faces=[[2,1,0],[3,2,0],[6,5,4],[9,8,7],[9,7,10],[12,11,3],[11,14,13],[15,14,11],[7,8,16],[17,9,10],[18,9,17],[18,19,9],[20,19,18],[21,19,20],[21,22,19],[23,22,21],[24,22,23],[25,22,24],[26,22,25],[27,22,26],[28,27,26],[27,29,22],[29,30,22],[30,31,22],[34,33,32],[32,36,35],[32,35,34],[38,37,22],[37,39,22],[39,40,22],[40,41,22],[42,22,41],[42,43,22],[22,43,44],[43,45,44],[45,46,44],[45,47,46],[47,48,46],[47,49,48],[48,49,50],[51,50,49],[52,51,49],[52,53,51],[52,54,53],[57,56,55],[57,55,58],[61,60,59],[59,62,32],[32,33,61],[59,32,61],[64,63,59],[64,59,60],[66,65,47],[66,47,45],[42,67,43],[68,43,67],[69,43,68],[70,43,69],[71,43,70],[71,72,43],[73,72,71],[74,72,73],[75,72,74],[76,54,66],[77,76,75],[78,76,77],[79,76,78],[48,50,80],[48,80,81],[46,48,81],[46,81,82],[44,46,82],[44,82,83],[22,44,83],[22,83,19],[81,80,84],[87,86,85],[87,85,88],[91,90,89],[91,89,92],[95,94,93],[98,97,96],[98,96,99],[101,84,100],[101,100,102],[105,104,103],[105,103,106],[109,108,107],[109,107,110],[113,112,111],[113,111,114],[117,116,115],[100,1,102],[102,1,2],[118,102,2],[8,13,14],[65,52,49],[65,49,47],[72,66,45],[72,45,43],[121,120,119],[121,119,122],[100,84,123],[100,123,124],[127,126,125],[125,129,128],[125,128,127],[132,131,130],[132,130,133],[136,135,134],[136,137,135],[135,137,138],[141,140,139],[141,139,142],[145,144,143],[145,143,146],[148,147,126],[148,126,127],[151,150,149],[151,149,152],[138,154,153],[155,153,154],[155,156,153],[158,137,157],[158,159,137],[22,31,160],[22,160,38],[163,162,161],[161,165,164],[161,164,163],[167,166,154],[166,155,154],[156,168,153],[168,169,153],[153,169,170],[153,170,171],[153,171,172],[153,172,173],[153,173,174],[153,174,175],[153,175,176],[176,175,177],[176,177,178],[176,178,179],[176,179,180],[176,180,181],[183,181,182],[183,184,181],[176,181,184],[176,184,185],[176,185,186],[176,186,187],[176,187,188],[189,176,188],[189,188,190],[191,189,190],[191,190,192],[193,191,192],[193,192,194],[195,193,194],[195,194,123],[123,194,196],[123,196,124],[124,196,197],[124,197,198],[197,199,198],[199,200,198],[199,201,200],[200,203,202],[101,9,82],[82,81,84],[82,84,101],[206,205,204],[206,204,207],[210,209,208],[210,208,211],[195,80,50],[195,50,212],[190,188,213],[188,187,214],[188,214,215],[188,215,216],[188,216,213],[213,216,217],[213,217,218],[213,218,219],[213,219,220],[220,219,221],[220,221,222],[220,222,223],[222,224,223],[223,224,225],[223,225,203],[212,193,195],[212,191,193],[212,226,191],[227,226,212],[227,228,226],[134,135,229],[134,229,227],[226,228,191],[6,231,230],[6,230,232],[234,233,6],[232,234,6],[114,111,235],[237,236,114],[235,237,114],[240,239,238],[240,238,241],[242,153,176],[242,176,189],[228,242,189],[228,189,191],[135,138,242],[138,153,242],[135,242,228],[76,243,54],[245,244,243],[246,244,245],[246,245,79],[247,79,78],[248,79,247],[250,246,249],[253,252,251],[251,255,254],[253,251,254],[252,256,251],[259,258,257],[259,257,260],[253,254,261],[264,263,262],[263,265,262],[262,265,266],[265,267,266],[266,267,268],[267,73,268],[268,73,71],[247,78,77],[247,77,269],[247,269,270],[270,269,265],[263,270,265],[269,77,75],[269,75,74],[269,74,267],[267,74,73],[268,71,271],[71,70,271],[271,70,272],[70,69,272],[275,274,273],[273,274,276],[277,69,68],[277,68,278],[278,68,67],[278,67,42],[278,42,41],[278,41,279],[280,278,279],[280,279,40],[280,40,39],[279,41,40],[280,39,281],[281,39,37],[281,37,38],[281,38,160],[281,160,31],[30,281,31],[282,30,29],[283,30,282],[283,281,30],[283,280,281],[282,29,27],[282,27,284],[285,282,284],[287,285,286],[287,282,285],[287,283,282],[288,283,287],[291,290,289],[290,277,289],[292,277,290],[292,271,277],[292,268,271],[261,293,288],[296,295,294],[297,290,291],[298,252,253],[298,250,252],[299,280,283],[264,262,293],[293,262,300],[262,266,300],[300,266,292],[266,268,292],[255,249,301],[255,301,302],[302,301,270],[302,270,263],[249,248,301],[248,247,301],[301,247,270],[251,256,255],[254,255,302],[265,269,267],[254,302,303],[303,302,263],[293,300,297],[297,300,290],[300,292,290],[289,277,278],[289,278,280],[299,289,280],[286,28,304],[307,306,305],[305,309,308],[308,311,310],[307,305,308],[308,310,307],[314,313,312],[317,316,315],[317,315,318],[312,320,319],[321,146,317],[321,317,322],[320,323,319],[323,324,319],[323,325,324],[325,326,324],[325,327,326],[326,327,328],[327,329,328],[329,330,328],[329,331,330],[331,332,330],[331,333,332],[332,333,334],[333,335,334],[335,336,334],[335,337,336],[337,338,336],[337,339,338],[338,339,340],[339,341,340],[341,342,340],[341,343,342],[342,343,344],[343,11,344],[344,11,12],[28,26,345],[304,347,346],[304,346,348],[348,346,323],[320,348,323],[26,25,349],[345,351,350],[345,350,352],[352,350,327],[325,352,327],[25,24,353],[354,349,25],[353,355,354],[354,25,353],[358,357,356],[358,356,359],[362,361,360],[362,360,363],[361,362,364],[349,354,365],[349,365,366],[331,366,365],[329,366,331],[353,24,367],[24,23,367],[367,23,21],[367,21,368],[21,20,368],[368,20,369],[20,18,369],[18,370,369],[18,17,370],[17,10,370],[370,10,343],[343,10,7],[343,7,16],[343,16,15],[343,15,11],[12,372,371],[375,374,373],[376,374,375],[376,375,377],[378,376,377],[378,377,379],[380,378,379],[380,379,381],[382,380,381],[382,381,383],[384,382,383],[385,384,383],[386,384,385],[387,386,385],[388,386,387],[388,387,389],[390,388,389],[390,389,391],[392,390,391],[392,391,393],[394,392,393],[394,393,395],[396,394,395],[319,324,397],[400,399,398],[401,399,400],[402,401,400],[403,401,402],[404,403,402],[405,403,404],[406,405,404],[406,407,405],[408,407,406],[409,407,408],[410,409,408],[411,409,410],[412,411,410],[413,411,412],[414,413,412],[415,413,414],[416,415,414],[417,415,416],[418,417,416],[419,417,418],[420,419,418],[421,419,420],[395,393,422],[424,423,359],[398,426,425],[428,427,424],[430,406,429],[54,243,431],[54,431,136],[430,429,432],[406,404,429],[434,433,428],[437,436,435],[437,435,438],[414,412,439],[287,319,434],[367,368,440],[440,368,369],[440,369,339],[339,369,341],[353,367,441],[367,440,441],[337,441,440],[337,440,339],[353,441,355],[355,441,335],[335,441,337],[351,366,350],[351,349,366],[347,352,346],[347,345,352],[313,348,312],[313,304,348],[312,348,320],[341,369,370],[341,370,343],[354,355,365],[365,355,333],[331,365,333],[333,355,335],[327,350,329],[350,366,329],[323,346,325],[325,346,352],[342,344,442],[442,344,443],[442,443,376],[376,443,374],[340,342,444],[444,342,442],[444,442,378],[378,442,376],[338,340,445],[445,340,444],[445,444,380],[380,444,378],[336,338,446],[446,338,445],[446,445,382],[382,445,380],[334,336,447],[447,336,446],[447,446,384],[446,382,384],[332,334,448],[448,334,447],[448,447,386],[386,447,384],[330,332,449],[449,332,448],[449,448,388],[448,386,388],[328,330,450],[450,330,449],[450,449,390],[390,449,388],[326,328,451],[451,328,450],[451,450,392],[392,450,390],[324,326,452],[452,326,451],[452,451,394],[451,392,394],[397,452,396],[397,324,452],[396,452,394],[434,453,433],[422,421,420],[434,319,397],[422,420,453],[434,397,422],[422,453,434],[287,286,314],[312,319,287],[287,314,312],[240,455,454],[240,454,456],[1,100,124],[1,124,198],[420,418,453],[418,433,453],[418,416,433],[416,457,433],[416,414,457],[460,459,458],[460,458,461],[457,414,439],[428,433,457],[439,462,427],[428,457,439],[428,439,427],[412,462,439],[412,410,462],[462,410,427],[410,408,427],[408,430,427],[404,432,429],[408,406,430],[404,402,432],[402,423,432],[402,400,423],[3,11,13],[3,13,2],[400,398,425],[421,463,419],[422,463,421],[422,393,463],[464,417,419],[463,464,419],[463,391,464],[393,391,463],[417,465,415],[464,465,417],[464,389,465],[391,389,464],[466,413,415],[465,466,415],[465,387,466],[389,387,465],[413,467,411],[466,467,413],[466,385,467],[387,385,466],[411,468,409],[467,468,411],[467,383,468],[467,385,383],[409,469,407],[409,468,469],[468,381,469],[383,381,468],[407,470,405],[469,470,407],[469,379,470],[381,379,469],[471,403,405],[470,471,405],[470,377,471],[379,377,470],[401,371,399],[403,472,401],[471,472,403],[471,375,472],[377,375,471],[472,373,371],[472,371,401],[472,375,373],[12,473,372],[12,3,473],[3,0,473],[372,473,474],[477,476,475],[477,475,478],[372,359,426],[426,398,399],[399,371,372],[426,399,372],[203,200,201],[203,201,223],[360,480,479],[479,482,481],[481,484,483],[483,485,360],[360,479,481],[360,481,483],[488,487,486],[491,490,489],[491,489,492],[493,145,146],[493,146,321],[495,216,494],[495,494,496],[423,424,427],[427,430,432],[427,432,423],[499,498,497],[499,497,500],[503,502,501],[501,505,504],[504,507,506],[506,508,503],[503,501,504],[504,506,503],[511,510,509],[481,512,509],[481,509,510],[515,514,513],[515,513,516],[519,518,517],[519,517,520],[277,271,272],[277,272,69],[482,522,521],[521,523,512],[521,512,482],[526,525,524],[526,524,527],[528,98,99],[528,99,529],[532,531,530],[532,530,533],[536,535,534],[534,538,537],[536,534,537],[540,534,539],[543,542,541],[541,545,544],[543,541,544],[146,143,316],[146,316,317],[461,458,546],[461,546,547],[261,254,303],[303,263,264],[264,293,261],[261,303,264],[550,549,548],[550,548,551],[554,553,552],[555,553,554],[555,556,553],[559,558,557],[560,555,554],[557,555,560],[562,561,559],[558,563,556],[562,564,561],[565,564,562],[565,566,564],[567,566,565],[566,568,564],[568,569,564],[564,569,561],[561,569,570],[561,570,571],[571,570,563],[573,572,485],[576,575,574],[576,577,575],[578,577,576],[581,580,579],[581,579,582],[581,582,583],[583,582,584],[585,583,584],[585,584,586],[587,585,586],[587,586,588],[589,587,588],[589,588,590],[591,589,590],[591,590,592],[591,592,593],[593,592,594],[595,593,594],[595,594,596],[597,595,596],[597,596,598],[597,598,599],[599,598,600],[601,599,600],[602,321,322],[602,322,603],[605,86,604],[605,604,606],[556,607,553],[610,609,608],[610,611,609],[612,611,610],[612,613,611],[614,613,612],[615,613,614],[571,563,558],[559,561,571],[559,571,558],[618,617,616],[617,619,616],[616,619,620],[619,621,620],[620,621,622],[621,623,622],[622,623,624],[623,625,624],[624,625,626],[625,627,626],[626,627,591],[627,589,591],[552,628,573],[631,630,629],[631,632,630],[633,632,631],[633,634,632],[590,634,633],[588,634,590],[553,635,552],[635,636,552],[636,628,552],[637,628,636],[637,638,628],[639,638,637],[639,640,638],[594,640,639],[594,592,640],[556,641,608],[608,609,642],[642,607,556],[556,608,642],[15,16,8],[15,8,14],[645,644,643],[645,643,646],[563,641,556],[649,648,647],[650,649,568],[480,651,650],[652,505,501],[655,654,653],[655,653,656],[657,619,617],[660,659,658],[660,658,661],[658,662,661],[661,662,663],[662,664,663],[663,664,623],[664,625,623],[360,665,363],[667,437,666],[361,364,659],[659,364,658],[665,669,668],[89,671,670],[670,673,672],[670,672,89],[676,675,674],[677,676,674],[677,674,678],[679,677,678],[679,678,680],[679,680,681],[681,680,682],[664,681,682],[664,682,625],[669,485,577],[577,485,683],[577,683,575],[580,684,579],[580,578,684],[687,686,685],[689,688,687],[687,685,689],[690,363,677],[690,677,679],[691,690,679],[691,679,681],[691,681,662],[662,681,664],[638,631,629],[638,629,628],[692,477,478],[692,478,693],[696,695,694],[696,694,697],[700,699,698],[702,699,701],[702,698,699],[705,704,703],[705,706,704],[707,706,705],[707,708,706],[584,708,707],[584,582,708],[711,710,709],[713,712,710],[711,713,710],[632,715,714],[715,703,714],[705,703,715],[706,716,704],[717,572,716],[706,717,716],[708,717,706],[718,574,572],[717,718,572],[719,718,717],[708,719,717],[582,719,708],[720,599,601],[607,720,601],[721,720,607],[642,721,607],[609,721,642],[722,597,599],[722,599,720],[723,722,720],[721,723,720],[724,723,721],[609,724,721],[611,724,609],[725,595,597],[722,725,597],[726,725,722],[726,722,723],[727,726,723],[724,727,723],[728,727,724],[611,728,724],[613,728,611],[626,591,593],[729,593,595],[725,729,595],[730,729,725],[726,730,725],[731,730,726],[727,731,726],[732,731,727],[728,732,727],[733,732,728],[733,728,613],[615,733,613],[734,587,589],[627,734,589],[682,734,627],[625,682,627],[735,585,587],[734,735,587],[680,735,734],[682,680,734],[736,583,585],[735,736,585],[678,736,735],[680,678,735],[668,580,581],[737,581,583],[737,583,736],[674,737,736],[678,674,736],[582,579,719],[579,684,738],[684,578,738],[738,578,576],[584,707,586],[586,707,739],[588,586,739],[588,739,634],[592,633,640],[592,590,633],[596,594,639],[596,639,740],[596,740,598],[598,740,741],[610,608,641],[742,610,641],[612,610,742],[743,612,742],[743,614,612],[620,731,732],[620,622,731],[622,730,731],[622,624,730],[624,729,730],[624,626,729],[626,593,729],[616,620,732],[616,732,733],[618,616,733],[663,623,621],[744,663,621],[744,661,663],[651,661,744],[660,661,651],[744,621,619],[658,691,662],[658,364,691],[364,690,691],[362,690,364],[362,363,690],[649,742,648],[743,742,649],[747,746,745],[657,744,619],[657,651,744],[674,675,737],[738,718,719],[579,738,719],[738,576,718],[739,707,705],[739,705,715],[739,715,634],[634,715,632],[640,631,638],[640,633,631],[741,740,635],[740,637,635],[740,639,637],[635,637,636],[718,576,574],[675,668,737],[737,668,581],[665,485,669],[748,140,141],[748,141,749],[360,485,665],[751,483,750],[754,753,752],[755,753,754],[756,755,754],[757,755,756],[758,757,756],[759,757,758],[760,759,758],[761,759,760],[762,761,760],[764,763,762],[764,762,765],[765,767,766],[766,764,765],[766,767,768],[768,767,769],[768,769,770],[770,769,771],[770,771,772],[772,771,773],[772,773,774],[774,773,775],[774,775,776],[776,775,777],[776,777,778],[778,777,779],[778,779,780],[780,779,781],[780,781,782],[782,781,783],[782,783,784],[784,783,511],[784,511,785],[785,511,509],[785,509,512],[482,512,481],[484,786,483],[786,787,483],[790,789,788],[790,788,791],[793,792,787],[794,792,793],[795,794,793],[796,794,795],[797,796,795],[798,796,797],[799,798,797],[800,798,799],[801,800,799],[802,800,801],[775,802,801],[773,802,775],[481,510,484],[805,804,803],[805,803,806],[809,808,807],[809,810,808],[811,810,809],[811,812,810],[813,812,811],[813,797,812],[799,797,813],[816,815,814],[819,818,817],[819,817,820],[523,785,512],[821,785,523],[821,784,785],[822,784,821],[822,782,784],[823,782,822],[823,780,782],[824,780,823],[824,778,780],[825,778,824],[825,776,778],[826,776,825],[826,774,776],[827,774,826],[827,772,774],[828,772,827],[828,770,772],[829,770,828],[829,768,770],[830,768,829],[830,766,768],[831,766,830],[831,764,766],[833,832,479],[836,835,834],[836,834,837],[839,474,838],[839,838,840],[843,842,841],[843,841,844],[846,821,845],[846,822,821],[848,847,833],[850,825,849],[849,825,824],[848,852,851],[854,853,847],[848,851,854],[848,854,847],[854,828,853],[853,828,827],[852,830,851],[852,831,830],[763,751,855],[761,762,763],[763,855,856],[857,759,761],[763,856,857],[761,763,857],[857,856,858],[857,858,759],[759,858,757],[859,855,751],[13,8,118],[13,118,2],[859,860,855],[855,860,861],[856,855,861],[856,861,858],[810,862,808],[484,510,807],[807,862,786],[807,786,484],[807,808,862],[865,864,863],[511,866,510],[783,866,511],[783,867,866],[781,867,783],[781,868,867],[779,868,781],[779,869,868],[777,869,779],[777,801,869],[775,801,777],[872,871,870],[873,871,872],[874,873,872],[875,873,874],[876,875,874],[877,875,876],[878,877,876],[879,877,878],[880,879,878],[881,879,880],[769,881,880],[767,881,769],[794,882,792],[883,882,794],[883,870,882],[872,870,883],[886,885,884],[886,884,887],[873,750,871],[888,750,873],[888,752,750],[754,752,888],[351,345,26],[351,26,349],[861,860,889],[755,890,753],[891,890,755],[891,889,890],[861,889,891],[866,807,510],[866,809,807],[867,809,866],[867,811,809],[868,811,867],[868,813,811],[869,813,868],[869,799,813],[893,892,800],[893,876,892],[876,874,892],[801,799,869],[878,876,893],[894,878,893],[880,878,894],[771,880,894],[769,880,771],[894,893,802],[802,893,800],[896,895,879],[896,758,895],[758,756,895],[760,758,896],[897,760,896],[762,760,897],[765,762,897],[897,896,881],[881,896,879],[879,895,877],[895,898,877],[877,898,875],[898,888,875],[875,888,873],[895,756,898],[800,892,798],[892,899,798],[798,899,796],[899,883,796],[796,883,794],[892,874,899],[797,795,812],[812,795,900],[812,900,810],[810,900,862],[767,897,881],[765,897,767],[773,894,802],[771,894,773],[832,523,521],[832,521,522],[845,821,523],[845,523,832],[901,823,822],[901,822,846],[902,824,823],[849,824,902],[850,826,825],[847,827,826],[847,826,850],[853,827,847],[854,829,828],[851,830,829],[851,829,854],[858,861,891],[858,891,757],[757,891,755],[898,754,888],[756,754,898],[899,872,883],[874,872,899],[900,786,862],[900,793,786],[795,793,900],[793,787,786],[815,751,763],[815,763,814],[816,814,903],[904,903,848],[907,906,905],[907,905,908],[911,910,909],[814,764,903],[814,763,764],[914,913,912],[914,912,915],[918,917,916],[918,916,919],[902,823,901],[748,921,920],[748,920,922],[925,924,923],[925,923,926],[929,928,927],[929,927,930],[933,932,931],[931,932,934],[934,863,935],[863,864,936],[936,864,937],[934,932,865],[934,865,863],[939,933,938],[816,903,904],[942,941,940],[942,940,943],[943,940,944],[943,944,945],[944,946,945],[949,948,947],[949,950,948],[949,951,950],[951,952,950],[951,953,952],[953,954,952],[953,955,954],[955,956,954],[955,957,956],[957,958,956],[959,958,957],[959,960,958],[959,961,960],[961,962,960],[961,963,962],[963,964,962],[931,965,964],[933,931,966],[933,966,967],[969,968,938],[933,967,970],[969,938,933],[970,969,933],[973,972,971],[973,971,974],[970,967,975],[970,975,976],[976,975,977],[976,977,978],[978,977,979],[978,979,980],[979,955,980],[953,980,955],[965,935,981],[984,983,982],[984,982,985],[962,964,986],[962,986,987],[960,962,987],[960,987,988],[958,960,988],[958,988,989],[956,958,989],[956,989,990],[956,990,954],[954,990,991],[952,954,991],[952,991,992],[950,952,992],[950,992,993],[950,993,948],[996,995,994],[997,996,994],[999,998,997],[999,997,994],[1001,1000,999],[1002,1001,999],[999,994,1003],[999,1003,1002],[1006,1005,1004],[1006,1004,1007],[1009,948,1008],[935,1011,1010],[1014,1013,1012],[1014,1012,1015],[0,1,198],[0,198,200],[981,1017,1016],[1016,1017,1018],[1016,1018,1019],[1019,1018,1020],[1019,1020,1021],[1021,1020,1022],[1023,1021,1022],[1023,1022,1024],[1025,1023,1024],[1025,1024,1026],[1027,1025,1026],[1027,1026,1028],[1029,1027,1028],[1029,1028,1030],[1029,1030,1031],[1008,1031,1032],[1011,1033,1010],[506,936,508],[1034,507,504],[1034,504,1035],[1018,1034,1035],[1018,1035,1020],[508,1036,503],[1037,501,502],[652,501,1037],[1022,652,1037],[1022,1020,652],[1032,1038,1036],[1038,1039,1036],[503,1036,1039],[1040,503,1039],[1041,503,1040],[1026,1041,1040],[1026,1024,1041],[1042,1009,939],[1043,1042,939],[1046,1045,1044],[1048,1046,1047],[1051,1050,1049],[1051,1049,535],[562,559,557],[562,557,560],[1043,1052,1042],[1052,943,1042],[1042,943,945],[961,1054,1053],[959,1054,961],[1057,1056,1055],[1055,515,516],[1055,516,1057],[992,1029,1031],[992,991,1029],[991,1027,1029],[990,1027,991],[990,1025,1027],[990,989,1025],[989,1023,1025],[989,988,1023],[988,1021,1023],[987,1021,988],[987,1019,1021],[987,986,1019],[986,1016,1019],[986,1058,1016],[1058,981,1016],[1028,1040,1038],[1026,1040,1028],[1008,1032,1036],[142,139,972],[142,972,973],[1061,1060,1059],[347,304,28],[347,28,345],[968,1062,938],[938,1062,1063],[1063,1062,1064],[1063,1064,1065],[1065,1064,1066],[1065,1066,1067],[1067,1066,949],[1067,949,947],[969,970,976],[969,976,1068],[968,969,1068],[968,1068,1062],[941,1063,940],[941,938,1063],[1052,942,943],[961,1053,963],[1069,959,957],[979,1069,957],[977,1069,979],[979,957,955],[951,1070,953],[951,1066,1070],[1064,1070,1066],[949,1066,951],[1072,834,1071],[1072,1071,1073],[944,1067,946],[944,1065,1067],[940,1065,944],[940,1063,1065],[953,1070,980],[1074,980,1070],[1074,978,980],[1068,978,1074],[1068,976,978],[1064,1074,1070],[1069,1054,959],[1075,1054,1069],[1075,1076,1054],[966,1076,1075],[977,1075,1069],[1017,1078,1077],[1078,1010,1077],[1077,1010,506],[1010,1033,506],[1017,1034,1018],[1017,1077,1034],[1077,507,1034],[1077,506,507],[1020,1035,652],[1035,505,652],[1035,504,505],[1022,1037,1024],[1024,1037,1041],[1041,1037,502],[1041,502,503],[1040,1039,1038],[1068,1074,1062],[1062,1074,1064],[975,966,1075],[975,1075,977],[967,966,975],[999,1000,1079],[1082,1081,1080],[1080,1081,311],[1081,310,311],[1084,1083,490],[1086,1083,1085],[1084,1085,1083],[306,1087,305],[1088,1087,306],[1088,1089,1087],[1090,1089,1088],[1091,1089,1090],[1091,1090,1092],[1093,1091,1092],[1093,1092,1094],[1095,1093,1094],[1096,1095,1094],[1096,1097,1095],[1098,1097,1096],[1098,1099,1097],[1100,1099,1098],[1101,1099,1100],[1102,1101,1100],[1103,1101,1102],[1104,1103,1102],[1104,1105,1103],[1106,1105,1104],[1106,1107,1105],[1059,1060,1108],[1111,1110,1109],[1109,1113,1112],[1112,1114,1111],[1111,1109,1112],[1114,1112,1115],[1118,1117,1116],[1116,1117,1119],[1117,1120,1119],[1119,1120,1121],[1120,1122,1121],[1121,1122,1123],[1126,1125,1124],[1126,1124,1127],[1128,1126,1127],[1128,1127,1129],[1130,1128,1129],[1130,1129,1131],[1132,1130,1131],[1132,1131,1133],[1134,1132,1133],[1134,1133,1135],[1097,1134,1135],[1097,1135,1095],[1061,998,999],[997,1136,996],[996,1136,995],[1136,1137,995],[995,1137,1138],[1137,1096,1138],[1138,1096,1094],[1061,1059,1139],[1061,1139,1140],[1061,1140,998],[1140,1141,998],[998,1141,1142],[1141,1143,1142],[1142,1143,1144],[1143,1100,1144],[1144,1100,1098],[1145,1108,1060],[1060,1146,1118],[1118,1116,1145],[1145,1060,1118],[918,1148,1147],[1147,1149,917],[1147,917,918],[1060,1150,1146],[1151,1146,1150],[1151,1150,1152],[1146,1151,1153],[1151,1152,1154],[1154,1156,1155],[1155,1158,1157],[1160,983,1159],[1127,1124,1161],[1164,1163,1162],[1165,1163,1164],[1166,1165,1164],[1167,1165,1166],[1168,1167,1166],[1131,1167,1168],[1133,1131,1168],[1169,1162,1163],[1163,1157,1158],[1171,1170,1169],[1163,1158,1171],[1169,1163,1171],[1174,1173,1172],[1174,1172,1175],[1176,1169,1170],[1177,1169,1176],[1178,1177,1176],[1179,1177,1178],[1180,1179,1178],[1181,1179,1180],[1182,1181,1180],[1183,1181,1182],[1184,1183,1182],[1135,1183,1184],[1095,1135,1184],[1176,1170,1185],[1186,1176,1185],[1178,1176,1186],[1187,1178,1186],[1180,1178,1187],[1188,1180,1187],[1182,1180,1188],[1189,1182,1188],[1184,1182,1189],[1093,1184,1189],[1095,1184,1093],[1190,1186,1185],[1079,1000,1082],[1082,1080,1191],[1082,1191,1079],[1193,1187,1192],[1188,1187,1193],[1194,1188,1193],[1189,1188,1194],[1091,1189,1194],[1093,1189,1091],[309,1190,308],[1193,1192,1195],[1079,311,308],[1191,311,1079],[1080,311,1191],[997,1142,1136],[998,1142,997],[1003,1196,1002],[1002,1196,1197],[1196,1198,1197],[1197,1198,1199],[1198,1090,1199],[1199,1090,1088],[994,995,1200],[994,1200,1003],[1003,1200,1196],[1002,1197,1001],[1001,1201,1000],[1001,1197,1201],[1197,1199,1201],[1000,1202,1082],[1000,1201,1202],[1201,1203,1202],[1201,1199,1203],[1199,1088,1203],[1107,1204,1105],[1107,1108,1204],[1108,1205,1204],[1108,1145,1205],[1145,1116,1205],[1105,1206,1103],[1105,1204,1206],[1204,1207,1206],[1204,1205,1207],[1205,1208,1207],[1205,1116,1208],[1116,1119,1208],[1103,1209,1101],[1103,1206,1209],[1206,1210,1209],[1206,1207,1210],[1207,1211,1210],[1207,1208,1211],[1208,1212,1211],[1208,1119,1212],[1119,1121,1212],[1099,1134,1097],[1101,1213,1099],[1101,1209,1213],[1209,1214,1213],[1209,1210,1214],[1210,1215,1214],[1210,1211,1215],[1211,1216,1215],[1211,1212,1216],[1212,1217,1216],[1212,1121,1217],[1121,1123,1217],[1091,1194,1089],[1089,1194,1218],[1089,1218,1087],[1087,1218,309],[1087,309,305],[1203,1088,306],[1219,306,307],[1219,307,310],[1081,1219,310],[1198,1092,1090],[1220,1092,1198],[1220,1094,1092],[1138,1094,1220],[1144,1098,1137],[1137,1098,1096],[1143,1102,1100],[1221,1102,1143],[1221,1104,1102],[1222,1104,1221],[1118,1146,1117],[1146,1153,1117],[1117,1153,1120],[1153,1223,1120],[1120,1223,1122],[848,831,852],[848,903,764],[848,764,831],[1215,1216,1128],[1215,1128,1130],[1214,1215,1130],[1214,1130,1132],[1213,1214,1132],[1213,1132,1134],[1099,1213,1134],[1216,1126,1128],[1217,1126,1216],[1217,1125,1126],[1131,1129,1167],[1129,1224,1167],[1167,1224,1165],[1224,1157,1165],[1165,1157,1163],[1226,1225,688],[1226,688,695],[1129,1127,1224],[1168,1166,1181],[1181,1166,1179],[1179,1164,1177],[1166,1164,1179],[1133,1168,1183],[1183,1168,1181],[1151,1154,1153],[1153,1154,1223],[1127,1161,1224],[1224,1161,1157],[1164,1162,1177],[1177,1162,1169],[1218,1195,309],[1218,1193,1195],[1194,1193,1218],[1135,1133,1183],[1202,1203,1219],[1203,306,1219],[1202,1219,1081],[1196,1220,1198],[1200,1220,1196],[1200,1138,1220],[995,1138,1200],[1142,1144,1136],[1136,1144,1137],[1139,1222,1221],[1139,1221,1141],[1141,1221,1143],[1140,1139,1141],[1082,1202,1081],[1228,1045,1227],[1079,308,1228],[308,1229,1228],[553,607,601],[600,598,741],[553,601,600],[741,635,553],[553,600,741],[1232,1231,1230],[1232,1230,1233],[1234,1044,1045],[1235,1046,1044],[1236,1046,1235],[1236,1047,1046],[1236,1237,1047],[1237,1048,1047],[1237,1238,1048],[1171,1238,1237],[1171,1158,1238],[308,1190,1229],[1190,1185,1234],[1185,1170,1236],[1170,1237,1236],[1170,1171,1237],[485,572,574],[575,683,485],[574,575,485],[1241,1240,1239],[1241,1239,1242],[1245,1244,1243],[1245,1243,1246],[426,359,423],[423,400,425],[423,425,426],[842,982,1160],[842,843,982],[843,1247,982],[844,1247,843],[844,1248,1247],[1249,1248,844],[1249,552,1248],[560,844,841],[1160,982,983],[1252,1251,1250],[1149,1253,1250],[1149,1250,1251],[1247,985,982],[397,396,395],[397,395,422],[1255,1254,57],[1255,57,1256],[676,677,363],[665,668,675],[675,676,363],[363,665,675],[1259,1258,1257],[1262,1261,1260],[1263,485,1258],[573,485,1263],[552,573,1248],[1266,1265,1264],[1247,1248,1259],[984,985,1257],[983,984,1159],[933,939,1267],[1267,1269,1268],[1267,1268,933],[1272,1271,1270],[1270,1274,1273],[1275,1272,1270],[1270,1273,1275],[815,1277,1276],[1276,1277,1278],[1276,1278,751],[815,1276,751],[1280,912,1279],[1279,1282,1281],[1279,1281,1280],[1279,1283,1282],[933,1268,1284],[1284,1268,1285],[1284,1285,932],[933,1284,932],[1288,1287,1286],[1286,1290,1289],[1291,1288,1286],[1286,1289,1291],[835,1071,834],[1294,1293,1292],[1294,1292,1295],[1071,1296,1073],[1299,1298,1297],[1302,1301,1300],[1302,1300,1303],[1304,1079,1298],[999,1079,1304],[1307,1306,1305],[1307,1305,1308],[1061,999,1309],[1309,1299,1296],[1073,1297,1072],[580,668,669],[669,577,578],[580,669,578],[834,1072,837],[1311,837,1310],[1310,1313,1312],[1311,1310,1312],[1280,1281,1314],[1280,1314,1315],[1313,1227,1312],[1298,1317,1316],[1079,1317,1298],[837,1072,1310],[1072,1313,1310],[1297,1313,1072],[1297,1316,1313],[1297,1298,1316],[837,1311,1318],[1319,837,1318],[836,837,1319],[1320,836,1319],[1323,1322,1321],[1323,1321,1324],[1327,1326,1325],[1325,1326,1328],[1326,1329,1328],[1328,1329,1330],[1330,1329,1331],[1330,1331,1332],[1335,1334,1333],[1335,1333,1336],[1337,1335,1336],[1338,1337,1336],[1339,1337,1338],[1339,1338,1340],[835,646,643],[645,1341,644],[644,1341,1342],[1342,1341,1343],[1346,1345,1344],[1346,1344,1347],[1349,1343,1348],[1349,1348,1350],[1350,1348,1351],[1318,1311,1352],[1342,1350,1353],[1342,1343,1349],[1342,1349,1350],[1331,1312,1354],[1356,1354,1355],[1359,1358,1357],[1359,1357,1360],[1361,1359,1360],[1341,1361,1360],[645,1361,1341],[1357,1355,1261],[1262,1357,1261],[1360,1357,1262],[1343,1360,1262],[1341,1360,1343],[1363,1362,1322],[1363,1322,1323],[1348,1262,1260],[1348,1260,1351],[1350,1364,1353],[1342,1353,643],[644,1342,643],[1367,1366,1365],[1367,1365,1368],[1365,1369,1368],[1368,1369,1335],[1335,1369,1334],[1367,1368,1370],[1370,1368,1337],[1368,1335,1337],[1329,1352,1331],[1329,1318,1352],[1320,1319,1327],[1326,1318,1329],[1319,1318,1326],[1327,1319,1326],[645,646,1361],[1366,1325,1328],[1366,1328,1365],[431,243,244],[431,244,1371],[1365,1328,1330],[1365,1330,1369],[1369,1330,1332],[1373,1372,1359],[1373,1338,1372],[1338,1336,1372],[1340,1373,646],[1340,1338,1373],[646,1373,1361],[1373,1359,1361],[1339,1370,1337],[1359,1372,1358],[1372,1336,1356],[1343,1262,1348],[1336,1333,1356],[1234,1185,1235],[1234,1235,1044],[1185,1236,1235],[1267,1375,1374],[1378,1377,1376],[1378,1376,1379],[1381,1375,1380],[1375,1382,1380],[1269,1383,240],[1269,240,1268],[1381,1383,1374],[1385,1384,1285],[1268,1385,1285],[1268,240,1385],[1049,1050,1386],[1049,1386,110],[687,688,1278],[1277,687,1278],[1277,686,687],[1389,1388,1387],[1389,1387,1390],[487,488,1391],[487,1391,1303],[1324,1321,1392],[1324,1392,1393],[1278,1225,1394],[1278,688,1225],[1395,1394,1225],[151,1397,1396],[1395,1225,151],[151,1396,1398],[1398,1395,151],[1401,1400,1399],[1402,1401,1399],[1399,1404,1403],[1403,1405,1402],[1399,1403,1402],[1407,1406,1307],[1407,1307,1408],[1316,1317,1227],[1316,1227,1313],[838,0,200],[838,200,840],[1411,1410,1409],[1385,240,241],[241,1412,1384],[1385,241,1384],[1398,1413,1395],[1398,1396,1413],[1395,1413,1414],[1160,1416,1415],[842,1160,1415],[842,1415,1405],[841,842,1405],[841,1405,1403],[1401,1402,1417],[1401,1417,1400],[1417,1418,1400],[1400,1418,1419],[1244,1421,1420],[1244,1420,1243],[1418,1422,1419],[1416,1422,1418],[1424,1422,1423],[1424,1423,1425],[1426,1424,1425],[1426,1425,1427],[1428,1426,1427],[1428,1427,1429],[1427,1430,1429],[1429,1430,1431],[1431,1430,709],[709,710,1432],[210,107,1433],[210,1433,1434],[748,749,1435],[1435,210,1434],[1436,748,1435],[1434,1436,1435],[1437,712,713],[1437,1439,1438],[1438,710,712],[712,1437,1438],[1439,1437,1440],[1443,1442,1441],[1443,1441,1444],[1445,1439,1440],[1425,1439,1445],[1427,1425,1445],[704,714,703],[1417,1416,1418],[1159,1438,1439],[1446,1426,1428],[1446,1404,1426],[1404,1424,1426],[1404,1447,1424],[1447,1422,1424],[1447,1419,1422],[1403,1404,1446],[1399,1447,1404],[1399,1400,1447],[1400,1419,1447],[1425,1423,1439],[1405,1415,1402],[1415,1417,1402],[1415,1416,1417],[1430,711,709],[1430,1445,711],[1427,1445,1430],[711,1440,1437],[711,1437,713],[1445,1440,711],[560,554,552],[1249,844,560],[560,552,1249],[1351,1260,1364],[1261,1355,1354],[1260,1261,1354],[1364,1260,1354],[1354,1312,841],[841,1428,1431],[1431,1432,1364],[1364,1354,841],[841,1431,1364],[841,1403,1446],[1428,1429,1431],[841,1446,1428],[1450,1449,1448],[1450,1448,1451],[143,1453,1452],[143,1452,316],[344,374,443],[1455,1454,653],[747,745,1454],[803,1457,1456],[803,1456,1458],[1460,1459,1244],[1460,1244,1245],[643,747,654],[746,1364,745],[1461,656,653],[1454,745,1364],[1461,653,1454],[1463,1462,1461],[1364,1432,1464],[1464,1463,1461],[1461,1454,1364],[1364,1464,1461],[1257,985,1247],[1257,1247,1259],[1465,1432,710],[1438,1466,1465],[1465,710,1438],[1469,1468,1467],[1470,1469,1467],[1432,1465,1464],[1463,1471,1462],[1464,1472,1463],[1466,1438,1473],[688,694,695],[1475,1474,150],[150,1474,702],[1474,698,702],[699,1231,701],[697,699,700],[696,1476,695],[1478,701,1477],[702,701,1478],[149,702,1478],[150,702,149],[696,697,1476],[700,1479,1476],[700,1476,697],[1225,150,151],[1233,1230,1396],[1259,1248,1263],[1259,1263,1258],[1248,573,1263],[152,1481,1480],[152,1478,1481],[1478,1477,1481],[151,152,1397],[149,1478,152],[700,698,1474],[1479,700,1474],[695,1476,1479],[1226,695,1479],[1226,1479,1475],[1475,1479,1474],[1480,1233,1482],[1480,1481,1233],[1481,1232,1233],[686,513,514],[686,514,1483],[686,1483,1484],[1483,1056,1484],[1484,1056,1485],[1056,1057,1485],[1057,1486,1485],[1489,1488,1487],[1492,1491,1490],[1493,1492,1490],[1493,1490,1494],[1496,1495,1493],[1222,1106,1104],[1265,1266,1497],[1265,1497,1498],[1222,1139,1059],[1059,1108,1107],[1059,1107,1222],[1222,1107,1106],[1490,694,688],[516,1489,1057],[514,515,1055],[685,1496,689],[1495,1492,1493],[686,1484,685],[1500,1499,1496],[1496,1499,1501],[1499,1487,1501],[1501,1487,1502],[1501,1502,1492],[1485,1486,1499],[1504,1503,1049],[514,1055,1056],[1483,514,1056],[1500,1485,1499],[1484,1485,1500],[1495,1501,1492],[1496,1501,1495],[240,1505,239],[688,689,1494],[688,1494,1490],[1508,1507,1506],[1506,1507,1253],[1507,1250,1253],[1508,1506,1509],[1251,917,1149],[1510,1251,1252],[1512,1511,239],[1515,1514,1513],[1515,1513,1516],[1149,1147,1517],[1253,1149,1517],[1509,1253,1517],[1506,1253,1509],[919,916,1384],[1518,919,1384],[1519,1518,1384],[1519,919,1518],[1519,1148,919],[1148,918,919],[1412,1519,1384],[1520,1148,1519],[1520,1517,1148],[1517,1147,1148],[241,1509,1412],[1507,1252,1250],[1521,1252,1507],[239,1511,1521],[238,239,1521],[238,1521,1508],[1508,1521,1507],[1509,1517,1520],[1382,257,258],[672,673,1522],[672,1522,1523],[1526,1525,1524],[1524,1525,1527],[1525,1528,1527],[1531,1530,1529],[1529,259,260],[1529,260,1531],[1532,1527,1528],[1528,1531,1533],[1532,1528,1533],[1532,1533,1534],[260,1533,1531],[1537,1536,1535],[1540,1539,1538],[1543,1542,1541],[1545,1544,1543],[1543,1541,1545],[1548,1547,1546],[1548,1546,1549],[1529,258,259],[97,1551,1550],[97,1550,96],[1532,1553,1552],[1532,1552,1527],[1554,1527,1552],[1524,1527,1554],[1459,1555,1421],[1459,1421,1244],[1380,1524,1556],[456,1505,240],[1559,1558,1557],[1559,1552,1558],[1552,1553,1558],[1556,1559,455],[1554,1552,1559],[1561,1560,185],[1561,185,1562],[1525,1531,1528],[1530,1531,1525],[1530,258,1529],[1530,1563,258],[1526,1563,1530],[1526,1530,1525],[1557,456,454],[1557,1558,456],[1558,1564,456],[1491,1492,1502],[1502,1487,1488],[1502,1488,1491],[1567,1566,1565],[1568,1565,1566],[697,694,930],[930,1569,1230],[1230,1231,699],[699,697,930],[930,1230,699],[1572,1571,1570],[1572,1570,1453],[256,252,250],[249,255,256],[256,250,249],[1380,1563,1526],[1380,1526,1524],[917,1251,1510],[1510,1505,1573],[1573,1574,916],[917,1510,1573],[917,1573,916],[241,238,1508],[241,1508,1509],[1551,1575,1542],[1542,1543,1544],[1544,1547,1548],[1548,1549,1576],[1548,1576,1577],[1542,1544,1548],[1550,1551,1542],[1548,1577,1578],[1578,1550,1542],[1578,1542,1548],[555,557,558],[555,558,556],[313,314,286],[313,286,304],[1333,1334,1356],[1334,1369,1332],[1332,1331,1354],[1354,1356,1334],[1334,1332,1354],[1581,1580,1579],[1581,1579,474],[1584,1583,1582],[1584,1582,1585],[1534,1533,260],[260,257,1586],[1586,1573,1505],[1534,260,1586],[1534,1586,1505],[1589,1588,1587],[1589,1590,1588],[1591,1590,1589],[1591,493,1590],[1592,493,1591],[1593,493,1592],[1593,145,493],[1594,145,1593],[1594,144,145],[1595,144,1594],[1596,144,1595],[1596,1572,144],[1597,1572,1596],[1598,1572,1597],[1598,1571,1572],[1599,1571,1598],[1599,132,1571],[1600,132,1599],[1601,132,1600],[1601,131,132],[1602,131,1601],[1603,131,1602],[1603,1294,131],[1604,1294,1603],[1605,1294,1604],[1605,1293,1294],[1606,1293,1605],[1607,1293,1606],[1032,1031,1030],[1030,1028,1038],[1030,1038,1032],[1610,1609,1608],[1612,1611,1610],[1610,1608,1612],[547,546,163],[547,163,804],[72,75,76],[72,76,66],[1615,1614,1613],[1613,1617,1616],[1613,1616,1615],[1453,1570,1618],[1453,1618,1452],[1619,602,603],[1619,603,1620],[288,293,297],[291,289,299],[288,297,291],[299,283,288],[288,291,299],[993,992,1031],[993,1031,1008],[948,993,1008],[1623,1622,1621],[1625,1624,1623],[1623,1621,1625],[483,751,1278],[483,1278,1414],[1627,1626,475],[1626,1628,475],[1628,478,475],[1628,1629,478],[1629,1630,478],[1630,693,478],[1630,1631,693],[1631,1632,693],[1632,1633,693],[1632,1634,1633],[1634,1635,1633],[1635,1636,1633],[1635,1637,1636],[1637,1638,1636],[1637,1639,1638],[1639,1640,1638],[1638,1640,315],[315,1640,1641],[315,1641,1642],[315,1642,318],[318,1642,1643],[318,1643,1644],[1644,1643,1645],[1644,1645,1646],[1644,1646,1647],[1646,1648,1647],[1648,1649,1647],[1648,1650,1649],[1296,1299,1297],[1296,1297,1073],[1076,966,931],[931,964,963],[931,963,1076],[1505,1510,1512],[1505,1512,239],[1556,1524,1554],[1556,1554,1559],[1651,926,6],[1651,6,233],[1240,1241,1652],[1652,1654,1653],[1652,1653,1240],[1577,1576,1655],[1656,1577,1655],[1656,1655,1657],[1658,1656,1657],[1658,1657,1659],[1658,1659,1660],[1661,1658,1660],[1661,1660,1662],[1661,1662,1663],[1663,1662,1664],[1663,1664,1665],[1666,1663,1665],[1666,1665,1667],[1666,1667,1668],[1669,1666,1668],[1669,1668,1670],[1392,1669,1670],[1392,1670,1671],[1392,1671,1672],[1393,1392,1672],[1393,1672,1673],[1393,1673,1674],[1393,1674,927],[927,1674,1675],[927,1675,1676],[930,927,1676],[930,1676,1677],[930,1677,1569],[1243,1420,1663],[1243,1663,1666],[201,1678,220],[201,220,223],[133,130,692],[133,692,1679],[123,84,80],[123,80,195],[95,1681,1680],[95,1680,94],[1217,1123,1125],[1125,1123,1122],[1223,1154,1155],[1124,1125,1122],[1122,1223,1155],[1155,1157,1161],[1124,1122,1155],[1155,1161,1124],[455,1559,1557],[455,1557,454],[248,249,246],[248,246,79],[1350,1351,1364],[1682,218,496],[1682,496,1270],[1683,88,85],[1686,1685,1684],[1684,1687,923],[1684,923,1686],[1689,1688,1656],[1689,1656,1658],[1586,1690,1573],[1690,1691,1573],[1691,1692,1573],[1691,1693,1692],[1693,1694,1692],[1694,1363,1692],[1694,1695,1363],[1695,1696,1363],[1362,1363,1696],[1362,1696,1697],[1698,1362,1697],[1698,1460,1362],[1698,1699,1460],[1699,1459,1460],[1700,1459,1699],[1701,1459,1700],[1701,1555,1459],[1702,1555,1701],[1703,1555,1702],[1703,528,1555],[1703,1704,528],[1704,98,528],[1705,98,1704],[1706,98,1705],[97,98,1706],[1707,97,1706],[1707,1551,97],[1575,1551,1707],[1710,1709,1708],[1710,1708,1711],[1374,1383,1269],[1374,1269,1267],[1714,1713,1712],[1714,1712,1715],[476,1292,1293],[1293,1607,655],[1293,655,656],[475,476,1293],[1716,1627,475],[1293,656,1461],[1461,1716,475],[1293,1461,475],[1719,1718,1717],[1719,1717,1720],[1723,1722,1721],[1723,1724,1722],[1725,1724,1723],[1725,1726,1724],[1315,1726,1725],[1315,1727,1726],[1315,1314,1727],[1314,1728,1727],[1729,1728,1314],[1729,1730,1728],[1731,1730,1729],[1731,1732,1730],[1731,1733,1732],[1733,1734,1732],[1733,1735,1734],[1735,1736,1734],[1735,1737,1736],[1737,1738,1736],[1739,1738,1737],[1739,1740,1738],[1739,1741,1740],[1741,1742,1740],[1741,1743,1742],[1743,1744,1742],[1743,1745,1744],[1745,1746,1744],[1745,1747,1746],[1747,1748,1746],[1678,197,196],[196,213,220],[196,220,1678],[99,96,1688],[99,1688,1689],[650,651,657],[650,657,617],[743,649,650],[615,614,743],[618,733,615],[650,617,618],[615,743,650],[650,618,615],[316,1452,1638],[316,1638,315],[833,847,850],[850,849,902],[902,901,846],[846,845,832],[833,850,902],[846,832,833],[833,902,846],[431,137,136],[1750,1749,157],[1371,1749,1750],[1371,1750,431],[1752,1751,1287],[1753,1751,1752],[181,1753,1752],[180,1753,181],[179,1753,180],[178,1753,179],[178,1308,1753],[178,1408,1308],[1408,1307,1308],[1756,1755,1754],[1757,1755,1756],[1758,1757,1756],[1758,1759,1757],[1760,1759,1758],[1760,1761,1759],[1760,1762,1761],[1762,1763,1761],[1762,1764,1763],[1764,1084,1763],[1765,1084,1764],[1765,1085,1084],[1765,1086,1085],[1749,1083,1086],[1749,1086,157],[1765,157,1086],[158,157,1765],[158,1765,1764],[158,1764,159],[167,159,1764],[167,1764,1762],[167,1762,166],[166,1762,1760],[166,1760,155],[155,1760,1758],[155,1758,156],[156,1758,1756],[156,1756,168],[168,1756,169],[169,1756,1754],[169,1754,170],[170,1754,171],[171,1754,172],[172,1754,1766],[172,1766,173],[1407,173,1766],[1407,174,173],[1407,1408,174],[1408,175,174],[177,175,1408],[177,1408,178],[490,1083,489],[1769,1768,1767],[1767,1768,1770],[1761,1767,1770],[1761,1770,1759],[492,1771,1768],[51,53,134],[51,134,227],[1770,1773,1772],[1759,1770,1772],[1759,1772,1757],[1775,1771,1774],[1772,1773,1776],[1774,1286,1777],[790,1266,1778],[790,1778,1779],[1781,1780,1306],[1775,1780,1781],[1782,1775,1781],[1782,1776,1775],[1772,1776,1782],[1753,1777,1751],[1308,1305,1777],[1753,1308,1777],[1754,1407,1766],[1755,1781,1406],[1755,1782,1781],[1757,1782,1755],[1757,1772,1782],[1763,1767,1761],[1763,1783,1767],[1084,1783,1763],[1084,490,1783],[1769,1767,1783],[490,491,1783],[1584,117,115],[1584,115,1784],[115,116,1784],[749,141,1785],[1788,1787,1786],[1790,1786,1789],[1790,1789,1791],[1791,1789,1792],[1791,1792,1793],[1793,1792,1794],[1793,1794,1585],[1584,1585,117],[141,142,1785],[142,1795,1785],[1785,1795,1796],[973,1796,1795],[973,974,1796],[973,1795,142],[974,543,1796],[1798,1796,1797],[1798,1797,1799],[1786,1798,1799],[1786,1799,1789],[1802,1801,1800],[1796,1801,1797],[1796,543,1800],[1796,1800,1801],[1799,1797,1801],[210,211,1584],[211,1583,1584],[211,1582,1583],[211,1803,1582],[208,1803,211],[208,1804,1803],[209,1804,208],[209,1805,1804],[1435,1805,209],[1435,1788,1805],[1435,749,1788],[1435,209,210],[1792,1806,1794],[1792,1802,1806],[1789,1802,1792],[1789,1799,1802],[1787,1798,1786],[1787,1785,1798],[1785,1796,1798],[1799,1801,1802],[1802,1800,1806],[1794,1806,1800],[1809,1808,1807],[1809,1807,1810],[1788,1791,1805],[1788,1786,1790],[1788,1790,1791],[1805,1791,1804],[1803,1585,1582],[1804,1791,1793],[1804,1793,1803],[1803,1793,1585],[567,1048,1238],[1238,1158,1155],[1238,1155,1156],[566,567,1238],[650,568,566],[480,650,566],[566,1238,1156],[566,1156,1036],[479,480,566],[904,848,833],[833,479,566],[566,1036,508],[508,936,937],[937,904,833],[833,566,508],[508,937,833],[913,534,912],[538,534,913],[537,538,913],[537,913,1811],[1811,913,914],[1811,914,1812],[1812,914,915],[1812,915,1813],[1813,912,1814],[1813,915,912],[1815,1689,1658],[1815,1658,1661],[1813,1814,922],[922,1814,139],[922,139,140],[912,971,1814],[1814,971,972],[1814,972,139],[748,922,140],[935,1010,1078],[1078,1017,981],[981,935,1078],[1816,922,920],[1817,1816,920],[1818,1816,1817],[1819,1818,1817],[1819,1820,1818],[1386,1820,1819],[1050,1820,1386],[1051,535,1821],[535,1822,1821],[1821,1822,1823],[1822,1812,1823],[1823,1812,1813],[921,748,1436],[1824,921,1436],[1824,1436,1434],[108,1824,1434],[108,1434,1433],[108,1433,107],[1049,110,107],[473,0,838],[473,838,474],[109,1824,108],[1049,534,535],[535,536,1822],[1822,536,1811],[1822,1811,1812],[536,537,1811],[1823,1813,1816],[1816,1813,922],[1821,1823,1818],[1818,1823,1816],[1050,1051,1820],[1051,1821,1820],[1820,1821,1818],[1825,1817,921],[1825,921,1824],[109,1825,1824],[1817,920,921],[1819,1817,1825],[110,1819,1825],[1386,1819,110],[110,1825,109],[1503,539,534],[1504,539,1503],[79,245,243],[79,243,76],[1503,534,1049],[540,1826,1109],[540,539,1826],[1299,1309,1304],[1299,1304,1298],[1309,999,1304],[540,1109,534],[1827,1685,1747],[1827,1828,1685],[1828,1829,1685],[1828,1684,1829],[1685,1829,1684],[1830,1827,1747],[1830,1747,1745],[1830,1745,1743],[1831,1830,1743],[1741,1831,1743],[1832,1831,1741],[1739,1832,1741],[1833,1832,1739],[1833,1739,1737],[1834,1833,1737],[1834,1737,1735],[1834,1735,1733],[1834,1733,1731],[1834,1731,1729],[1281,1834,1729],[1281,1729,1314],[273,1836,1835],[273,1835,1837],[1280,1315,1725],[1280,1725,1723],[912,1280,1723],[1282,1834,1281],[1282,1283,1834],[1283,1833,1834],[1283,1838,1833],[1838,1832,1833],[1838,1839,1832],[1839,1831,1832],[1839,1840,1831],[1840,1830,1831],[1840,1841,1830],[1841,1827,1830],[1841,1842,1827],[1842,1828,1827],[1842,1843,1828],[1843,1687,1828],[1109,1687,1843],[1109,1843,1113],[1277,1285,1384],[1277,1384,686],[1112,1113,1843],[1112,1843,1842],[912,1723,1721],[912,1721,971],[1013,1844,532],[1013,532,1624],[1845,1110,1838],[1110,1839,1838],[534,1109,1110],[1110,1111,1839],[1111,1840,1839],[1828,1687,1684],[1111,1114,1840],[1115,1112,1842],[1115,1842,1841],[1114,1115,1841],[1114,1841,1840],[1845,1838,1283],[1279,1845,1283],[543,544,117],[544,1846,117],[544,1847,1846],[544,1848,1847],[545,1848,544],[545,1849,1848],[541,1849,545],[541,1850,1849],[1730,1850,541],[1730,1732,1850],[974,1722,543],[1722,542,543],[542,1728,541],[1728,1730,541],[1722,1724,542],[1724,1726,542],[1726,1727,542],[1727,1728,542],[1732,1734,1850],[1734,1736,1850],[1736,1851,1850],[1736,1738,1851],[1738,1740,1851],[1740,1852,1851],[1742,1852,1740],[1742,1853,1852],[1742,1744,1853],[1744,1854,1853],[1744,1746,1854],[1746,1748,1854],[1748,1855,1854],[1686,1855,1748],[1686,925,1855],[1686,924,925],[1857,1856,90],[1857,90,91],[1686,923,924],[923,6,926],[1858,1651,233],[1858,233,234],[1859,1858,234],[1859,234,1860],[1861,1859,1860],[1861,1860,232],[1862,1861,232],[1862,232,230],[1863,1862,230],[1863,230,231],[1848,1863,231],[1848,231,1847],[117,231,6],[28,286,285],[284,27,28],[285,284,28],[232,1860,234],[1866,1865,1864],[1866,1864,1867],[701,1231,1477],[1232,1481,1477],[1232,1477,1231],[1849,1863,1848],[1850,1868,1849],[1850,1851,1868],[1851,1869,1868],[1851,1852,1869],[1852,1870,1869],[1852,1853,1870],[1853,1871,1870],[1853,1854,1871],[1854,1872,1871],[1854,1855,1872],[1855,926,1872],[1855,925,926],[1868,1862,1863],[1849,1868,1863],[1868,1869,1862],[1869,1861,1862],[1869,1870,1861],[1870,1859,1861],[1870,1871,1859],[1871,1858,1859],[1871,1872,1858],[1872,1651,1858],[1872,926,1651],[117,6,4],[117,4,116],[1076,1053,1054],[1873,1836,273],[273,276,1874],[273,1874,1873],[1076,963,1053],[4,5,116],[203,1270,1271],[1875,1273,1274],[1875,1876,1273],[1875,1877,1876],[1876,1877,1878],[1877,1879,1878],[1879,1880,1878],[1879,1881,1880],[1880,1881,1882],[1883,1882,1881],[1883,1884,1882],[1883,1885,1884],[1884,1885,1886],[1885,1887,1886],[1886,1887,1888],[1887,1889,1888],[1889,1890,1888],[1891,1890,1889],[1891,1892,1890],[1891,1893,1892],[1893,1894,1892],[1893,1895,1894],[1894,1895,1896],[1383,1381,1380],[1380,1556,455],[455,240,1383],[1383,1380,455],[1899,1898,1897],[1899,1897,1900],[1899,1900,1901],[1900,1902,1901],[1903,1901,1902],[1903,1902,1904],[1905,1903,1904],[1908,1907,1906],[1908,1906,1909],[1910,1908,1909],[1910,1909,1911],[1912,1910,1911],[1912,1911,1913],[1914,1912,1913],[1914,1913,1915],[1886,1914,1915],[1884,1886,1915],[225,1270,203],[224,1270,225],[224,1682,1270],[222,1682,224],[221,1682,222],[219,1682,221],[219,218,1682],[1916,789,1580],[1916,1580,1581],[218,495,496],[671,89,90],[1917,671,90],[216,215,494],[217,495,218],[217,216,495],[215,214,494],[214,1918,494],[494,1918,1919],[1918,1920,1919],[1919,1920,1921],[1921,1920,1922],[1921,1922,1877],[1877,1922,1879],[214,1923,1918],[214,187,1923],[1923,187,1924],[187,186,1924],[1924,186,1560],[186,185,1560],[1561,1562,1925],[1562,1926,1925],[1925,1926,1927],[1926,1928,1927],[1927,1928,1929],[1928,1930,1929],[1929,1930,1885],[1885,1930,1887],[185,184,1562],[1562,184,1931],[1562,1931,1926],[1931,1932,1926],[1926,1932,1928],[1928,1932,1933],[1928,1933,1930],[1933,1934,1930],[1930,1934,1887],[1887,1934,1889],[183,1931,184],[183,1935,1931],[1935,1932,1931],[1935,1936,1932],[1936,1933,1932],[1936,1937,1933],[1937,1934,1933],[1937,1938,1934],[1938,1889,1934],[1938,1891,1889],[183,182,1935],[1935,182,1939],[1935,1939,1936],[1939,1940,1936],[1936,1940,1937],[1937,1940,1941],[1937,1941,1938],[1941,1942,1938],[1938,1942,1891],[1891,1942,1893],[182,1287,1939],[1939,1287,1288],[1939,1288,1940],[1288,1291,1940],[1940,1291,1941],[1941,1291,1289],[1941,1289,1942],[1942,1289,1290],[1942,1290,1893],[1893,1290,1895],[1286,1943,1290],[1614,1945,1944],[1900,1945,1614],[1900,1614,1902],[1616,1946,1615],[1613,1944,1617],[1865,1906,1946],[1947,1909,1906],[1948,1909,1947],[1948,1911,1909],[1949,1911,1948],[1949,1913,1911],[1950,1913,1949],[1950,1915,1913],[1951,1915,1950],[1884,1915,1951],[1884,1951,1882],[1953,1952,1865],[573,628,629],[630,632,714],[573,629,630],[716,572,573],[714,704,716],[573,630,714],[714,716,573],[1955,1948,1954],[1955,1949,1948],[1271,1272,1953],[685,1484,1500],[685,1500,1496],[1461,1462,1473],[1461,1473,1716],[1953,1272,1956],[1956,1958,1957],[1956,1957,1953],[479,832,522],[479,522,482],[1956,1959,1958],[1958,1959,1960],[1961,1960,1959],[1961,1962,1960],[1961,1963,1962],[1962,1963,1955],[1963,1949,1955],[1883,1929,1885],[1964,1929,1883],[1964,1927,1929],[1965,1927,1964],[1925,1927,1965],[1966,1925,1965],[1561,1925,1966],[1560,1561,1966],[1964,1883,1881],[1964,1881,1967],[1965,1964,1967],[1968,1965,1967],[1968,1966,1965],[1969,1966,1968],[1560,1966,1969],[1924,1560,1969],[1879,1967,1881],[1922,1967,1879],[1968,1967,1922],[1968,1922,1920],[1969,1968,1920],[1918,1969,1920],[1918,1924,1969],[1923,1924,1918],[1875,1921,1877],[1970,1921,1875],[1919,1921,1970],[496,1919,1970],[496,494,1919],[1970,1875,1274],[1270,1970,1274],[496,1970,1270],[1876,1275,1273],[1876,1971,1275],[1876,1878,1971],[1971,1878,1972],[1878,1880,1972],[1880,1973,1972],[1880,1882,1973],[1882,1951,1973],[1957,1952,1953],[1958,1960,1957],[1957,1960,1952],[1962,1952,1960],[1962,1974,1952],[1962,1955,1974],[1948,1947,1954],[1406,1407,1754],[1406,1754,1755],[1908,1975,1907],[1908,1976,1975],[1910,1976,1908],[1910,1977,1976],[1912,1977,1910],[1912,1978,1977],[1914,1978,1912],[1888,1978,1914],[1886,1888,1914],[1902,1615,1904],[1614,1615,1902],[1614,1944,1613],[1152,1150,1156],[1152,1156,1154],[1894,1896,1979],[1896,1898,1979],[1979,1898,1899],[1894,1980,1892],[1894,1979,1980],[1979,1981,1980],[1979,1899,1981],[1899,1901,1981],[1888,1890,1978],[1890,1892,1982],[1982,1892,1980],[1982,1980,1983],[1983,1980,1981],[1983,1981,1984],[1981,1901,1984],[1984,1901,1903],[1187,1186,1192],[103,1986,1985],[103,1985,1987],[1195,1192,1186],[1275,1971,1272],[1272,1971,1988],[1971,1972,1988],[1988,1972,1989],[1972,1973,1989],[1989,1973,1990],[1973,1951,1990],[1951,1950,1990],[1978,1982,1977],[1890,1982,1978],[1977,1982,1983],[1900,1897,1945],[1977,1983,1976],[1983,1984,1976],[1950,1949,1963],[1990,1950,1963],[1961,1990,1963],[1989,1990,1961],[1272,1988,1956],[1989,1961,1959],[1988,1989,1959],[1988,1959,1956],[1976,1984,1975],[1975,1984,1903],[1975,1903,1905],[200,202,840],[840,1991,839],[839,1991,1953],[1991,1271,1953],[911,909,1992],[911,1992,1993],[322,317,318],[322,318,1644],[65,66,54],[65,54,52],[1505,456,1564],[1505,1564,1534],[1397,152,1480],[1397,1480,1482],[1996,1995,1994],[1996,1994,1007],[1327,1325,1366],[835,836,1320],[1327,1366,1339],[835,1320,1327],[1340,646,835],[835,1327,1339],[835,1339,1340],[1367,1370,1339],[1367,1339,1366],[1611,1612,1997],[1312,1331,1352],[1312,1352,1311],[1305,1306,1780],[1780,1775,1774],[1774,1777,1305],[1780,1774,1305],[1943,1616,1617],[1617,1944,1945],[1897,1898,1896],[1943,1617,1945],[1943,1945,1897],[1895,1290,1943],[1943,1897,1896],[1896,1895,1943],[1692,1363,1323],[1692,1323,1998],[1322,1245,1246],[1322,1246,1321],[1679,692,693],[1679,693,1633],[374,344,12],[12,371,373],[374,12,373],[2001,2000,1999],[2003,2002,2001],[2001,1999,2003],[50,51,227],[50,227,212],[974,971,1721],[974,1721,1722],[1573,1692,1998],[1573,1998,1574],[654,747,1455],[654,1455,653],[1009,1042,945],[946,1067,947],[1009,945,946],[947,948,1009],[1009,946,947],[117,1585,1794],[1800,543,117],[1794,1800,117],[603,322,1644],[603,1644,1647],[563,647,648],[648,742,641],[648,641,563],[560,1227,1045],[1046,1048,567],[560,1045,1046],[567,565,562],[562,560,1046],[1046,567,562],[1974,1955,1954],[1954,1947,1906],[1865,1952,1974],[1954,1906,1865],[1954,1865,1974],[1846,231,117],[1846,1847,231],[1296,1071,835],[1061,1309,1296],[835,1061,1296],[1420,1815,1661],[1420,1661,1663],[2006,2005,2004],[2004,2008,2007],[2007,1587,1588],[2007,1588,1619],[2006,2004,2007],[1650,2009,2006],[1649,1650,2006],[2006,2007,1619],[1620,1649,2006],[1619,1620,2006],[686,1384,916],[916,1574,929],[513,686,916],[916,929,513],[2012,2011,2010],[2010,2014,2013],[1005,1006,2015],[2013,1005,2015],[2015,2017,2016],[2016,2018,121],[121,2020,2019],[121,2019,2021],[2015,2016,121],[2013,2015,121],[121,2021,2022],[2022,2023,1826],[539,1504,298],[121,2022,1826],[1826,539,298],[253,261,288],[1826,298,253],[2013,121,1826],[1826,253,288],[288,287,434],[1826,288,434],[2013,1826,434],[2013,434,2024],[2013,2024,2025],[2025,2027,2026],[2026,2029,2028],[2028,2031,2030],[2028,2030,2032],[2025,2026,2028],[2013,2025,2028],[2028,2032,2033],[2033,87,2034],[2034,2036,2035],[1537,1535,2037],[2033,2034,2035],[2035,1537,2037],[2037,2039,2038],[2038,2041,2040],[2040,2043,2042],[2042,2045,2044],[2044,2047,2046],[2046,2049,2048],[2042,2044,2046],[2038,2040,2042],[2035,2037,2038],[2028,2033,2035],[2013,2028,2035],[2035,2038,2042],[655,1607,1606],[643,654,655],[939,1061,835],[939,835,643],[1267,939,643],[1375,1267,643],[257,1382,1375],[1586,257,1375],[1586,1375,643],[1690,1586,643],[1691,1690,643],[1693,1691,643],[1694,1693,643],[1695,1694,643],[2050,1541,1542],[2052,2051,2050],[2054,2053,2052],[2056,2055,2054],[2058,2057,2056],[2060,2059,2058],[2062,2061,2060],[2064,2063,2062],[2064,2062,2060],[2060,2058,2056],[2056,2054,2052],[2052,2050,1542],[2060,2056,2052],[1382,258,1563],[1382,1563,1380],[1295,1292,476],[1295,476,477],[182,181,1752],[182,1752,1287],[1574,1998,928],[1574,928,929],[2067,2066,2065],[2067,2065,2068],[1246,1243,1666],[1246,1666,1669],[1414,1278,1394],[1414,1394,1395],[2071,2070,2069],[2071,2069,2072],[1011,935,863],[1011,863,936],[2075,2074,2073],[2075,2073,1442],[1464,1465,1466],[1464,1466,1472],[1052,1043,939],[939,938,941],[942,1052,939],[939,941,942],[1225,1226,1475],[1225,1475,150],[865,932,815],[816,904,937],[865,815,816],[816,937,864],[864,865,816],[131,1294,1295],[131,1295,130],[1626,1627,1716],[1716,1473,1438],[1159,984,1257],[1257,1258,485],[485,483,1414],[1413,1396,1230],[485,1414,1413],[1159,1257,485],[1159,485,1413],[1413,1230,1569],[1413,1569,1677],[1438,1159,1413],[1628,1626,1716],[1716,1438,1413],[1413,1677,1676],[1716,1413,1676],[1629,1628,1716],[1630,1629,1716],[1716,1676,1675],[1716,1675,1674],[1631,1630,1716],[1632,1631,1716],[1716,1674,1673],[1716,1673,1672],[1632,1716,1672],[1632,1672,1671],[1634,1632,1671],[1634,1671,1670],[1635,1634,1670],[1635,1670,1668],[1637,1635,1668],[1637,1668,1667],[1639,1637,1667],[1639,1667,1665],[1640,1639,1665],[1640,1665,1664],[1641,1640,1664],[1641,1664,1662],[1642,1641,1662],[1642,1662,1660],[1643,1642,1660],[1643,1660,1659],[1645,1643,1659],[1645,1659,1657],[1646,1645,1657],[1646,1657,1655],[1648,1646,1655],[1648,1655,1576],[1650,1648,1576],[1549,1546,2076],[1650,1576,1549],[1549,2076,2077],[2077,2079,2078],[2078,2081,2080],[2080,2083,2082],[2082,2085,2084],[2084,2087,2086],[2086,2089,2088],[2082,2084,2086],[2078,2080,2082],[1549,2077,2078],[1549,2078,2082],[2090,105,106],[2090,106,2091],[1255,2092,2090],[2094,2093,1255],[2095,2094,1255],[1255,2090,2091],[2095,1255,2091],[5,2096,1389],[1389,2095,2091],[5,1389,2091],[489,1784,116],[489,116,5],[1774,1771,492],[492,489,5],[1774,492,5],[1943,1286,1774],[1943,1774,5],[1943,5,2091],[2097,1943,2091],[2098,2097,2091],[2100,2099,2098],[2102,2101,2100],[2104,2103,2102],[2106,2105,2104],[1449,2106,2104],[2104,2102,2100],[2100,2098,2091],[2104,2100,2091],[1448,1449,2104],[2108,2107,1448],[2110,2109,2108],[2111,1539,1540],[2110,2108,1448],[2111,1540,2110],[2113,2112,2111],[2115,2114,2113],[2117,2116,2115],[2119,2118,2117],[2121,2120,2119],[2123,2122,2121],[2121,2119,2117],[2117,2115,2113],[2113,2111,2110],[2110,1448,2104],[2110,2104,2091],[2117,2113,2110],[746,747,643],[1353,1364,746],[746,643,1353],[1033,1011,936],[1033,936,506],[1512,1510,1511],[1521,1510,1252],[1521,1511,1510],[1991,840,202],[202,203,1271],[1991,202,1271],[2124,2023,2022],[2021,2124,2022],[2021,2125,2124],[2021,2126,2125],[2126,122,2125],[2126,2127,122],[121,122,2127],[121,2127,2020],[2126,2020,2127],[2128,2020,2126],[2021,2128,2126],[2129,2128,2021],[2129,2021,2019],[2129,2019,2128],[2128,2019,2020],[2018,120,121],[2001,122,119],[2001,2002,122],[2130,2002,2003],[2018,2000,120],[2018,2016,2000],[1999,2000,2016],[1999,2016,2017],[1999,2017,2131],[2015,2131,2017],[1006,2131,2015],[1999,2131,2003],[2134,2133,2132],[2134,2132,2135],[2130,2136,2002],[2130,2124,2136],[2125,2136,2124],[2000,2001,119],[120,2000,119],[2125,2002,2136],[2125,122,2002],[2137,2010,2011],[2137,2138,2010],[2014,2010,2138],[2014,2138,2139],[2014,2139,2013],[1004,2013,2139],[1004,1005,2013],[1006,1007,2131],[2131,1007,2140],[2131,2140,2003],[2003,2140,2141],[2130,2003,2141],[2130,2141,2142],[2130,2142,2124],[2142,2143,2124],[2143,2144,2124],[2143,2145,2144],[2144,2145,2146],[2147,2146,2145],[2147,2148,2146],[2147,2149,2148],[2149,2150,2148],[2151,2150,2149],[2151,2152,2150],[2151,2071,2152],[2155,2154,2153],[2155,2156,2154],[2156,2157,2154],[2156,2158,2157],[2158,2159,2157],[2011,2012,2160],[2011,2160,2161],[2137,2011,2161],[2137,2161,2162],[2137,2162,2138],[2163,2138,2162],[2163,2139,2138],[2163,1996,2139],[1004,2139,1996],[1004,1996,1007],[2012,2164,2072],[2012,2072,2069],[2012,2069,2160],[2160,2069,2165],[2161,2160,2165],[2161,2165,2166],[2162,2161,2166],[2167,2162,2166],[2163,2162,2167],[2163,2167,1995],[2163,1995,1996],[1007,1994,2140],[2072,2164,2168],[2164,2169,2168],[2168,2169,2156],[2169,2158,2156],[2157,2159,2170],[2159,549,2170],[2170,549,550],[548,2171,551],[551,2171,1611],[1611,2171,2172],[1610,1611,2172],[1609,1610,497],[2173,1612,1608],[2173,2174,1612],[2175,2174,2173],[2175,2176,2174],[2177,2176,2175],[2177,2178,2176],[2179,2178,2177],[2179,2180,2178],[2179,2181,2180],[2181,2182,2180],[1917,2182,2181],[1917,2153,2182],[2183,497,1808],[1412,1509,1520],[1412,1520,1519],[1609,2185,2184],[2186,1609,2184],[2187,2186,2184],[2188,2186,2187],[2188,2187,2189],[2190,2188,2189],[2190,2189,2191],[2192,2190,2191],[2193,2192,2191],[2194,2192,2193],[2194,2193,670],[671,2194,670],[1652,2195,525],[1652,525,526],[2197,2196,126],[2196,125,126],[2200,2199,2198],[2200,2198,1778],[2202,2201,500],[1610,1681,2202],[500,1610,2202],[2152,1857,2150],[2183,2204,2203],[2205,2183,2203],[2205,2203,2206],[2207,2205,2206],[2207,2206,2208],[2209,2207,2208],[2209,2208,2210],[2211,2209,2210],[2212,2211,2210],[2213,2211,2212],[1522,2213,2212],[673,2213,1522],[1317,1079,1228],[1317,1228,1227],[2216,2215,2214],[2216,2214,1712],[130,1295,477],[130,477,692],[1406,1781,1306],[1406,1306,1307],[91,92,2217],[2218,91,2217],[2218,2217,2219],[53,54,136],[53,136,134],[804,805,2220],[276,274,818],[276,818,819],[164,165,803],[2221,1809,1810],[2221,2204,1809],[2221,2203,2204],[2124,2222,1810],[2222,2223,1810],[2223,2224,1810],[2223,2206,2224],[2224,2206,2203],[2174,1997,1612],[2225,1997,2174],[2176,2225,2174],[2226,2225,2176],[2178,2226,2176],[2227,2226,2178],[2180,2227,2178],[2228,2227,2180],[2182,2228,2180],[2154,2228,2182],[2153,2154,2182],[2225,1611,1997],[551,1611,2225],[2226,551,2225],[2226,550,551],[2227,550,2226],[2170,550,2227],[2228,2170,2227],[2157,2170,2228],[2154,2157,2228],[2071,2229,2070],[2230,129,125],[125,2232,2231],[2231,2234,2233],[2233,2230,125],[125,2231,2233],[2235,92,672],[89,672,92],[2236,2070,2229],[2165,2070,2236],[2165,2069,2070],[2237,2229,2071],[2237,2236,2229],[2238,2236,2237],[2238,2166,2236],[2167,2166,2238],[2165,2236,2166],[2168,2156,2155],[2239,2072,2168],[2155,2153,1856],[2239,2168,2155],[2239,2155,1856],[2173,1608,2186],[1608,1609,2186],[2175,2173,2188],[2188,2173,2186],[2177,2175,2190],[2175,2188,2190],[2179,2177,2192],[2177,2190,2192],[2179,2194,2181],[2179,2192,2194],[1917,2181,671],[671,2181,2194],[2237,2071,2151],[2238,2237,2240],[2237,2151,2240],[2151,2149,2240],[2167,2238,2241],[2238,2240,2241],[2241,2240,2242],[2240,2149,2242],[2242,2149,2147],[2167,2241,1995],[1995,2241,2243],[1995,2243,1994],[1994,2243,2244],[1994,2244,2140],[2140,2244,2141],[2241,2242,2243],[2205,2184,2185],[2205,2185,2183],[2207,2187,2184],[2207,2184,2205],[2189,2187,2209],[2209,2187,2207],[2191,2189,2211],[2189,2209,2211],[2193,2191,2213],[2191,2211,2213],[670,2193,673],[2193,2213,673],[2218,2150,1857],[2218,1857,91],[2148,2150,2218],[2243,2242,2245],[2242,2147,2245],[2245,2147,2145],[2244,2243,2245],[2244,2245,2246],[2141,2244,2246],[2142,2141,2246],[2245,2145,2246],[2224,2221,1810],[2224,2203,2221],[2223,2208,2206],[2222,2210,2208],[2222,2208,2223],[2212,2210,2247],[2247,2210,2222],[2124,2247,2222],[2248,1522,2212],[2248,2212,2247],[2124,2248,2247],[1523,1522,2248],[2124,1523,2248],[2235,672,1523],[2124,2235,1523],[2249,2217,92],[2249,92,2235],[2124,2249,2235],[2250,2219,2217],[2250,2217,2249],[2250,2249,2124],[2251,2146,2219],[2251,2219,2250],[2251,2250,2124],[2144,2251,2124],[2144,2146,2251],[2143,2246,2145],[2142,2246,2143],[2172,94,2252],[2172,2252,1681],[1610,2172,1681],[820,817,235],[820,235,111],[2201,2202,2253],[2201,2253,2254],[2254,2253,2255],[2254,2255,2256],[2255,2257,2256],[2256,2257,2258],[2258,2257,2259],[2258,2259,2260],[2260,2259,2261],[2260,2261,2262],[2262,2261,1711],[2262,1711,1708],[125,2196,2263],[125,2263,2232],[2219,2146,2148],[2219,2148,2218],[2152,2071,2072],[2152,2072,2239],[2266,2265,2264],[2266,2264,2267],[2267,2264,2268],[2267,2268,2269],[2269,2268,2270],[2269,2270,2271],[2271,2270,2272],[2271,2272,2273],[2273,2272,2274],[2273,2274,2275],[2275,2274,2276],[2275,2276,2277],[533,1623,532],[1452,1618,1636],[1452,1636,1638],[2278,530,531],[2279,2278,531],[2280,2278,2279],[2281,2280,2279],[2282,2280,2281],[2282,2281,2283],[2284,2282,2283],[1810,2284,2283],[1810,2285,2284],[1810,2286,2285],[2286,2287,2285],[2286,1239,2287],[1239,2288,2287],[1239,1240,2288],[1240,2289,2288],[1240,1653,2289],[1653,2290,2289],[1654,2290,1653],[1654,2267,2290],[1654,2266,2267],[94,2291,93],[2252,94,1680],[2252,1680,1681],[2291,2293,2292],[2294,2291,2292],[93,2291,2294],[93,2294,2295],[95,93,2295],[95,2295,2253],[95,2253,2202],[2293,2297,2296],[2298,2293,2296],[860,859,751],[751,750,752],[752,753,890],[890,889,860],[751,752,890],[751,890,860],[2300,2292,2299],[2300,2299,2257],[2255,2300,2257],[2297,2302,2301],[2303,2297,2301],[2296,2297,2303],[137,431,1750],[137,1750,157],[2305,2296,2304],[2305,2304,2261],[2259,2305,2261],[2302,2307,2306],[2308,2302,2306],[2301,2302,2308],[2309,2301,2308],[2309,2265,2301],[1321,1246,1669],[1321,1669,1392],[2307,1513,2310],[1856,1857,2152],[1856,2152,2239],[2306,2307,2311],[2312,2306,2311],[2313,2306,2312],[2313,2312,2264],[2313,2264,2265],[1513,2314,1516],[2316,2315,33],[2316,33,34],[2310,1513,1514],[2317,2310,1514],[2318,2310,2317],[2318,2317,2270],[2318,2270,2268],[1516,2314,1623],[1769,1783,491],[492,1768,1769],[1769,491,492],[1515,1516,2319],[1515,2319,2274],[2272,1515,2274],[531,532,2320],[2321,2195,1241],[2195,1652,1241],[2279,531,2322],[2323,2279,2322],[2281,2279,2323],[2281,2323,2283],[1807,2324,1810],[1810,2324,2325],[1810,2325,2326],[2325,2327,2326],[2326,2327,205],[2327,2328,205],[205,2328,204],[2328,2329,204],[204,2329,2330],[2329,2331,2330],[2331,1709,2330],[2331,1708,1709],[2332,62,59],[2332,59,2333],[1807,2334,2324],[1807,1808,2334],[498,2334,1808],[497,498,1808],[500,2335,499],[500,2254,2335],[2335,2254,2256],[1610,500,497],[2201,2254,500],[2274,2319,2276],[2317,1514,1515],[2312,2311,2318],[2309,2308,2313],[2313,2308,2306],[820,2336,1874],[1874,276,819],[1874,819,820],[2304,2296,1711],[2296,2303,1711],[2299,2298,2305],[2305,2298,2296],[2295,2294,2300],[2300,2294,2292],[2337,2275,2277],[2337,2277,533],[2337,533,2338],[2338,533,530],[2278,2338,530],[2339,2273,2275],[2339,2275,2337],[2339,2337,2340],[2340,2337,2338],[2341,2340,2338],[2341,2338,2278],[2280,2341,2278],[2342,2271,2273],[2342,2273,2339],[2342,2339,2343],[2343,2339,2340],[2344,2343,2340],[2344,2340,2341],[2345,2344,2341],[2345,2341,2280],[2282,2345,2280],[2346,2269,2271],[2346,2271,2342],[2346,2342,2347],[2342,2343,2347],[2348,2347,2343],[2348,2343,2344],[2349,2348,2344],[2349,2344,2345],[2284,2349,2345],[2284,2345,2282],[2290,2267,2269],[2290,2269,2346],[2290,2346,2289],[2289,2346,2347],[2288,2289,2347],[2288,2347,2348],[2287,2288,2348],[2287,2348,2349],[2285,2287,2349],[2285,2349,2284],[1431,709,1432],[2350,296,294],[2350,294,2351],[2354,2353,2352],[2354,2352,2355],[1242,1239,2286],[1810,1242,2286],[2358,2357,2356],[2359,2358,2356],[2330,1709,524],[207,2330,524],[204,2330,207],[2361,2026,2360],[2361,2360,424],[2362,205,206],[2326,205,2362],[1810,2326,2362],[1463,1472,1471],[2331,2262,1708],[2363,2260,2262],[2363,2262,2331],[2363,2331,2329],[2364,2258,2260],[2364,2260,2363],[2364,2363,2365],[2363,2329,2365],[2328,2365,2329],[2366,2256,2258],[2366,2258,2364],[2366,2364,2367],[2364,2365,2367],[2368,2367,2365],[2368,2365,2328],[2327,2368,2328],[2335,2256,2366],[498,499,2369],[2369,2366,2367],[2318,2311,2307],[2318,2307,2310],[2321,1241,1242],[1810,2321,1242],[207,524,525],[2370,207,525],[206,207,2370],[2371,206,2370],[2362,206,2371],[1810,2362,2371],[2370,525,2195],[2369,2367,2372],[2372,2367,2368],[2373,2372,2368],[2373,2368,2327],[2325,2373,2327],[498,2372,2334],[498,2369,2372],[2334,2372,2373],[2323,2374,2283],[2323,2322,2374],[2375,2370,2195],[2375,2195,2321],[1810,2375,2321],[1810,2371,2375],[2371,2370,2375],[2324,2334,2373],[2324,2373,2325],[95,2202,1681],[2295,2300,2255],[2295,2255,2253],[2299,2305,2259],[2299,2259,2257],[2304,1711,2261],[2309,2313,2265],[2312,2318,2268],[2264,2312,2268],[2272,2317,1515],[2270,2317,2272],[2376,1409,1410],[2377,1409,2376],[2378,1409,2377],[2354,2378,2377],[2355,2378,2354],[2379,2231,2232],[2379,2232,2263],[2380,2355,2352],[2381,2380,2352],[2382,2380,2381],[2383,2382,2381],[2384,2382,2383],[2385,2384,2383],[1015,2384,2385],[2386,1015,2385],[1014,1015,2386],[2387,1014,2386],[1844,1014,2387],[1844,2387,2388],[1844,2388,2320],[2389,2320,2388],[2389,2388,2390],[2283,2389,2390],[2283,2390,2391],[2283,2391,2392],[2391,2393,2392],[2392,2393,1173],[2394,1173,2393],[2394,1172,1173],[2394,2395,1172],[2395,2396,1172],[2395,2397,2396],[2396,2397,2398],[2397,2399,2398],[2400,2036,88],[88,2402,2401],[2403,2400,88],[88,2401,2403],[2233,2234,2404],[2234,2376,2404],[2376,1410,2404],[1410,1411,438],[2405,1410,438],[2404,1410,2405],[2406,2404,2405],[2233,2404,2406],[2230,2233,2406],[1516,2276,2319],[533,1516,1623],[533,2277,2276],[533,2276,1516],[1590,493,321],[1590,321,602],[2396,2398,2379],[2396,2379,1175],[2396,1175,1172],[63,2408,2407],[2409,2333,63],[63,2407,2409],[2410,1173,1174],[2392,1173,2410],[2283,2392,2410],[438,1411,437],[2411,437,1411],[1286,1287,1751],[1286,1751,1777],[2411,2091,1987],[2091,106,1987],[103,1987,106],[2412,104,105],[2413,104,2412],[2067,2413,2412],[2414,2413,2067],[2415,2414,2067],[2416,2414,2415],[1388,2416,2415],[2417,2416,1388],[2418,2417,1388],[2418,2419,2417],[2418,2420,2419],[2420,2421,2419],[2420,2422,2421],[2422,1986,2421],[2422,2423,1986],[2423,1985,1986],[2423,666,1985],[666,1987,1985],[436,437,667],[2424,435,436],[2424,2425,435],[2426,2425,2424],[2426,2406,2425],[2230,2406,2426],[2283,2427,1388],[2427,2428,1388],[2428,2418,1388],[2428,2420,2418],[1844,2320,532],[1844,1013,1014],[1012,2429,1015],[1015,2429,2384],[2429,2430,2384],[2384,2430,2382],[2430,2431,2382],[2382,2431,2380],[2431,2432,2380],[2432,2355,2380],[2432,2433,2355],[2355,2433,2378],[532,1623,1624],[1625,1621,2434],[1621,2435,2434],[2434,2435,2436],[2435,2437,2436],[2436,2437,2438],[2439,2438,2437],[2439,2440,2438],[1623,2314,1622],[2314,2441,1622],[2314,2442,2441],[2441,2442,2443],[2443,2439,2437],[2443,2437,2444],[2441,2443,2444],[2441,2444,1622],[2438,2440,2445],[2445,2440,2446],[2445,2446,2432],[2432,2446,2433],[2377,2376,2234],[1748,1747,1685],[1748,1685,1686],[2353,2354,2447],[2234,2231,2447],[2447,2354,2377],[2447,2377,2234],[2431,2445,2432],[2448,2445,2431],[2448,2438,2445],[2436,2438,2448],[1622,2444,2435],[2435,2444,2437],[2425,438,435],[2425,2405,438],[2406,2405,2425],[2381,2352,2353],[2430,2448,2431],[2449,2448,2430],[2436,2448,2449],[2434,2436,2449],[1621,1622,2435],[2450,2353,2399],[2450,2381,2353],[2383,2381,2450],[2429,2449,2430],[2451,2449,2429],[2451,2434,2449],[1625,2434,2451],[436,667,2452],[667,666,2452],[2453,2452,666],[2453,666,2423],[2454,2453,2423],[2454,2423,2422],[2455,2454,2422],[2455,2422,2420],[2428,2455,2420],[2456,2424,436],[2456,436,2452],[2456,2452,2457],[2457,2452,2453],[2458,2457,2453],[2458,2453,2454],[2459,2458,2454],[2459,2454,2455],[2427,2459,2455],[2427,2455,2428],[2460,2426,2424],[2460,2424,2456],[2461,2460,2456],[2461,2456,2457],[2462,2461,2457],[2462,2457,2458],[2463,2462,2458],[2463,2458,2459],[2464,2463,2459],[2464,2459,2427],[2283,2464,2427],[129,2230,2426],[129,2426,2460],[129,2460,128],[128,2460,2461],[127,128,2461],[127,2461,2462],[148,127,2462],[148,2462,2463],[2465,148,2463],[2465,2463,2464],[2283,2465,2464],[2397,2450,2399],[2466,2450,2397],[2383,2450,2466],[2385,2383,2466],[1624,1625,2451],[1624,2451,1012],[2451,2429,1012],[138,137,159],[167,154,159],[138,159,154],[2379,2263,1175],[2467,1175,2263],[1174,1175,2467],[2468,1174,2467],[2410,1174,2468],[2283,2410,2468],[2395,2466,2397],[2469,2466,2395],[2469,2385,2466],[2386,2385,2469],[1624,1012,1013],[2421,1986,104],[1986,103,104],[1473,1462,1471],[1471,1472,1466],[1471,1466,1473],[118,8,9],[9,101,102],[9,102,118],[815,932,1285],[815,1285,1277],[147,148,2465],[2283,147,2465],[2394,2469,2395],[2470,2469,2394],[2470,2386,2469],[2387,2386,2470],[2419,2421,2413],[2421,104,2413],[1553,1532,1534],[1564,1558,1553],[1553,1534,1564],[965,931,934],[965,934,935],[2467,2263,2196],[2471,2467,2196],[2468,2467,2471],[2283,2468,2471],[2299,2292,2298],[2292,2293,2298],[2470,2394,2393],[2470,2393,2472],[2387,2470,2472],[2387,2472,2388],[2417,2419,2414],[2419,2413,2414],[2417,2414,2416],[2197,126,147],[2283,2197,147],[2390,2388,2472],[2390,2472,2391],[2391,2472,2393],[2283,2471,2197],[2471,2196,2197],[2412,105,2473],[105,2090,2473],[2474,2473,2090],[2474,2090,2475],[2066,2474,2475],[2066,2475,2476],[2065,2066,2476],[2065,2476,2477],[2068,2065,2477],[2068,2477,55],[2478,2068,55],[2478,55,2479],[1388,2478,2479],[1388,2479,2480],[1388,2480,2481],[2480,1254,2481],[2481,1254,2482],[1254,1255,2482],[2482,1255,2093],[2475,2090,2092],[2476,2475,2092],[1256,2092,1255],[2483,2092,1256],[2476,2092,2483],[2477,2476,2483],[1387,2093,2094],[2484,2093,1387],[1387,2094,1390],[1390,2094,2095],[1390,2095,1389],[1388,1389,2096],[1388,2415,2478],[2415,2068,2478],[2415,2067,2068],[1362,1460,1245],[1362,1245,1322],[2067,2412,2066],[58,2483,1256],[58,1256,57],[33,2486,2485],[33,2485,61],[56,57,1254],[2480,56,1254],[55,2477,58],[2477,2483,58],[546,2487,162],[546,162,163],[2479,55,56],[2479,56,2480],[1388,2481,2484],[1388,2484,1387],[2489,2488,1301],[1303,2488,2489],[1303,1391,2488],[486,487,2490],[2491,486,2490],[2491,2490,2492],[2493,2491,2492],[2493,2492,2494],[2495,2493,2494],[2495,2494,2496],[2497,2495,2496],[2498,2497,2496],[2499,2497,2498],[2499,2498,236],[237,2499,236],[1787,1788,749],[1787,749,1785],[2336,2501,2500],[2502,2336,2500],[2503,2502,2500],[2504,2502,2503],[2504,2503,2505],[2506,2504,2505],[2506,2505,2507],[2508,2506,2507],[2509,2508,2507],[2510,2508,2509],[2510,2509,2511],[2512,2510,2511],[1497,790,791],[789,2513,788],[2514,2513,789],[2514,2515,2513],[2516,2515,2514],[2516,2517,2515],[474,2517,2516],[474,2518,2517],[474,839,2518],[2518,839,2519],[2519,839,2520],[2519,2520,2521],[2520,1835,2521],[2521,1835,2522],[1835,1836,2522],[2522,1836,2523],[2523,1836,1873],[2523,1873,2524],[2524,1873,1874],[2524,1874,2502],[2502,1874,2336],[2526,2525,1301],[1302,2489,1301],[1302,1303,2489],[2528,2527,2526],[2529,2526,2527],[2529,2525,2526],[2529,2530,2525],[2530,1300,2525],[2530,2490,1300],[2490,487,1300],[2532,2531,2528],[2531,2533,2528],[2533,2527,2528],[2533,2534,2527],[2534,2535,2527],[2534,2494,2535],[2494,2492,2535],[2536,113,2532],[113,114,2532],[114,2531,2532],[527,524,1709],[527,1709,1710],[2538,2537,2531],[2538,2498,2537],[2498,2496,2537],[2356,2539,2536],[2539,2540,2536],[2540,113,2536],[112,113,2540],[2359,2356,1566],[2361,356,2541],[2361,2541,2026],[2357,2539,2356],[2357,2542,2539],[2542,2543,2539],[2542,2500,2543],[2500,2501,2543],[2544,1568,1566],[1190,309,1195],[1190,1195,1186],[1567,2359,1566],[1567,2545,2359],[2545,2358,2359],[2545,2505,2358],[2358,2505,2503],[1497,1568,2544],[2512,2511,2546],[1497,791,2512],[2512,2546,1568],[1497,2512,1568],[2546,1565,1568],[2546,2509,1565],[2509,2507,1565],[1580,789,790],[1916,2514,789],[2547,2514,1916],[2547,2516,2514],[474,2516,2547],[747,1454,1455],[839,2549,2548],[2550,839,2548],[2551,839,2550],[2551,2550,2552],[2551,2552,2553],[2553,2552,1345],[2553,1345,2554],[2554,1345,1346],[2555,2554,1346],[2555,1346,2556],[235,2555,2556],[235,2556,237],[2389,2283,2374],[2389,2374,2320],[2548,2549,2557],[2549,2075,2557],[2557,2075,2558],[2075,1443,2558],[1720,488,1719],[1719,488,2491],[2493,1719,2491],[488,1443,1391],[2491,488,486],[2511,2509,2546],[1567,1565,2545],[2358,2542,2357],[2543,112,2540],[2539,2543,2540],[569,568,649],[647,563,570],[569,649,647],[569,647,570],[1571,132,133],[1571,133,1570],[2537,2534,2533],[2537,2533,2531],[2535,2530,2529],[2535,2529,2527],[2512,2559,2510],[791,2559,2512],[791,2560,2559],[791,788,2560],[788,2513,2560],[2510,2561,2508],[2559,2561,2510],[2559,2562,2561],[2560,2562,2559],[2560,2563,2562],[2560,2513,2563],[2515,2563,2513],[2508,2564,2506],[2561,2564,2508],[2561,2565,2564],[2561,2562,2565],[2562,2566,2565],[2563,2566,2562],[2567,2566,2563],[2515,2567,2563],[2517,2567,2515],[2506,2568,2504],[2506,2564,2568],[2564,2569,2568],[2565,2569,2564],[2565,2570,2569],[2566,2570,2565],[2571,2570,2566],[2567,2571,2566],[2518,2571,2567],[2517,2518,2567],[2504,2524,2502],[2568,2524,2504],[2568,2523,2524],[2569,2523,2568],[2569,2522,2523],[2569,2570,2522],[2521,2522,2570],[2571,2521,2570],[2519,2521,2571],[2518,2519,2571],[1448,2107,1451],[2520,1837,1835],[2520,839,1837],[437,2411,1987],[437,1987,666],[817,2555,235],[817,2572,2555],[2572,2554,2555],[2574,2553,2573],[2574,2551,2553],[2574,839,2551],[228,227,229],[228,229,135],[237,2556,2499],[2499,2575,2497],[2556,2575,2499],[2556,1346,2575],[2497,2576,2495],[2575,2576,2497],[2575,1347,2576],[1346,1347,2575],[1718,2493,2495],[2576,1718,2495],[2576,2577,1718],[1347,2577,2576],[1347,1344,2577],[2552,1344,1345],[1718,1719,2493],[2558,1720,1717],[2577,1717,1718],[1421,529,1815],[1421,1815,1420],[2554,2572,2573],[2554,2573,2553],[1837,275,273],[1837,839,275],[818,2572,817],[2578,2572,818],[2578,2573,2572],[2579,2573,2578],[2579,2574,2573],[2579,839,2574],[274,2578,818],[2580,1717,2577],[1344,2580,2577],[2581,2580,1344],[2552,2581,1344],[2550,2581,2552],[2557,2558,2580],[2580,2558,1717],[2581,2557,2580],[474,2547,1581],[1581,2547,1916],[2582,2578,274],[275,2582,274],[275,839,2582],[2582,839,2579],[2582,2579,2578],[2548,2557,2581],[2550,2548,2581],[1300,487,1303],[2535,2492,2530],[2492,2490,2530],[2537,2496,2534],[2496,2494,2534],[236,2498,2538],[2543,2501,112],[2099,2583,1946],[2099,1946,2584],[2358,2503,2542],[2503,2500,2542],[1565,2507,2545],[2545,2507,2505],[2036,2400,2035],[2400,2585,2035],[2035,2585,2586],[2585,2587,2586],[2586,2587,2588],[2587,2486,2588],[2486,33,2588],[1381,1374,1375],[2316,34,2589],[2590,2589,34],[2590,2591,2589],[2590,2592,2591],[2591,2592,2593],[2592,2594,2593],[2593,2594,2595],[2596,2595,2594],[2596,2597,2595],[2596,2598,2597],[2598,2599,2597],[2600,2599,2598],[2600,1579,2599],[2600,474,1579],[2601,474,2600],[2602,474,2601],[2602,2601,2603],[2602,2603,887],[2604,887,2603],[886,887,2604],[886,2604,2605],[2606,886,2605],[2606,2605,2607],[2606,2607,36],[35,36,2607],[1555,528,529],[1555,529,1421],[1357,1356,1355],[1372,1356,1358],[1357,1358,1356],[2608,61,2485],[2587,2608,2485],[2585,2608,2587],[2034,88,2036],[2335,2366,2369],[2335,2369,499],[2403,2401,2609],[2403,2609,2610],[2610,2609,2611],[2610,2611,2608],[2608,2611,61],[87,88,2034],[1683,85,2612],[85,2613,2612],[2612,2613,2614],[2613,2615,2614],[2614,2615,2616],[2615,2617,2616],[2616,2617,1376],[2618,1376,2617],[2618,1379,1376],[2618,474,1379],[1379,474,2408],[2408,474,2407],[62,2332,36],[62,36,32],[2409,2407,2619],[2333,2409,2619],[2333,2619,885],[2333,885,2332],[2332,885,2606],[2332,2606,36],[1618,1679,1633],[1618,1633,1636],[1688,1578,1577],[1688,1577,1656],[604,86,2033],[2032,604,2033],[2030,604,2032],[2030,2620,604],[2030,2621,2620],[2621,2622,2620],[2621,1714,2622],[1714,2623,2622],[2624,2623,1714],[2624,2625,2623],[2624,372,2625],[2625,372,2626],[372,2627,2626],[2626,2627,2628],[2627,2629,2628],[2630,2628,2629],[2630,2629,2631],[606,2630,2631],[606,2631,2632],[605,606,2632],[605,2632,85],[86,605,85],[372,474,2633],[372,2633,2634],[372,2634,2627],[2627,2634,2629],[1579,1580,2599],[1779,2599,1580],[2597,2599,1779],[2597,1779,2198],[2597,2198,2595],[2595,2198,2199],[2593,2595,2199],[2635,2593,2199],[2591,2593,2635],[2636,2591,2635],[2589,2591,2636],[2637,2589,2636],[2316,2589,2637],[2315,2316,2637],[33,2315,2638],[2588,33,2638],[1779,1580,790],[928,1324,1393],[928,1393,927],[1779,1778,2198],[2639,2199,2200],[2635,2199,2639],[2635,2639,2640],[2636,2635,2640],[2636,2640,2641],[2637,2636,2641],[2642,2637,2641],[2315,2637,2642],[2315,2642,2643],[2638,2315,2643],[1266,790,1497],[1264,1265,2644],[2645,2644,1265],[909,2644,2645],[1992,909,2645],[1654,1652,526],[526,527,2265],[2266,1654,526],[526,2265,2266],[1491,1488,694],[1491,694,1490],[1998,1323,1324],[1998,1324,928],[1497,2544,1498],[2646,1498,2544],[2647,2646,2544],[2648,2646,2647],[1993,2648,2647],[1992,2648,1993],[2649,910,911],[2643,2649,911],[2643,2642,2649],[2400,2403,2610],[2400,2610,2585],[2585,2610,2608],[2587,2485,2486],[2642,2641,2649],[2649,2641,2650],[2649,2650,910],[910,2650,909],[2648,1498,2646],[2645,1498,2648],[1992,2645,2648],[1109,1826,2023],[1388,2096,5],[1388,5,6],[1109,2023,2124],[1687,1109,2124],[2283,1388,6],[2283,6,923],[1687,2124,1810],[2283,923,1687],[1687,1810,2283],[2641,2640,2650],[2650,2640,2651],[2650,2651,909],[909,2651,2644],[2645,1265,1498],[2652,1867,2101],[2652,2101,2653],[9,19,83],[9,83,82],[2322,531,2320],[2322,2320,2374],[1683,2402,88],[1683,2612,2402],[2401,2654,2609],[2402,2654,2401],[2402,2655,2654],[2402,2612,2655],[2612,2614,2655],[2609,2656,2611],[2609,2654,2656],[2657,2656,2654],[2655,2657,2654],[2655,2658,2657],[2655,2614,2658],[2614,2616,2658],[60,61,2611],[2656,60,2611],[64,60,2656],[2657,64,2656],[2657,2659,64],[2657,2658,2659],[2658,1377,2659],[2616,1377,2658],[2616,1376,1377],[35,2590,34],[2639,2651,2640],[2639,2660,2651],[2651,2660,2644],[2660,1264,2644],[2379,2398,2447],[2379,2447,2231],[1416,1160,1159],[1159,1439,1423],[1422,1416,1159],[1422,1159,1423],[2590,2607,2592],[35,2607,2590],[2660,1266,1264],[2200,1266,2660],[2639,2200,2660],[85,2632,2613],[1710,1711,2303],[2605,2594,2592],[2605,2592,2607],[2200,1778,1266],[2620,2630,606],[604,2620,606],[2632,2661,2613],[2632,2631,2661],[2631,2662,2661],[2631,2629,2662],[2634,2662,2629],[2621,2664,2663],[2621,2663,1713],[59,63,2333],[2606,885,886],[2604,2596,2594],[2605,2604,2594],[2622,2628,2630],[2620,2622,2630],[2613,2661,2615],[2661,2665,2615],[2615,2665,2617],[2666,2617,2665],[2666,2618,2617],[2666,474,2618],[2661,2662,2665],[1045,1228,1229],[1229,1190,1234],[1229,1234,1045],[63,64,2659],[2659,1377,1378],[2659,1378,63],[885,2619,884],[2619,2667,884],[2619,2407,2667],[2407,474,2667],[2596,2603,2598],[2604,2603,2596],[2626,2628,2623],[2622,2623,2628],[2625,2626,2623],[2634,2633,2662],[2633,2665,2662],[2668,887,884],[2668,2602,887],[2668,474,2602],[2667,2668,884],[2601,2600,2598],[2601,2598,2603],[2633,474,2666],[2633,2666,2665],[2667,474,2668],[2664,2621,2030],[2031,2664,2030],[2663,2664,2031],[2669,2663,2031],[2669,1713,2663],[2669,2216,1713],[2216,1712,1713],[196,194,192],[192,190,213],[192,213,196],[2214,1715,1712],[2214,907,1715],[2670,1715,907],[2671,2670,907],[2671,372,2670],[2671,359,372],[358,359,2671],[356,357,2541],[2541,357,2029],[2026,2541,2029],[2028,2669,2031],[2028,2216,2669],[2029,2672,2028],[2672,2215,2028],[2028,2215,2216],[2360,2026,2027],[2153,1917,90],[2153,90,1856],[2525,1300,1301],[2673,2360,2027],[2025,2673,2027],[434,428,2024],[428,424,2673],[2673,424,2360],[2361,424,359],[2361,359,356],[2670,372,2624],[2670,2624,1715],[2624,1714,1715],[534,1110,1845],[1279,912,534],[534,1845,1279],[1713,1714,2621],[2672,906,2215],[2672,905,906],[905,357,908],[358,908,357],[906,907,2214],[2215,906,2214],[2671,907,908],[358,2671,908],[1378,1379,2408],[1378,2408,63],[1396,1397,1482],[1396,1482,1233],[882,870,871],[871,750,483],[483,787,792],[882,871,483],[792,882,483],[1060,1061,939],[1060,939,1009],[1036,1156,1150],[1150,1060,1009],[1008,1036,1150],[1009,1008,1150],[2531,114,236],[2531,236,2538],[2549,839,2074],[2549,2074,2075],[2164,2012,2674],[2674,2676,2675],[2675,2677,1409],[2675,1409,2378],[2169,2164,2674],[2158,2169,2674],[2675,2378,2433],[2675,2433,2446],[2159,2158,2674],[549,2159,2674],[2675,2446,2440],[2675,2440,2439],[549,2674,2675],[548,549,2675],[2675,2439,2443],[2675,2443,2442],[2171,548,2675],[2172,2171,2675],[2675,2442,2314],[2675,2314,1513],[94,2172,2675],[2291,94,2675],[2675,1513,2307],[2675,2307,2302],[2293,2291,2675],[2675,2302,2297],[2297,2293,2675],[96,1550,1578],[96,1578,1688],[905,2672,2029],[905,2029,357],[1588,1590,602],[1588,602,1619],[2474,2066,2412],[2474,2412,2473],[1720,2558,1443],[1720,1443,488],[2680,2679,2678],[2681,1391,1444],[1444,2680,2678],[1444,2678,2681],[2681,2683,2682],[2681,2682,2684],[2025,2024,428],[2025,428,2673],[2336,820,111],[2336,111,112],[2686,2685,459],[2686,459,460],[1570,133,1679],[1570,1679,1618],[689,1496,1493],[689,1493,1494],[1773,1770,1768],[1771,1775,1776],[1773,1768,1771],[1776,1773,1771],[2204,2183,1808],[2204,1808,1809],[2185,1609,497],[2185,497,2183],[1536,1537,2035],[1536,2035,2586],[2110,1540,1538],[2687,2110,1538],[1536,2586,2588],[1536,2588,2638],[2688,2687,1538],[2689,2688,1538],[1536,2638,2643],[1536,2643,911],[2690,2689,1538],[2691,2690,1538],[1536,911,1993],[1536,1993,2647],[2692,2691,1538],[2684,2692,1538],[1536,2647,2544],[1536,2544,1566],[2488,2684,1538],[1301,2488,1538],[1536,1566,2356],[1536,2356,2536],[2526,1301,1538],[2528,2526,1538],[1538,1536,2536],[2532,2528,1538],[2536,2532,1538],[1058,986,964],[1058,964,965],[1058,965,981],[804,163,164],[804,164,803],[480,360,361],[659,660,651],[480,361,659],[480,659,651],[1486,1057,1489],[1486,1489,1487],[1499,1486,1487],[2033,86,87],[201,199,197],[201,197,1678],[2106,1449,1450],[517,2106,1450],[2693,2106,517],[2694,2693,517],[2350,2693,2694],[2695,2350,2694],[2696,2350,2695],[2697,2696,2695],[1953,2696,2697],[1953,2697,2698],[1953,2698,2699],[2698,2700,2699],[2699,2700,2133],[2133,2700,1470],[2133,1470,2132],[2132,1470,1467],[2132,1467,2701],[2701,1467,2702],[2701,2702,161],[161,2702,2703],[161,2703,1457],[161,1457,165],[2484,2481,2482],[2484,2482,2093],[2704,2220,805],[2704,805,2705],[2706,2704,2705],[2706,2705,2690],[2706,2690,2691],[520,1450,1451],[520,1451,2707],[519,520,2707],[519,2707,2708],[2709,519,2708],[2709,2708,2710],[2711,2709,2710],[2711,2710,2712],[2702,2711,2712],[2702,2712,2703],[1451,2107,2713],[2107,2108,2713],[2713,2108,2109],[2109,2110,2714],[2715,2109,2714],[2713,2109,2715],[2713,2715,2716],[2707,2713,2716],[2708,2707,2716],[2717,2714,2110],[2687,2717,2110],[2718,2717,2687],[1458,2718,2687],[1458,2719,2718],[1456,2719,1458],[2720,2719,1456],[1457,2720,1456],[2712,2720,1457],[2703,2712,1457],[1458,2687,2688],[803,1458,2688],[165,1457,803],[2689,803,2688],[806,803,2689],[2705,806,2689],[2705,2689,2690],[2721,2706,2691],[2692,2721,2691],[2722,2721,2692],[2682,2722,2692],[2682,2723,2722],[2683,2723,2682],[2683,2724,2723],[2725,2724,2683],[2725,2726,2724],[2727,2726,2725],[2727,2728,2726],[2729,2728,2727],[2729,2730,2728],[2731,2730,2729],[2732,2730,2731],[2733,2732,2731],[2734,2732,2733],[2735,2734,2733],[2736,2734,2735],[2737,2736,2735],[839,2736,2737],[839,2737,2074],[1946,1906,1907],[1907,1975,1905],[1905,1904,1615],[1615,1946,1907],[1907,1905,1615],[2073,2735,1442],[1442,2735,2733],[2682,2692,2684],[516,513,929],[929,930,694],[929,694,1488],[1489,516,929],[1488,1489,929],[2678,2683,2681],[2678,2725,2683],[2679,2725,2678],[2727,2725,2679],[2680,2727,2679],[2729,2727,2680],[1444,2729,2680],[2731,2729,1444],[1441,2731,1444],[2733,2731,1441],[1442,2733,1441],[2488,2681,2684],[1391,2681,2488],[1371,244,246],[250,298,1504],[1371,246,250],[1083,1749,1371],[1784,489,1083],[210,1584,1784],[1049,107,210],[250,1504,1049],[1083,1371,250],[210,1784,1083],[250,1049,210],[250,210,1083],[1443,1444,1391],[2075,1442,1443],[839,1953,2738],[839,2738,2739],[839,2739,2736],[2736,2739,2734],[2730,2740,2728],[2740,2741,2728],[2728,2741,2726],[2741,2742,2726],[2726,2742,2724],[2742,2743,2724],[2724,2743,2723],[2723,2743,2744],[2723,2744,2722],[2722,2744,2721],[2745,2741,2740],[2745,2746,2741],[2741,2746,2742],[2746,2747,2742],[2742,2747,2743],[2743,2747,2748],[2743,2748,2744],[2744,2748,2749],[2744,2749,2721],[2721,2749,2706],[2750,2740,2730],[2732,2750,2730],[2751,2750,2732],[2734,2751,2732],[2739,2751,2734],[2745,2752,2746],[2752,2753,2746],[2746,2753,2747],[2753,2754,2747],[2747,2754,2748],[2754,2755,2748],[2748,2755,2749],[2749,2755,2704],[2749,2704,2706],[2756,2745,2740],[2750,2756,2740],[2757,2756,2750],[2751,2757,2750],[2738,2757,2751],[2739,2738,2751],[2752,461,2753],[461,547,2753],[2753,547,2754],[547,804,2754],[2754,804,2755],[804,2220,2755],[2755,2220,2704],[2758,2752,2745],[2756,2758,2745],[2759,2758,2756],[2757,2759,2756],[2760,2759,2757],[2738,2760,2757],[2738,1953,2760],[529,99,1689],[529,1689,1815],[460,461,2752],[2758,460,2752],[2686,460,2758],[2759,2686,2758],[2761,2686,2759],[2760,2761,2759],[2760,1953,2761],[144,1572,1453],[144,1453,143],[2336,112,2501],[2761,2685,2686],[2761,1953,2685],[162,2701,161],[2135,2701,162],[2132,2701,2135],[2265,527,1710],[1710,2303,2301],[1710,2301,2265],[2762,2133,2134],[2762,2699,2133],[1953,2699,2762],[458,2487,546],[2763,2487,458],[459,2763,458],[2764,2763,459],[2685,2764,459],[2685,1953,2764],[1467,2711,2702],[1468,2709,2711],[1467,1468,2711],[2398,2399,2353],[2398,2353,2447],[2765,519,2709],[1468,2765,2709],[1469,2765,1468],[2700,1469,1470],[2765,518,519],[2766,518,2765],[1469,2766,2765],[2767,2766,1469],[2700,2767,1469],[2698,2767,2700],[517,1450,520],[2694,517,518],[2766,2694,518],[2695,2694,2766],[2767,2695,2766],[2697,2695,2767],[2698,2697,2767],[2707,1451,2713],[2710,2720,2712],[2710,2708,2768],[2708,2716,2768],[2768,2716,2769],[2769,2716,2715],[2769,2715,2717],[2717,2715,2714],[2720,2768,2719],[2710,2768,2720],[2719,2768,2769],[2719,2769,2718],[2769,2717,2718],[2705,805,806],[2487,2135,162],[2770,2135,2487],[2770,2134,2135],[2771,2134,2770],[2771,2762,2134],[1953,2762,2771],[2763,2770,2487],[2737,2735,2073],[2074,2737,2073],[2772,2770,2763],[2764,2772,2763],[2764,1953,2772],[2772,1953,2771],[2772,2771,2770],[1616,1943,2097],[1616,2097,2098],[1616,2098,2584],[2098,2099,2584],[2583,2099,2100],[1864,2583,2100],[1864,2100,2773],[1864,2773,1867],[1867,2773,2101],[1620,603,1647],[1620,1647,1649],[2652,2653,294],[2653,2102,294],[2102,2103,294],[2100,2101,2773],[2101,2102,2653],[294,2103,2351],[2351,2103,2104],[2693,2351,2104],[2693,2104,2105],[2693,2105,2106],[2350,2351,2693],[2696,296,2350],[295,2652,294],[2696,2774,296],[1953,2774,2696],[1953,1865,2774],[1865,1946,1864],[1865,1866,2774],[2774,1866,296],[1616,2584,1946],[1946,2583,1864],[1866,1867,296],[296,1867,295],[1867,2652,295],[1312,1227,560],[1312,560,841],[1545,1541,2050],[1547,2076,1546],[2037,1535,1536],[1538,1539,2111],[2037,1536,1538],[1538,2111,2037],[2039,2037,2111],[2039,2111,2112],[2038,2039,2112],[2038,2112,2113],[2041,2038,2113],[2041,2113,2114],[2040,2041,2114],[2040,2114,2115],[2043,2040,2115],[2043,2115,2116],[2042,2043,2116],[2042,2116,2117],[2045,2042,2117],[2045,2117,2118],[2044,2045,2118],[2044,2118,2119],[2047,2044,2119],[2047,2119,2120],[2046,2047,2120],[2046,2120,2121],[2049,2046,2121],[2049,2121,2122],[2048,2049,2122],[2048,2122,2123],[2775,2048,2123],[2775,2123,2776],[2063,2064,2777],[2063,2777,2088],[2062,2063,2088],[2062,2088,2089],[2061,2062,2089],[2061,2089,2086],[2060,2061,2086],[2060,2086,2087],[2059,2060,2087],[2059,2087,2084],[2058,2059,2084],[2058,2084,2085],[2057,2058,2085],[2057,2085,2082],[2056,2057,2082],[2056,2082,2083],[2055,2056,2083],[2055,2083,2080],[2054,2055,2080],[2054,2080,2081],[2053,2054,2081],[2053,2081,2078],[2052,2053,2078],[2052,2078,2079],[2051,2052,2079],[2051,2079,2077],[1545,2050,2051],[2051,2077,2076],[2051,2076,1547],[1544,1545,2051],[1547,1544,2051],[2004,2005,2778],[2008,2004,2779],[1409,2677,2780],[1411,1409,2781],[2677,2675,2782],[2675,2676,2783],[2005,2006,2784],[2674,2012,2785],[2012,2010,2786],[2010,2013,2787],[1587,2007,2788],[1589,1587,2789],[1591,1589,2790],[1592,1591,2791],[1593,1592,2792],[1594,1593,2793],[1595,1594,2794],[1596,1595,2795],[1597,1596,2796],[1598,1597,2797],[1599,1598,2798],[1600,1599,2799],[1601,1600,2800],[1602,1601,2801],[2048,2775,2802],[2046,2048,2803],[1603,1602,2804],[1604,1603,2805],[2042,2046,2806],[2035,2042,2807],[1605,1604,2808],[1606,1605,2809],[2013,2035,2810],[655,1606,2811],[643,655,2812],[1695,643,2813],[1696,1695,2814],[1697,1696,2815],[1698,1697,2816],[1699,1698,2817],[1700,1699,2818],[1701,1700,2819],[1702,1701,2820],[1703,1702,2821],[1704,1703,2822],[1705,1704,2823],[1706,1705,2824],[1707,1706,2825],[1575,1707,2826],[1542,1575,2827],[2052,1542,2828],[2064,2060,2829],[2060,2052,2830],[2006,2009,2831],[2009,1650,2832],[1650,1549,2833],[2088,2777,2834],[2086,2088,2835],[2411,1411,2836],[2082,2086,2837],[1549,2082,2838],[2091,2411,2839],[2776,2123,2840],[2123,2121,2841],[2121,2117,2842],[2117,2110,2843],[2110,2091,2844],[2007,2008,2845],[2676,2674,2846],[2775,2776,2847],[2777,2064,2848],[2778,2849,2004],[2779,2850,2008],[2780,2781,1409],[2781,2851,1411],[2782,2780,2677],[2783,2852,2675],[2784,2853,2005],[2785,2854,2674],[2786,2785,2012],[2787,2855,2010],[2788,2789,1587],[2789,2790,1589],[2790,2791,1591],[2791,2856,1592],[2792,2857,1593],[2793,2794,1594],[2794,2795,1595],[2795,2796,1596],[2796,2797,1597],[2797,2798,1598],[2798,2799,1599],[2799,2800,1600],[2800,2801,1601],[2801,2804,1602],[2802,2803,2048],[2803,2806,2046],[2804,2805,1603],[2805,2808,1604],[2806,2858,2042],[2807,2859,2035],[2808,2809,1605],[2809,2811,1606],[2810,2860,2013],[2811,2812,655],[2812,2813,643],[2813,2814,1695],[2814,2815,1696],[2815,2816,1697],[2816,2817,1698],[2817,2818,1699],[2818,2819,1700],[2819,2820,1701],[2820,2821,1702],[2821,2822,1703],[2822,2823,1704],[2823,2824,1705],[2824,2825,1706],[2825,2826,1707],[2826,2827,1575],[2827,2828,1542],[2828,2861,2052],[2829,2862,2064],[2830,2829,2060],[2831,2863,2006],[2832,2864,2009],[2833,2832,1650],[2834,2835,2088],[2835,2837,2086],[2836,2839,2411],[2837,2865,2082],[2838,2866,1549],[2839,2867,2091],[2840,2868,2776],[2841,2840,2123],[2842,2841,2121],[2843,2869,2117],[2844,2870,2110],[2845,2788,2007],[2846,2871,2676],[2847,2802,2775],[2848,2834,2777],[2005,2853,2778],[2004,2849,2779],[1411,2851,2872],[2675,2852,2782],[2676,2871,2783],[2006,2863,2784],[2010,2873,2786],[2010,2855,2873],[1592,2856,2792],[1593,2857,2793],[2042,2858,2807],[2035,2859,2810],[2013,2860,2874],[2013,2874,2875],[2013,2875,2876],[2013,2876,2877],[2013,2877,2878],[2013,2878,2879],[2013,2879,2880],[2013,2880,2881],[2013,2881,2882],[2013,2882,2883],[2013,2883,2884],[2013,2884,2885],[2013,2885,2886],[2013,2886,2887],[2013,2887,2888],[2013,2888,2889],[2013,2889,2890],[2013,2890,2891],[2013,2891,2892],[2013,2892,2893],[2013,2893,2894],[2013,2894,2895],[2013,2895,2787],[2064,2897,2896],[2064,2862,2897],[2052,2861,2830],[2009,2864,2831],[1411,2872,2836],[1549,2898,2833],[1549,2866,2898],[2082,2865,2899],[2082,2899,2838],[2117,2869,2842],[2110,2870,2843],[2091,2900,2844],[2091,2901,2900],[2091,2902,2901],[2091,2903,2902],[2091,2904,2903],[2091,2905,2904],[2091,2906,2905],[2091,2907,2906],[2091,2908,2907],[2091,2909,2908],[2091,2910,2909],[2091,2911,2910],[2091,2912,2911],[2091,2913,2912],[2091,2914,2913],[2091,2915,2914],[2091,2916,2915],[2091,2867,2917],[2091,2918,2916],[2091,2919,2918],[2091,2917,2920],[2091,2921,2919],[2091,2920,2921],[2008,2850,2845],[2674,2854,2846],[2776,2868,2847],[2064,2896,2848],[2836,2872,2851],[2836,2851,2781],[2836,2781,2780],[2836,2780,2782],[2836,2782,2852],[2836,2852,2783],[2836,2783,2871],[2836,2871,2846],[2836,2846,2854],[2836,2854,2785],[2836,2785,2786],[2836,2786,2873],[2836,2873,2855],[2836,2855,2787],[2836,2787,2895],[2836,2895,2894],[2836,2894,2893],[2836,2893,2892],[2836,2892,2891],[2836,2891,2890],[2836,2890,2889],[2836,2889,2888],[2836,2888,2887],[2836,2887,2886],[2836,2886,2885],[2836,2885,2884],[2836,2884,2883],[2836,2883,2882],[2836,2882,2881],[2836,2881,2880],[2836,2880,2879],[2836,2879,2878],[2836,2878,2877],[2836,2877,2876],[2836,2876,2875],[2836,2875,2874],[2836,2874,2860],[2836,2860,2810],[2836,2810,2859],[2836,2859,2807],[2836,2807,2858],[2836,2858,2806],[2836,2806,2803],[2836,2803,2802],[2836,2802,2847],[2847,2868,2840],[2847,2840,2841],[2847,2841,2842],[2847,2842,2869],[2847,2869,2843],[2847,2843,2870],[2847,2870,2844],[2847,2844,2900],[2847,2900,2901],[2847,2901,2902],[2847,2902,2903],[2847,2903,2904],[2847,2904,2905],[2847,2905,2906],[2847,2906,2907],[2847,2907,2908],[2847,2908,2909],[2847,2909,2910],[2847,2910,2911],[2847,2911,2912],[2847,2912,2913],[2847,2913,2914],[2847,2914,2915],[2847,2915,2916],[2847,2916,2918],[2847,2918,2919],[2847,2919,2921],[2847,2921,2920],[2847,2920,2917],[2847,2917,2867],[2847,2867,2839],[2847,2839,2836],[2789,2788,2845],[2789,2845,2850],[2789,2850,2779],[2789,2779,2849],[2789,2849,2778],[2789,2778,2853],[2789,2853,2784],[2789,2784,2863],[2789,2863,2831],[2789,2831,2864],[2789,2864,2832],[2789,2832,2833],[2789,2833,2898],[2789,2898,2866],[2789,2866,2838],[2789,2838,2899],[2789,2899,2865],[2789,2865,2837],[2789,2837,2835],[2789,2835,2834],[2789,2834,2848],[2848,2896,2897],[2848,2897,2862],[2848,2862,2829],[2848,2829,2830],[2848,2830,2861],[2848,2861,2828],[2848,2828,2827],[2848,2827,2826],[2848,2826,2825],[2848,2825,2824],[2848,2824,2823],[2848,2823,2822],[2848,2822,2821],[2848,2821,2820],[2848,2820,2819],[2848,2819,2818],[2848,2818,2817],[2848,2817,2816],[2848,2816,2815],[2848,2815,2814],[2848,2814,2813],[2848,2813,2812],[2848,2812,2811],[2848,2811,2809],[2848,2809,2808],[2848,2808,2805],[2848,2805,2804],[2848,2804,2801],[2848,2801,2800],[2848,2800,2799],[2848,2799,2798],[2848,2798,2797],[2848,2797,2796],[2848,2796,2795],[2848,2795,2794],[2848,2794,2793],[2848,2793,2857],[2848,2857,2792],[2848,2792,2856],[2848,2856,2791],[2848,2791,2790],[2848,2790,2789]], convexity=10);}

module opengrid_bare_snap(snap_body, fitment, thickness) {
    body_mode = (snap_body == "Directional") ? "Directional" : "Symmetric";
    // Base geometry is authored at 6.8 mm. A Lite board is the front 4 mm of a standard board, so a
    // thinner snap is the wall side of the full snap: cut off the other end, do not scale it.
    cut = 6.8 - thickness;
    if (cut > 0)
        translate([0, 0, -cut]) intersection() {
            og_opengrid_snap(body_mode, fitment, cut);
            translate([-5, -5, cut]) cube([og_snap_width + 10, og_snap_width + 10, 6.8]);
        }
    else
        og_opengrid_snap(body_mode, fitment, 0);
}

// Inlined opengrid helper module blocks from round_tray-v7.scad


module og_large_corner_cutouts() {
    large_cutout_offset = (og_snap_width - og_snap_short_side_length) / 2;
    linear_extrude(height = 5.3)
        polygon(
            points = [
                [0,0],[0, large_cutout_offset],[large_cutout_offset, 0],[0, og_snap_width-large_cutout_offset],
                [0, og_snap_width],[large_cutout_offset, og_snap_width],[og_snap_width-large_cutout_offset, og_snap_width],
                [og_snap_width, og_snap_width],[og_snap_width, og_snap_width-large_cutout_offset],[og_snap_width, large_cutout_offset],
                [og_snap_width, 0],[og_snap_width-large_cutout_offset, 0]
            ],
            paths = [[0, 1, 2], [3, 4, 5], [6, 7, 8], [9, 10, 11]]
        );
}


module og_corner_overhang_cutout_template() {
    translate([0, 0, 5.3])
        rotate([90, 0, 45])
            linear_extrude(height = 10)
                polygon(points = [[0, 0], [0, 1.1], [1.1, 0]]);
}


module og_corner_overhang_cutouts() {
    translate([-.8, 4.162, 0]) og_corner_overhang_cutout_template();
    rotate([0, 0, 90]) translate([-1.65, -20,0]) og_corner_overhang_cutout_template();
    rotate([0, 0, -90]) translate([-27, 5.353, 0]) og_corner_overhang_cutout_template();
    rotate([0, 0, 180]) translate([-27, -19.64, 0]) og_corner_overhang_cutout_template();
}


module og_bottom_slot_cutout_template() {
    hull()
        linear_extrude(height = 6.2) {
            circle(r = 0.4);
            translate([11.8, 0, 0]) circle(r = 0.4);
        }
}


module og_bottom_slot_cutouts(snap_body) {
    slot_inset = 1.5;
    if (snap_body == "Directional") {
        rotate([13, 0, 0])
            translate([6.75, slot_inset,-7])
                scale([1, 1, 2]) og_bottom_slot_cutout_template();
    } else {
        translate([6.75, slot_inset,-7])
            scale([1, 1, 2]) og_bottom_slot_cutout_template();
    }

    translate([slot_inset, 7, -0.01])
        rotate([0, 0, 90]) og_bottom_slot_cutout_template();
    translate([og_snap_width - slot_inset, 7, -0.01])
        rotate([0, 0, 90]) og_bottom_slot_cutout_template();
    if (snap_body != "Directional") {
        translate([6.75, og_snap_width - slot_inset,-7])
            scale([1, 1, 2]) og_bottom_slot_cutout_template();
    }
}


module og_triangle_directional_cutout_template(side_length, thickness) {
    height = side_length * 0.866;
    linear_extrude(height = thickness)
        polygon(points = [[0, 0], [side_length, 0], [side_length / 2.0, height]]);
}


module og_triangle_directional_cutout() {
    triangle_side_length = 3;
    cutout_thickness = 0.4;
    translate([(og_snap_width-triangle_side_length)/2, og_snap_width - 6, -0.1])
        og_triangle_directional_cutout_template(triangle_side_length, cutout_thickness);
}


module og_side_slot_cutouts(snap_body) {
    length = 11.4;
    width = 1;
    height = 0.4;
    top_shelf_thickness = 1.2;
    top_distance = 6.8 - top_shelf_thickness;

    translate([.75, 7, top_distance])
        rotate([0, 0, 90]) cube([length, width, height]);
    translate([og_snap_width, 7, top_distance])
        rotate([0, 0, 90]) cube([length, width, height]);
    translate([7, 0, top_distance]) cube([length, width, height]);
    if (snap_body != "Directional")
        translate([7, og_snap_width, top_distance]) cube([length, width, height]);
}


module og_snap_tab(x_scale, y_scale, z_scale) {
    base_x = 14 * x_scale;
    base_y = 4 * y_scale;
    top_x = 9.5 * x_scale;
    top_y = 2.2 * y_scale;
    height = 0.8 * z_scale;
    dx = (base_x - top_x) / 2;
    dy = (base_y - top_y) / 2;

    points = [
        [0, 0, 0], [base_x, 0, 0], [base_x, base_y, 0], [0, base_y, 0],
        [dx, dy, height], [dx+top_x, dy, height], [dx+top_x, dy+top_y, height], [dx, dy+top_y, height]
    ];
    faces = [[0, 3, 2, 1], [0, 1, 5, 4], [0, 4, 7, 3], [1, 2, 6, 5], [2, 3, 7, 6], [4, 5, 6, 7]];
    polyhedron(points=points, faces=faces);
}


module og_snap_tab_small(fitment) { og_snap_tab(x_scale = 0.8, y_scale = 0.5, z_scale = fitment); }


module og_top_tab(body, fitment, cut) {
    if (body == "Directional") {
        // On a thin snap the large tab gets a new ramp from the cut on; the side that locks stays the same.
        intersection_for (z = [1.4, max(1.4, cut)])
            translate([(og_snap_width + 14) / 2, og_snap_width - og_snap_part_overlap, z])
                rotate([90, 0, 180]) og_snap_tab(x_scale = 1.0, y_scale = (5.4 - z) / 4, z_scale = 1.0);
    } else {
        translate([(og_snap_width + og_snap_short_tab_length) / 2 + 0.4, og_snap_width - og_snap_part_overlap, 6.8 - og_snap_lite_thickness])
            rotate([90, 0, 180]) og_snap_tab_small(fitment);
    }
}


module og_right_tab(fitment) {
    translate([og_snap_width - og_snap_part_overlap, (og_snap_width - og_snap_short_tab_length) / 2, 6.8 - og_snap_lite_thickness])
        rotate([90, 0, 90]) og_snap_tab_small(fitment);
}


module og_left_tab(fitment) {
    translate([og_snap_part_overlap, (og_snap_width + og_snap_short_tab_length) / 2 + 0.4, 6.8 - og_snap_lite_thickness])
        rotate([90, 0, -90]) og_snap_tab_small(fitment);
}


module og_bottom_tab(fitment) {
    translate([(og_snap_width - og_snap_short_tab_length) / 2, og_snap_part_overlap, 6.8 - og_snap_lite_thickness])
        rotate([90, 0, 0]) og_snap_tab_small(fitment);
}


module og_bottom_half_snapfit_cutter() {
    rotate([90, 0, 90])
        linear_extrude(height = 20)
            polygon(points = [[0, 0], [0.8, 0], [0, 3.4]]);
}


module og_bottom_half_snapfit_cutouts() {
    cutout_offset = (og_snap_width - og_snap_long_side_length) / 2;
    translate([3, 0, 0]) og_bottom_half_snapfit_cutter();
    translate([og_snap_width-cutout_offset-1.555, 0, 0])
        rotate([0, 0, 45]) og_bottom_half_snapfit_cutter();
    translate([-3, 7.918, 0])
        rotate([0, 0, -45]) og_bottom_half_snapfit_cutter();
}


module og_primary_box() {
    cutout_offset = (og_snap_width - og_snap_long_side_length) / 2;
    linear_extrude(height = 6.8)
        polygon(
            points = [
                [0, cutout_offset], [0, cutout_offset + og_snap_long_side_length], [cutout_offset, og_snap_width],
                [cutout_offset + og_snap_long_side_length, og_snap_width], [og_snap_width, cutout_offset + og_snap_long_side_length],
                [og_snap_width, cutout_offset], [cutout_offset + og_snap_long_side_length, 0], [cutout_offset, 0]
            ]
        );
}


module og_opengrid_snap(snap_body, fitment, cut) {
    union() {
        difference() {
            og_primary_box();
            og_large_corner_cutouts();
            og_corner_overhang_cutouts();
            og_bottom_slot_cutouts(snap_body);
            og_side_slot_cutouts(snap_body);
            if (snap_body == "Directional") {
                og_triangle_directional_cutout();
                og_bottom_half_snapfit_cutouts();
            }
        }
        og_top_tab(body = snap_body, fitment = fitment, cut = cut);
        og_bottom_tab(fitment = fitment);
        og_left_tab(fitment = fitment);
        og_right_tab(fitment = fitment);
    }
}
