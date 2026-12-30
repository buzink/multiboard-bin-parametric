// Rectangular Bin - Parametric

include <BOSL2/std.scad>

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

// Scales how far the two lock ridges on the sides of the Multiconnect slots stick out
slot_dimple_scale = 1; //[0.5:.05:1.5]

// Leave out the lock ridges in the Multiconnect slots, so the bin slides off freely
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

// Dimensions of the official openGrid snap; the opening in the board is 25 mm
og_snap_width = 24.8;
og_snap_core_corner = 4.81837;    // chamfer at the corners of the part that goes through the board
og_snap_small_tab_radius = 7;     // rounding of the ends of the snap tabs
og_snap_large_tab_radius = 1.4;   // the same for the large tab of a Directional snap (0.9 on the Lite version)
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
multiboard_height = 6.2; // this and the hole sizes below: official Tile Components remixing files (994663)
multiboard_default_fn = 32;
multiboard_cell_size = 25;
multiboard_side_l = multiboard_cell_size / (1 + 2 * cos(45));
multiboard_size_l_offset = (multiboard_cell_size - multiboard_side_l) / 2;
multiboard_multihole_thick_height = 2.2;
multiboard_multihole_thick_size = 21.4;
multiboard_multihole_thin_size = 23.4;
multiboard_multihole_thick_side_l = multiboard_multihole_thick_size / (1 + 2 * cos(45));
multiboard_multihole_thick_bound_circle_d = multiboard_multihole_thick_side_l / sin(22.5);
multiboard_multihole_thin_side_l = multiboard_multihole_thin_size / (1 + 2 * cos(45));
multiboard_multihole_thin_bound_circle_d = multiboard_multihole_thin_side_l / sin(22.5);
multiboard_multihole_base_fn = 8;
multiboard_multihole_thread_d1 = 22.5;
multiboard_multihole_thread_d2 = multiboard_multihole_thick_size;
multiboard_multihole_thread_h1 = 0.5;
multiboard_multihole_thread_h2 = 1.6;
multiboard_multihole_thread_pitch = 2.5;
multiboard_peg_hole_thick_height = 4.2;
multiboard_peg_hole_thick_size = 6;
multiboard_peg_hole_thin_size = 8;
multiboard_peg_hole_thread_pitch = 3.125;
multiboard_peg_hole_thread_d1 = 7;
multiboard_peg_hole_thread_d2 = multiboard_peg_hole_thick_size;
multiboard_peg_hole_thread_h1 = 0.625;
multiboard_peg_hole_thread_h2 = 2.5;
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
multiconnect_slot_cut_depth = 4.15 * slot_tolerance; // depth of a Multiconnect slot in the back of the bin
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
multiboard_snap_size = multiboard_simplicity ? 20.834 : 23.12;
multiboard_snap_depth = 6;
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
// Multiconnect v2 slot, drawn with the dimensions of the official back by David D (CC BY,
// https://www.printables.com/model/1008622). y = 0 is the bottom of the slot; the back of the bin is at
// y = 4.15, and the cut goes on to y = 5. The round top is centered on the origin.
module slotTool(totalHeight) {
    slotProfile = [[0, 0], [10.15, 0], [10.15, 1.2121], [7.65, 3.7121], [7.65, 5], [0, 5]];
    // The two lock ridges on the sides of the slot, just below the round top (the Snap-in back). The
    // connector clicks past them, or into them with the notches of the Snap-in connectors.
    ridge = 0.6 * slot_dimple_scale;
    scale(v = slot_tolerance) {
        rotate([90, 0, 0])
            rotate_extrude($fn = 128)
                polygon(slotProfile);
        rotate([180, 0, 0])
            difference() {
                linear_extrude(height = totalHeight + 1)
                    union() {
                        polygon(slotProfile);
                        mirror([1, 0, 0]) polygon(slotProfile);
                    }
                if (!slot_quick_release)
                    for (side = [0, 1]) mirror([side, 0, 0])
                        translate([0, 6, 0]) rotate([90, 0, 0])
                            linear_extrude(7) polygon([[10.15 - ridge, -0.01], [11, -0.01], [11, 8], [10.15, 8]]);
            }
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
        rotate(-112, [0, 0, 1])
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
    rotate(-51, [0, 0, 1]) {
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
                translate([cube_x + cube_depth - multiconnect_slot_cut_depth, y_off, cube_height - 5.5 - 10.15 * slot_tolerance])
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
                translate([outer_front_x + multiconnect_slot_cut_depth, y_off, cube_height - 5.5 - 10.15 * slot_tolerance])
                    rotate([0, 0, -90])
                        slotTool(cube_height);
            }
        }

        if (left_wall_type == "multiconnect") {
            for (col = [0:side_peg_cols - 1]) {
                x_off = side_rail_mid_x + (col - (side_peg_cols - 1) / 2) * side_peg_spacing_x;
                translate([x_off, -outer_width / 2 + multiconnect_slot_cut_depth, cube_height - 5.5 - 10.15 * slot_tolerance])
                    rotate([0, 0, 0])
                        slotTool(cube_height);
            }
        }

        if (right_wall_type == "multiconnect") {
            for (col = [0:side_peg_cols - 1]) {
                x_off = side_rail_mid_x + (col - (side_peg_cols - 1) / 2) * side_peg_spacing_x;
                translate([x_off, outer_width / 2 - multiconnect_slot_cut_depth, cube_height - 5.5 - 10.15 * slot_tolerance])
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

// --- Original MultiBoard snaps ---
// Drawn with the dimensions of the official remixing files (multibuild.io part 994667): Blank Snap
// Standard, Directional and Hook, in the Raised version, which is made for a part on the front of the
// board. z = 0 sits on the bin wall (the front of the board), z = 6 is the end in the board; local +Y is up.
// The Directional and the Hook snap go in at an angle, top first, so only the top row of a bin uses them.

// Regular octagon with its flat sides at distance f from the center.
function mb_regular_octagon(f) = let (c = f * tan(22.5))
    [[f, -c], [f, c], [c, f], [-c, f], [-f, c], [-f, -c], [-c, -f], [c, -f]];

// Points of an arc from angle a1 to a2.
function mb_arc(center, r, a1, a2, steps) =
    [for (i = [0:steps]) let (a = a1 + (a2 - a1) * i / steps) center + r * [cos(a), sin(a)]];

// Hook on the top side of the Hook snap, behind the board: one solid through cross sections at y.
module mb_original_hook(diagonal) {
    join = 9.4462;   // y where the hollow inner arc goes over into the outer arc (radius 2)
    tip = 13.1626;   // y where the outer arc goes over into the rounded tip (radius 0.2)
    steps = [[7.35, 6], [join, 1], [9.6, 4], [10.575, 2], [10.870, 4], [11.7, 3], [12.284, 5], [12.964, 10], [tip, 0]];
    stations = concat([for (i = [0:len(steps) - 2], k = [0:steps[i][1] - 1])
        steps[i][0] + (steps[i + 1][0] - steps[i][0]) * k / steps[i][1]], [tip]);
    half_width = function (y) y <= 10.870 ? diagonal - y : y < 12.284 ? 5.5 - sqrt(4 - pow(y - 12.284, 2)) : 3.5;
    front = function (y) y <= 11.7 ? max(2, 6.2 - 2 * (11.7 - y)) : y <= 12.964 ? 6.2 : 6.4 - sqrt(0.04 - pow(y - 12.964, 2));
    back = function (y) y <= join ? 8.4246 - sqrt(pow(2.4246, 2) - pow(y - 7.35, 2)) : 6.2 + sqrt(4 - pow(y - 11.175, 2));
    last = len(stations) - 1;
    polyhedron(
        points = [for (y = stations, p = let (w = half_width(y))
            [[-w, front(y)], [w, front(y)], [w, back(y)], [-w, back(y)]]) [p[0], y, p[1]]],
        faces = concat([[3, 2, 1, 0]],
            [for (k = [0:last - 1], i = [0:3]) [k * 4 + (i + 1) % 4, k * 4 + 4 + (i + 1) % 4, k * 4 + 4 + i, k * 4 + i]],
            [[last * 4, last * 4 + 1, last * 4 + 2, last * 4 + 3]]));
}

module mb_original_snap(holding_tolerance = 1, snap_type = "normal") {
    f = 10.575;                               // flat side of the part in the board
    c = f * tan(22.5);                        // half a flat side
    diagonal = f + c;                         // x + y on the diagonal sides
    directional = snap_type != "normal";
    bump = concat([[f - 0.2, 6], [f, 6]], [for (p = mb_arc([10.55, 5.252], 0.5, 40, 0, 5)) [f + (p.x - f) * holding_tolerance, p.y]],
                  [[f + 0.475 * holding_tolerance, 5], [f - 0.2, 3.763 - 0.2 * 1.237 / (0.475 * holding_tolerance)]]);
    difference() {
        union() {
            // regular octagon with a flange that fills the chamfer of the hole at the front of the board
            og_stack([[mb_regular_octagon(11.56), 0], [mb_regular_octagon(f), 1.97], [mb_regular_octagon(f), 6]]);
            // click bumps; exact points instead of an extruded outline, which OpenSCAD rounds
            for (a = directional ? [0, 180] : [0:90:270])
                rotate([0, 0, a]) og_hull([for (p = bump) [[[p.x, -1.5], [p.x, 1.5]], p.y]]);
            // lip on the top side, behind the board
            if (snap_type == "moderate_weight")
                og_hull([for (p = [[10, 2.8], [11.47, 5.74], [11.47, 5.94], [11.41, 6], [10, 6]])
                    [[[p[0] - diagonal, p[0]], [diagonal - p[0], p[0]]], p[1]]]);
            if (snap_type == "heavy_weight") mb_original_hook(diagonal);
        }
        // L-shaped slots that let the click bumps flex
        for (a = directional ? [0, 180] : [0:90:270])
            rotate([0, 0, a]) {
                translate([8.975, -3.58, 2.6]) cube([0.8, 7.16, 4]);
                translate([9.7, -3.58, 2.6]) cube([1.5, 7.16, 1]);
            }
        // rounded bottom side, so the snap can tilt into the board
        if (directional) {
            r = snap_type == "heavy_weight" ? 0.8 : 0.4;
            e = snap_type == "heavy_weight" ? [9.619, 5.2] : [9.959, 5.6];
            touch = snap_type == "heavy_weight" ? 8.505 : 9.86; // angle where the small arc meets the large one
            rotate([90, 0, -90]) linear_extrude(12, center = true)
                polygon(concat(mb_arc(e, r, 90, touch, 8), mb_arc([-4.425, 3.1], 15, asin((e.y + r * sin(touch) - 3.1) / 15), 0, 8),
                               [[11.5, 3.1], [11.5, 6.5], [e.x, 6.5]]));
            // the Hook snap is also rounded on the two bottom diagonals
            if (snap_type == "heavy_weight")
                for (a = [-45, 45]) rotate([0, 0, a])
                    rotate([90, 0, -90]) linear_extrude(12, center = true)
                        polygon([[10.106, 6], [10.176, 5.993], [10.237, 5.976], [10.304, 5.946], [10.361, 5.909], [10.421, 5.858],
                                 [10.481, 5.79], [10.533, 5.713], [10.575, 5.632], [11.5, 5.632], [11.5, 6.5], [10.106, 6.5]]);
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
    profile = [[-0.02, 10.72], [1.2, 9.5], [t - 1.2, 9.5], [t + 0.02, 10.72]];
    for (i = [0:len(profile) - 2])
        og_hull([for (r = [profile[i], profile[i + 1]]) [mb_hole_octagon(r[1], s), r[0]]]);
    // V-groove in the four flat sides (21.4 flat-to-flat at the bottom), where the snaps click in
    groove = mb_hole_octagon(9.5, s)[1].y;  // as wide as the flat side
    for (a = [0:90:270])
        rotate([0, 0, a])
            og_hull([for (p = [[9.0, 1.1], [10.7, 2.8], [10.7, 3.4], [9.0, 5.1]]) [[[p[0] + s, -groove], [p[0] + s, groove]], p[1]]]);
    // corner pockets (4.0 wide, 1.2 deep) for the ribs of the hooked snaps
    // [distance along the diagonal, half width, distance to the middle of the plate]
    pocket = [[11.7, 1.6, 1.1], [11.7, 2, 0.7], [10.7, 1.6, 1.1], [10.7, 2, 0.7]];
    entry = [[10.71, 1.6, 1.1], [10.71, 2, 0.7], [10.3, 1.766, 1.5], [10.3, 2.4, 0.866]];
    for (q = [[1, 1], [-1, 1], [-1, -1], [1, -1]])
        translate([q.x * s, q.y * s, 0])
            rotate([0, 0, atan2(q.y, q.x)])
                for (part = [pocket, entry])
                    og_hull([for (p = part, sy = [-1, 1], sz = [-1, 1]) [[[p[0], sy * p[1]]], t / 2 + sz * p[2]]]);
}

module mb_simplicity_thread_hole() {
    t = multiboard_simplicity_plate_thickness;
    $fn = 32;
    // 9.35 counterbore, 45 degree chamfer down to the 6.0 minor diameter
    rotate_extrude()
        polygon([[0, -0.02], [4.675, -0.02], [4.675, 0.325], [3.0, 2], [3.0, t - 2], [4.675, t - 0.325], [4.675, t + 0.02], [0, t + 0.02]]);
    // thread: 7.0 major diameter, pitch 3.125 (unchanged from the original plates)
    if (!$preview)
        intersection() {
            translate([0, 0, -0.02])
                cylinder(h = t + 0.04, r = 4);
            rotate([0, 0, -51]) translate([0, 0, -1.25])
                multiboard_trapz_thread(7, 6, 0.625, 2.5, thread_len = t + 2.5, pitch = 3.125);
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

// --- MultiBoard Simplicity click snap (dimensions of the official Click Medium Snap 3017308) ---
// Built along +Z: z = 0 sits on the bin wall, z = 6 is the tip that enters the plate first.
// Local +Y is the print-up direction (the bore is a teardrop so it prints without support).
// Irregular octagon: flat sides at distance f from the center, diagonal sides at f + 1.
function mb_simplicity_octagon(f) = let(d = f + 1, c = d * sqrt(2) - f) [
    [f, -c], [f, c], [c, f], [-c, f], [-f, c], [-f, -c], [-c, -f], [c, -f]
];

// Hollow center instead of the thread of the official snap, so the walls can flex the same way.
module mb_simplicity_bore() {
    translate([0, 0, -0.01])
        linear_extrude(height = 6.1)
            teardrop2d(r = 7.6, ang = 45, cap_h = 7.7, $fn = 64);
}

module mb_simplicity_click_snap(holding_tolerance = 1) {
    // [z, flat-side distance] of the snap body
    body_profile = [[0, 10.3], [0.283, 10.417], [1.3, 9.4], [3.1, 9.4], [5.801, 9.164], [6, 8.946]];
    bump_width = 7;
    bump_profile = [[9.2, 1.7], [9.4, 1.7], [9.4 + 0.275 * holding_tolerance, 1.975], [9.379, 3.828],
                    [9.359, 3.904], [9.34, 3.952], [9.323, 3.982], [9.2, 3.982]];
    difference() {
        union() {
            for (i = [0:len(body_profile) - 2])
                og_hull([for (r = [body_profile[i], body_profile[i + 1]]) [mb_simplicity_octagon(r[1]), r[0]]]);
            for (a = [0, 90, 180, 270])
                rotate([0, 0, a])
                    rotate([90, 0, 0])
                        linear_extrude(height = bump_width, center = true)
                            polygon(bump_profile);
        }
        mb_simplicity_bore();
    }
}

// --- MultiBoard Simplicity hooked snap (dimensions of the official Hooked Medium Snap 3015469) ---
// Same frame as mb_simplicity_click_snap. The hook is on local +Y (up): tilt the bin, hook the top in first,
// then push the bottom in. It carries the load downward, so only the top row of a bin can use it.
// Octagon from the distances of its 8 sides: [right, top-right, top, top-left, left, bottom-left, bottom, bottom-right].
function mb_line_cross(a1, d1, a2, d2) = let(det = cos(a1) * sin(a2) - sin(a1) * cos(a2))
    [(d1 * sin(a2) - d2 * sin(a1)) / det, (cos(a1) * d2 - cos(a2) * d1) / det];

function mb_octagon_from_sides(d) = [
    for (i = [0:7]) mb_line_cross(i * 45, d[i], ((i + 1) % 8) * 45, d[(i + 1) % 8])
];

module mb_simplicity_hooked_snap(holding_tolerance = 1) {
    // [z, side, top diagonal, top, bottom diagonal, bottom]
    body_profile = [
        [0,     10.3,   11.3,   10.3,   11.3,   10.3],
        [0.283, 10.417, 11.417, 10.417, 11.417, 10.417],
        [1.3,   9.4,    10.4,   9.4,    10.4,   9.4],
        [3.1,   9.4,    10.4,   9.4,    10.4,   9.4],
        [4.6,   9.4,    10.4,   9.4,    10.269, 9.269],
        [4.9,   9.4,    10.4,   9.4,    10.129, 9.129],
        [5.6,   9.4,    10.895, 10.1,   9.8026, 8.8026],
        [5.673, 9.327,  10.947, 10.173, 9.7685, 8.7685],
        [5.717, 9.283,  10.924, 10.217, 9.748,  8.748],
        [6,     9,      10.778, 10.1,   9.616,  8.616]
    ];
    hook_profile = [[9.2, 1.5], [9.4, 1.5], [10.6, 2.7], [10.6, 3.5], [9.4, 4.7], [9.2, 4.7]];
    hook_width = 2 * mb_simplicity_octagon(9.4)[1].y;
    // ribs: [distance along the diagonal, half width, distance to the middle of the rib at z = 3.1]
    rib = [[10.2, 1.434, 1.2], [10.2, 2, 0.634], [10.4, 1.434, 1.2], [10.4, 2, 0.634], [11.025, 1.175, 0.575], [11.025, 1.375, 0.375]];
    bump_width = 3;
    bump_profile = [[9.1, 1.5], [9.4, 1.5], for (p = [[0.475, 1.975], [0.28, 3.819], [0.27, 3.87], [0.25, 3.928], [0.228, 3.976],
                    [0.201, 4.02], [0.175, 4.056]]) [9.4 + p[0] * holding_tolerance, p[1]], [9.286, 4.4], [9.1, 4.4]];
    difference() {
        union() {
            for (i = [0:len(body_profile) - 2])
                og_hull([for (r = [body_profile[i], body_profile[i + 1]])
                    [mb_octagon_from_sides([r[1], r[2], r[3], r[2], r[1], r[4], r[5], r[4]]), r[0]]]);
            // hook on the top side
            rotate([0, 0, 90])
                rotate([90, 0, 0])
                    linear_extrude(height = hook_width, center = true)
                        polygon(hook_profile);
            // ribs on the top diagonals, into the corner pockets of the hole
            for (a = [45, 135])
                rotate([0, 0, a])
                    og_hull([for (p = rib, sy = [-1, 1], sz = [-1, 1]) [[[p[0], sy * p[1]]], 3.1 + sz * p[2]]]);
            // click bump on the bottom side
            rotate([0, 0, -90])
                rotate([90, 0, 0])
                    linear_extrude(height = bump_width, center = true)
                        polygon(bump_profile);
        }
        mb_simplicity_bore();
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
        // original peg: the middle of the upper peg, at Z 28.8, goes 6 mm below the top
        for (col = [0:peg_cols - 1]) {
            y_off = (col - (peg_cols - 1) / 2) * peg_spacing_x;
            difference() {
                if (multiboard_simplicity)
                    translate([cube_x + cube_depth, y_off, cube_height - 36.8])
                        multiboard_peg_pair(peg_spacing_effective) multiboard_pegclick_mount();
                else
                    translate([cube_x + cube_depth, y_off, cube_height - 34.8])
                        multiboard_peg_pair(peg_spacing_effective) multiboard_peg_mounts();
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
                    translate([cube_x + cube_depth, y_off, z_off])
                        rotate([90, 0, 90])
                            if (!multiboard_simplicity)
                                mb_original_snap(holdingTolerance, snap_type);
                            else if (row == multiboard_snap_rows - 1 && multiboard_simplicity_top_snap == "hooked")
                                mb_simplicity_hooked_snap(holdingTolerance);
                            else
                                mb_simplicity_click_snap(holdingTolerance);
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
                    // The wide corners go against the wall: they do not fit through the board.
                    translate([cube_x + cube_depth + opengrid_snap_thickness, y_off, z_off + 0.3])
                        rotate([0, 90, 180])
                            rotate([0, 0, 90])
                                opengrid_bare_snap(snap_body_type, opengrid_snap_thickness);
                    cylinder(h = cube_height + 1, d = inner_diameter, $fn = 128);
                }
            }
        }
    }
}

// --- Original MultiBoard peg (plate part of the official Pegboard Click remixing file 994661) ---
// X = out of the bin wall (0 = wall), Y = sideways (centered), Z = up; simplified to within 0.004 mm.
// Bounding box: X [-0.3, 9.6], Y [-2.6, 2.6], Z [0, 34.0]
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

module multiboard_peg_mounts() {polyhedron(
 points=[[-0.3,-2.447,2.064],[-0.3,-2.34,1.923],[-0.3,-2.6,2.303],[-0.3,-2.54,2.203],[-0.3,-2.222,1.785],[-0.3,-2.102,1.66],[-0.3,-1.97,1.538],[-0.3,-2.6,5.297],[-0.002,-2.496,5.466],[-0.3,-2.367,5.643],[-0.3,-2.266,5.767],[-0.3,-2.159,5.883],[-0.3,-2.034,6.006],[1,-2.6,5.298],[1.197,-2.6,5.297],[1,-2.494,5.469],[1.193,-2.494,5.466],[1,-2.395,5.608],[1,-2.282,5.748],[1.089,-2.168,5.874],[1,-2.052,5.989],[-0.001,-1.8,1.399],[-0.3,-1.581,1.25],[-0.001,-1.348,1.12],[-0.3,-1.897,6.124],[-0.3,-1.739,6.245],[-0.3,-1.611,6.331],[-0.3,-1.475,6.412],[-0.3,-1.308,6.5],[1,-1.917,6.108],[1,-1.796,6.204],[1,-1.67,6.293],[1,-1.558,6.364],[1,-1.428,6.439],[1,-1.308,6.5],[2.001,-2.473,2.102],[2.001,-2.333,1.912],[2.001,-2.6,2.302],[2,-2.6,3.8],[2,-2.192,1.751],[2,-2.078,1.636],[1.459,-2.528,5.408],[1.341,-2.421,5.569],[1.271,-2.333,5.684],[1.618,-2.6,5.28],[1.769,-2.533,5.382],[1.704,-2.44,5.525],[1.591,-2.337,5.668],[1.293,-2.24,5.793],[1.402,-2.135,5.902],[1.308,-2.046,5.991],[1.303,-1.95,6.077],[1.684,-2.192,5.83],[1.612,-1.951,6.064],[1.711,-2.067,5.954],[1.952,-2.6,5.258],[1.848,-2.315,5.678],[2.058,-2.388,5.568],[2.328,-2.6,5.219],[2.141,-2.497,5.407],[2.186,-2.292,5.675],[2.369,-2.388,5.535],[1.999,-2.191,5.807],[1.909,-1.952,6.045],[2.077,-2.083,5.911],[2.196,-2.208,5.77],[2.215,-2.024,5.952],[2.001,-1.943,1.514],[2,-1.801,1.4],[2.001,-1.629,1.28],[2,-1.458,1.178],[1.206,-1.816,6.188],[1.312,-1.645,6.306],[1.518,-1.81,6.183],[1.624,-1.62,6.311],[1.309,-1.488,6.402],[1.211,-1.31,6.498],[1.422,-1.31,6.493],[1.63,-1.424,6.425],[1.741,-1.308,6.478],[1.924,-1.85,6.126],[1.953,-1.75,6.2],[2.227,-1.889,6.068],[2.169,-1.643,6.255],[2.341,-1.748,6.164],[1.833,-1.599,6.31],[2.045,-1.528,6.337],[2.257,-1.464,6.354],[1.931,-1.437,6.399],[2.055,-1.309,6.455],[2.362,-1.308,6.425],[-0.3,-1.146,1.027],[-0.3,-0.997,0.97],[-0.3,-0.805,0.91],[-0.3,-0.655,0.872],[-0.002,-0.431,0.83],[-0.3,-0.23,0.809],[-0.3,-0.07,0.801],[2.001,-1.296,1.094],[2.001,-1.078,1],[2,-0.888,0.934],[2,-0.766,0.899],[2.001,-0.615,0.863],[2,-0.433,0.831],[2,-0.27,0.812],[2.001,-0.09,0.801],[2.436,-2.6,3.745],[2.665,-2.6,3.707],[2.931,-2.6,3.657],[3.158,-2.6,3.608],[3.422,-2.6,3.543],[2.618,-2.508,5.331],[2.514,-2.286,5.645],[2.662,-2.404,5.474],[2.827,-2.601,5.146],[2.995,-2.474,5.321],[2.776,-2.291,5.6],[2.5,-2.155,5.793],[2.513,-2.045,5.898],[2.424,-1.952,5.993],[2.693,-1.957,5.953],[2.918,-2.207,5.675],[2.813,-2.061,5.841],[3.139,-2.544,5.185],[3.208,-2.6,5.075],[3.019,-2.368,5.465],[3.248,-2.313,5.49],[3.315,-2.463,5.274],[3.527,-2.6,5.005],[3.584,-2.534,5.107],[3.424,-2.42,5.314],[3.535,-2.361,5.368],[3.102,-2.083,5.771],[3.024,-1.991,5.871],[3.315,-2.182,5.629],[3.319,-2.007,5.802],[3.43,-1.954,5.826],[2.557,-1.815,6.089],[2.564,-1.63,6.219],[2.839,-1.867,6.006],[2.851,-1.768,6.08],[2.862,-1.665,6.152],[2.466,-1.455,6.337],[2.804,-1.502,6.264],[2.969,-1.309,6.342],[2.684,-1.31,6.384],[3.041,-1.874,5.968],[3.057,-1.747,6.062],[3.165,-1.685,6.088],[3.337,-1.839,5.942],[3.466,-1.727,5.999],[3.193,-1.509,6.195],[3.093,-1.403,6.272],[3.4,-1.609,6.094],[3.309,-1.31,6.281],[3.505,-1.421,6.184],[3.746,-2.6,3.453],[4.066,-2.6,3.352],[4.284,-2.6,3.276],[4.54,-2.6,3.179],[3.698,-2.448,5.208],[3.727,-2.358,5.327],[3.919,-2.6,4.908],[3.921,-2.484,5.1],[3.985,-2.394,5.212],[3.67,-2.243,5.482],[3.686,-2.155,5.575],[3.607,-2.067,5.683],[3.785,-1.954,5.747],[4.035,-2.261,5.368],[4.052,-2.167,5.47],[3.905,-2.082,5.596],[4.123,-1.967,5.649],[4.262,-2.6,4.806],[4.32,-2.535,4.903],[4.326,-2.426,5.069],[4.215,-2.323,5.242],[4.557,-2.6,4.713],[4.611,-2.495,4.873],[4.583,-2.388,5.041],[4.515,-2.276,5.208],[4.785,-2.312,5.073],[4.446,-2.181,5.341],[4.305,-2.056,5.513],[4.589,-2.041,5.441],[4.702,-1.6,3.113],[3.646,-1.861,5.858],[3.775,-1.71,5.943],[4.042,-1.876,5.747],[3.987,-1.774,5.843],[3.795,-1.559,6.039],[3.622,-1.308,6.218],[3.812,-1.422,6.115],[4.092,-1.599,5.939],[4.023,-1.308,6.123],[4.118,-1.427,6.036],[4.253,-1.811,5.743],[4.433,-1.891,5.626],[4.282,-1.661,5.845],[4.468,-1.729,5.742],[4.629,-1.888,5.567],[4.76,-1.729,5.652],[4.401,-1.568,5.873],[4.413,-1.467,5.931],[4.427,-1.311,6.014],[4.786,-1.601,5.733],[4.713,-1.486,5.828],[4.741,-1.31,5.917],[-0.3,-2.6,27.303],[-0.3,-2.534,27.195],[-0.3,-2.438,27.052],[-0.3,-2.353,26.939],[-0.001,-2.249,26.814],[-0.3,-1.993,26.558],[-0.3,-2.094,26.652],[-0.3,-2.6,30.297],[-0.001,-2.51,30.445],[-0.3,-2.398,30.602],[-0.3,-2.302,30.723],[-0.001,-2.181,30.86],[-0.3,-2.058,30.983],[-0.3,-1.879,26.461],[-0.3,-1.748,26.362],[-0.3,-1.623,26.277],[-0.3,-1.501,26.202],[-0.3,-1.35,26.121],[-0.001,-1.917,31.108],[-0.3,-1.713,31.263],[-0.3,-1.524,31.384],[-0.3,-1.405,31.451],[-0.3,-1.308,31.5],[-0.002,-1.139,26.024],[-0.3,-0.917,25.944],[-0.3,-0.718,25.887],[-0.3,-0.594,25.859],[-0.3,-0.449,25.833],[-0.3,-0.25,25.81],[-0.3,-0.101,25.802],[2.858,-2.6,27.303],[2.872,-2.563,27.24],[2.9,-2.487,27.121],[2.935,-2.379,26.971],[2.959,-2.293,26.866],[2.985,-2.196,26.755],[3.102,-2.6,27.426],[3.112,-2.531,27.303],[3.17,-2.446,27.19],[3.193,-2.35,27.06],[3.345,-2.6,27.554],[3.41,-2.459,27.336],[3.484,-2.521,27.48],[3.471,-2.364,27.223],[3.172,-2.274,26.945],[3.032,-1.98,26.545],[3.01,-2.094,26.652],[3.141,-1.991,26.609],[3.307,-2.199,26.92],[3.526,-2.267,27.119],[3.57,-2.182,27.037],[3.359,-2.09,26.82],[3.517,-1.984,26.792],[3.334,-2.6,30.297],[3.443,-2.6,30.298],[3.415,-2.526,30.42],[3.596,-2.534,30.412],[3.595,-2.465,30.516],[3.411,-2.424,30.569],[3.334,-2.309,30.717],[3.539,-2.355,30.662],[3.487,-2.235,30.804],[3.334,-2.173,30.869],[3.474,-2.134,30.91],[3.334,-2.064,30.977],[3.477,-2.02,31.02],[3.062,-1.816,26.411],[3.199,-1.833,26.491],[3.083,-1.691,26.321],[3.251,-1.668,26.385],[3.459,-1.835,26.624],[3.508,-1.687,26.528],[3.108,-1.517,26.21],[3.132,-1.315,26.103],[3.3,-1.487,26.284],[3.548,-1.551,26.451],[3.592,-1.378,26.364],[3.355,-1.938,31.091],[3.528,-1.895,31.13],[3.388,-1.764,31.227],[3.334,-1.687,31.281],[3.567,-1.768,31.229],[3.52,-1.641,31.314],[3.334,-1.558,31.364],[3.519,-1.512,31.395],[3.434,-1.387,31.461],[3.403,-1.308,31.5],[3.551,-1.308,31.504],[3.709,-2.38,27.376],[3.963,-2.367,27.501],[3.701,-2.6,27.749],[3.888,-2.476,27.63],[4.059,-2.6,27.962],[4.076,-2.544,27.862],[4.195,-2.384,27.665],[3.776,-2.267,27.255],[3.84,-2.147,27.141],[3.614,-2.089,26.954],[4.024,-2.267,27.396],[4.09,-2.147,27.283],[3.9,-2.017,27.033],[4.152,-2.017,27.175],[4.245,-2.306,27.581],[4.258,-2.478,27.854],[4.404,-2.6,28.175],[4.423,-2.403,27.833],[4.488,-2.306,27.73],[4.605,-2.476,28.07],[4.751,-2.6,28.406],[4.78,-2.544,28.312],[4.673,-2.384,27.965],[4.727,-2.306,27.883],[4.307,-2.202,27.479],[4.356,-2.11,27.398],[4.401,-2.017,27.323],[4.628,-2.06,27.506],[4.551,-2.202,27.629],[4.792,-2.202,27.783],[3.714,-2.599,30.31],[3.851,-2.527,30.438],[3.749,-2.433,30.57],[3.696,-2.349,30.677],[3.733,-2.291,30.75],[3.894,-2.356,30.684],[3.902,-2.441,30.572],[4.136,-2.6,30.35],[4.15,-2.517,30.487],[3.986,-2.321,30.738],[4.09,-2.431,30.607],[4.189,-2.346,30.734],[3.725,-2.22,30.831],[3.74,-2.118,30.939],[3.718,-2.012,31.038],[3.973,-2.216,30.858],[3.965,-2.133,30.945],[4.149,-2.245,30.85],[3.952,-1.996,31.076],[4.175,-2.027,31.076],[4.461,-2.6,30.401],[4.428,-2.514,30.538],[4.367,-2.43,30.65],[4.416,-2.345,30.772],[4.643,-2.519,30.573],[4.779,-2.6,30.469],[4.669,-2.433,30.707],[4.742,-2.356,30.829],[4.208,-2.132,30.978],[4.367,-2.238,30.892],[4.459,-2.154,31.002],[4.463,-2.074,31.084],[4.699,-2.268,30.927],[4.732,-2.195,31.019],[4.728,-2.118,31.102],[4.609,-2.006,31.181],[4.785,-1.96,31.269],[3.713,-1.851,26.769],[3.769,-1.687,26.664],[3.942,-1.917,26.957],[3.981,-1.818,26.887],[4.195,-1.917,27.1],[4.039,-1.652,26.783],[3.808,-1.557,26.591],[3.85,-1.398,26.511],[4.093,-1.465,26.685],[4.133,-1.309,26.614],[4.235,-1.818,27.032],[4.446,-1.917,27.248],[4.487,-1.816,27.179],[4.288,-1.669,26.939],[4.71,-1.88,27.374],[4.542,-1.668,27.088],[4.761,-1.753,27.293],[4.337,-1.514,26.855],[4.374,-1.38,26.792],[4.591,-1.517,27.007],[4.63,-1.379,26.942],[3.746,-1.905,31.133],[3.742,-1.661,31.315],[3.753,-1.787,31.227],[3.937,-1.832,31.21],[4.122,-1.905,31.176],[3.921,-1.705,31.302],[4.07,-1.785,31.263],[4.103,-1.644,31.367],[3.734,-1.504,31.412],[3.699,-1.376,31.478],[3.761,-1.307,31.518],[3.915,-1.591,31.376],[3.943,-1.467,31.453],[4.106,-1.48,31.468],[3.911,-1.376,31.499],[3.944,-1.308,31.537],[4.08,-1.376,31.521],[4.12,-1.307,31.561],[4.328,-1.937,31.184],[4.454,-1.892,31.246],[4.211,-1.777,31.291],[4.381,-1.74,31.349],[4.592,-1.866,31.3],[4.734,-1.862,31.338],[4.557,-1.711,31.41],[4.696,-1.749,31.417],[4.269,-1.592,31.43],[4.494,-1.604,31.467],[4.438,-1.493,31.523],[4.247,-1.42,31.526],[4.376,-1.384,31.57],[4.379,-1.307,31.61],[4.72,-1.605,31.524],[4.651,-1.475,31.585],[4.585,-1.31,31.659],[4.794,-1.311,31.717],[3.15,-1.135,26.022],[3.344,-1.299,26.196],[3.38,-1.109,26.121],[3.166,-0.946,25.952],[3.176,-0.787,25.905],[3.411,-0.915,26.058],[3.429,-0.77,26.021],[3.184,-0.646,25.87],[3.192,-0.476,25.837],[3.445,-0.621,25.989],[3.461,-0.413,25.956],[3.196,-0.324,25.817],[3.199,-0.166,25.804],[3.47,-0.205,25.936],[3.633,-1.187,26.284],[3.893,-1.209,26.43],[3.655,-1.068,26.241],[4.164,-1.164,26.557],[3.932,-1.006,26.359],[4.192,-1.022,26.508],[3.674,-0.949,26.203],[3.695,-0.801,26.163],[3.959,-0.821,26.308],[3.978,-0.667,26.272],[4.408,-1.24,26.733],[4.446,-1.06,26.668],[4.666,-1.233,26.882],[4.692,-1.116,26.84],[4.715,-0.997,26.801],[4.22,-0.844,26.457],[4.475,-0.888,26.617],[4.242,-0.67,26.417],[4.745,-0.818,26.752],[4.503,-0.687,26.569],[3.712,-0.647,26.129],[3.73,-0.445,26.095],[3.996,-0.466,26.238],[3.739,-0.26,26.076],[3.743,-0.134,26.069],[4.007,-0.279,26.218],[4.012,-0.126,26.209],[4.013,-0,26.207],[4.261,-0.47,26.383],[4.522,-0.495,26.536],[4.767,-0.642,26.714],[4.783,-0.488,26.689],[4.272,-0.283,26.363],[4.278,-0.125,26.354],[4.534,-0.311,26.515],[4.797,-0.288,26.666],[4.541,-0.127,26.503],[-0.3,0.073,0.801],[-0.3,0.222,0.808],[-0.001,0.421,0.829],[-0.3,0.639,0.869],[-0.3,0.804,0.91],[-0.3,0.959,0.957],[-0.3,1.13,1.021],[2,0.085,0.801],[2.001,0.264,0.811],[2.001,0.475,0.838],[2.001,0.679,0.878],[2,0.853,0.924],[2.001,1.033,0.983],[2.001,1.224,1.061],[-0.001,1.335,1.113],[-0.3,1.51,1.208],[-0.3,1.619,1.275],[-0.3,1.728,1.348],[-0.3,1.883,1.465],[-0.3,1.618,6.326],[-0.3,1.308,6.5],[-0.3,1.49,6.404],[-0.3,1.756,6.232],[-0.3,1.874,6.143],[1,1.596,6.341],[1,1.308,6.5],[1,1.458,6.423],[1,1.723,6.257],[1,1.863,6.152],[-0.3,2.028,1.588],[-0.3,2.154,1.712],[-0.001,2.275,1.844],[-0.3,2.389,1.985],[-0.001,2.51,2.156],[-0.3,2.6,2.303],[-0.3,1.986,6.049],[-0.3,2.106,5.937],[-0.001,2.251,5.784],[-0.3,2.379,5.627],[-0.3,2.6,5.297],[-0.3,2.486,5.48],[-0.3,2.564,5.358],[1,1.966,6.067],[1,2.101,5.943],[1.114,2.202,5.839],[1,2.336,5.683],[1,2.6,5.297],[1,2.444,5.541],[1,2.542,5.393],[2,1.39,1.141],[2.001,1.585,1.252],[2,1.747,1.361],[2.001,1.893,1.472],[1.306,1.589,6.343],[1.211,1.309,6.498],[1.353,1.421,6.438],[1.564,1.31,6.488],[1.755,1.475,6.39],[1.316,1.751,6.233],[1.316,1.89,6.127],[1.624,1.64,6.297],[1.617,1.81,6.177],[1.949,1.584,6.312],[2.248,1.602,6.273],[1.957,1.309,6.463],[2.184,1.432,6.38],[2.373,1.308,6.424],[2.036,1.681,6.241],[1.824,1.793,6.179],[2.088,1.945,6.035],[2.366,1.717,6.184],[2.123,1.832,6.124],[2.001,2.068,1.626],[2.001,2.223,1.786],[2,2.345,1.929],[2.001,2.456,2.077],[2,2.536,2.197],[2,2.6,2.303],[2,2.6,3.8],[2.25,2.6,3.771],[1.203,2.045,5.995],[1.472,2.055,5.978],[1.719,1.952,6.058],[1.508,2.183,5.848],[1.282,2.286,5.74],[1.332,2.395,5.603],[1.437,2.601,5.287],[1.276,2.488,5.474],[1.304,2.553,5.372],[1.594,2.292,5.721],[1.588,2.387,5.603],[1.766,2.6,5.272],[1.58,2.492,5.455],[1.672,2.535,5.386],[1.903,2.068,5.939],[1.951,2.202,5.801],[2.279,2.038,5.934],[2.198,2.192,5.787],[2.388,2.26,5.69],[1.859,2.332,5.657],[1.884,2.435,5.52],[1.961,2.536,5.362],[2.182,2.325,5.636],[2.298,2.391,5.54],[2.168,2.6,5.236],[2.157,2.508,5.388],[2.344,2.534,5.327],[2.469,1.4,6.365],[2.678,1.403,6.337],[2.46,1.537,6.289],[2.893,1.308,6.353],[2.886,1.403,6.306],[2.785,1.526,6.252],[2.684,1.308,6.384],[2.431,1.889,6.045],[2.642,1.81,6.08],[2.738,1.652,6.18],[2.94,1.867,5.991],[3.102,1.308,6.319],[3.092,1.421,6.263],[3.298,1.423,6.224],[3.189,1.577,6.154],[3.309,1.308,6.281],[3.551,1.457,6.155],[3.01,1.736,6.079],[3.263,1.726,6.041],[3.478,1.639,6.057],[3.368,1.862,5.916],[3.562,1.802,5.923],[2.562,2.6,3.725],[2.893,2.6,3.665],[3.22,2.6,3.593],[3.484,2.6,3.527],[2.622,1.992,5.933],[2.508,2.139,5.807],[2.698,2.189,5.728],[2.923,1.969,5.907],[2.924,2.062,5.822],[2.994,2.173,5.698],[2.878,2.259,5.622],[2.577,2.307,5.61],[2.669,2.356,5.536],[2.614,2.6,5.179],[2.47,2.457,5.427],[2.866,2.423,5.416],[2.764,2.519,5.293],[3.23,1.953,5.866],[3.208,2.084,5.75],[3.184,2.209,5.624],[3.42,2.008,5.779],[3.396,2.132,5.663],[3.368,2.257,5.532],[3.587,2.154,5.598],[3.061,2.326,5.511],[3.217,2.37,5.423],[3.013,2.6,5.112],[3.104,2.535,5.206],[3.128,2.448,5.332],[3.536,2.357,5.372],[3.4,2.601,5.033],[3.478,2.463,5.241],[3.46,2.534,5.134],[4.702,1.6,3.113],[3.632,1.308,6.216],[3.801,1.557,6.039],[4.048,1.308,6.117],[3.996,1.413,6.075],[3.769,1.708,5.945],[3.848,1.848,5.82],[4.167,1.684,5.862],[4.155,1.825,5.759],[4.119,1.947,5.667],[4.436,1.308,6.011],[4.21,1.489,5.976],[4.438,1.587,5.851],[4.523,1.424,5.923],[4.741,1.308,5.917],[4.723,1.423,5.862],[4.568,1.727,5.714],[4.537,1.845,5.632],[4.623,1.911,5.548],[3.707,2.6,3.465],[4.027,2.6,3.365],[4.344,2.6,3.254],[4.598,2.6,3.156],[3.698,1.96,5.761],[3.607,2.066,5.683],[3.805,2.061,5.642],[3.69,2.24,5.48],[3.898,2.167,5.51],[4.104,2.064,5.562],[4.139,2.261,5.339],[3.85,2.399,5.242],[3.859,2.298,5.37],[3.776,2.519,5.081],[4.101,2.376,5.203],[3.912,2.6,4.91],[4.063,2.479,5.067],[4.414,1.968,5.562],[4.481,2.085,5.431],[4.288,2.163,5.407],[4.711,2.016,5.425],[4.544,2.19,5.299],[4.612,2.272,5.181],[4.746,2.153,5.274],[4.321,2.29,5.251],[4.273,2.421,5.092],[4.295,2.522,4.932],[4.376,2.6,4.773],[4.566,2.401,5.029],[4.605,2.506,4.856],[4.557,2.6,4.713],[-0.001,0.047,25.8],[-0.3,0.234,25.809],[-0.3,0.367,25.822],[-0.3,0.547,25.85],[-0.3,0.674,25.877],[-0.001,0.866,25.928],[-0.3,1.031,25.983],[-0.3,1.18,26.042],[-0.3,1.3,26.096],[-0.3,1.426,26.161],[-0.3,1.582,26.251],[-0.3,1.726,26.346],[-0.3,1.874,26.457],[-0.3,1.308,31.5],[-0.3,1.437,31.434],[-0.3,1.591,31.343],[-0.3,1.724,31.255],[-0.3,1.835,31.174],[-0.3,1.993,26.558],[-0.3,2.099,26.657],[-0.001,2.248,26.813],[-0.3,2.382,26.976],[-0.3,2.479,27.11],[-0.3,2.558,27.232],[-0.3,2.6,27.303],[-0.3,1.955,31.076],[-0.3,2.076,30.966],[-0.002,2.217,30.823],[-0.3,2.351,30.664],[-0.3,2.422,30.571],[-0.001,2.522,30.425],[-0.3,2.6,30.297],[3.2,0.031,25.799],[3.199,0.177,25.805],[3.474,0.004,25.93],[3.471,0.157,25.934],[3.466,0.313,25.945],[3.196,0.326,25.817],[3.191,0.5,25.841],[3.184,0.645,25.87],[3.457,0.468,25.964],[3.444,0.627,25.99],[3.176,0.801,25.908],[3.164,0.967,25.959],[3.429,0.774,26.022],[3.409,0.927,26.062],[3.15,1.135,26.022],[3.137,1.272,26.083],[3.378,1.119,26.124],[3.744,0.026,26.066],[3.742,0.156,26.07],[3.737,0.31,26.08],[4.012,0.128,26.209],[4.005,0.312,26.22],[3.726,0.488,26.102],[3.851,0.619,26.193],[3.996,0.466,26.239],[4.279,0,26.351],[4.277,0.156,26.354],[4.542,0.07,26.501],[4.645,0.297,26.577],[4.27,0.34,26.368],[4.261,0.466,26.383],[4.248,0.62,26.407],[4.524,0.465,26.532],[4.785,0.464,26.685],[4.647,0.645,26.643],[3.69,0.84,26.172],[3.968,0.75,26.29],[3.952,0.871,26.321],[3.659,1.045,26.233],[3.637,1.164,26.276],[3.614,1.28,26.321],[3.879,1.276,26.458],[3.929,1.019,26.363],[4.197,0.991,26.498],[3.902,1.164,26.414],[4.169,1.143,26.549],[4.223,0.824,26.452],[4.485,0.819,26.599],[4.748,0.794,26.746],[4.72,0.974,26.794],[4.457,0.998,26.649],[4.425,1.165,26.704],[4.683,1.162,26.855],[3.124,1.387,26.139],[3.108,1.515,26.21],[3.274,1.586,26.337],[3.342,1.305,26.198],[3.483,1.449,26.35],[3.532,1.607,26.482],[3.088,1.655,26.297],[3.224,1.757,26.44],[3.063,1.814,26.41],[3.041,1.932,26.505],[3.168,1.919,26.553],[3.48,1.775,26.582],[3.597,1.945,26.795],[3.398,1.308,31.5],[3.432,1.385,31.462],[3.554,1.308,31.505],[3.441,1.483,31.409],[3.444,1.64,31.314],[3.431,1.765,31.227],[3.334,1.921,31.105],[3.494,1.889,31.133],[2.981,2.21,26.77],[2.953,2.316,26.892],[2.92,2.427,27.035],[2.882,2.535,27.194],[2.858,2.6,27.303],[3.017,2.06,26.617],[3.169,2.21,26.862],[3.371,2.062,26.795],[3.546,2.229,27.081],[3.233,2.341,27.066],[3.102,2.6,27.426],[3.161,2.459,27.206],[3.244,2.539,27.385],[3.469,2.366,27.226],[3.412,2.456,27.333],[3.345,2.6,27.554],[3.4,2.064,30.978],[3.51,1.986,31.051],[3.334,2.196,30.846],[3.477,2.174,30.869],[3.595,2.118,30.931],[3.334,2.334,30.685],[3.334,2.428,30.563],[3.477,2.279,30.753],[3.533,2.384,30.625],[3.334,2.6,30.298],[3.387,2.532,30.409],[3.443,2.6,30.298],[3.562,2.5,30.463],[3.838,1.449,26.535],[3.795,1.602,26.615],[4.133,1.307,26.613],[4.092,1.471,26.688],[4.06,1.58,26.744],[3.761,1.71,26.679],[3.724,1.818,26.748],[4.025,1.692,26.808],[3.982,1.815,26.886],[3.942,1.917,26.957],[4.387,1.328,26.769],[4.35,1.47,26.834],[4.317,1.58,26.89],[4.637,1.352,26.93],[4.591,1.518,27.008],[4.281,1.691,26.952],[4.244,1.795,27.017],[4.203,1.9,27.088],[4.489,1.813,27.177],[4.446,1.917,27.248],[4.541,1.671,27.09],[4.793,1.668,27.242],[4.736,1.818,27.333],[4.694,1.917,27.4],[3.645,1.376,31.475],[3.728,1.308,31.515],[3.861,1.382,31.49],[3.645,1.511,31.402],[3.813,1.525,31.406],[3.902,1.308,31.532],[4.075,1.31,31.555],[4.14,1.434,31.499],[3.913,1.466,31.45],[3.962,1.583,31.388],[4.093,1.562,31.418],[3.652,1.686,31.292],[3.835,1.654,31.328],[3.836,1.785,31.235],[3.617,1.809,31.201],[3.758,1.907,31.133],[4.028,1.699,31.319],[4.006,1.824,31.225],[4.12,1.906,31.175],[4.285,1.308,31.591],[4.404,1.411,31.562],[4.272,1.508,31.481],[4.458,1.511,31.517],[4.543,1.308,31.647],[4.605,1.427,31.601],[4.754,1.31,31.705],[4.646,1.599,31.508],[4.261,1.647,31.391],[4.219,1.778,31.291],[4.455,1.643,31.433],[4.253,1.928,31.178],[4.428,1.803,31.312],[4.431,1.94,31.201],[4.527,1.738,31.382],[4.689,1.709,31.444],[4.633,1.938,31.248],[4.674,1.832,31.347],[3.614,2.089,26.954],[3.839,2.148,27.142],[3.9,2.017,27.033],[4.151,2.018,27.176],[4.108,2.11,27.251],[4.06,2.202,27.334],[3.855,2.296,27.337],[3.808,2.416,27.486],[3.602,2.533,27.568],[3.726,2.6,27.766],[3.847,2.531,27.703],[4.182,2.403,27.686],[4.115,2.495,27.797],[4.06,2.6,27.96],[4.401,2.018,27.323],[4.356,2.11,27.398],[4.307,2.202,27.479],[4.648,2.017,27.474],[4.601,2.11,27.548],[4.551,2.202,27.629],[4.792,2.202,27.783],[4.245,2.306,27.581],[4.488,2.306,27.73],[4.407,2.426,27.859],[4.313,2.544,28.008],[4.292,2.6,28.106],[4.65,2.418,28.001],[4.727,2.306,27.883],[4.557,2.533,28.144],[4.658,2.6,28.344],[4.791,2.531,28.295],[3.77,1.998,31.055],[3.789,2.109,30.953],[3.685,2.224,30.824],[3.875,2.197,30.869],[3.959,1.951,31.115],[3.967,2.058,31.019],[4.098,2.023,31.07],[4.082,2.14,30.953],[4.131,2.244,30.847],[3.776,2.285,30.759],[3.795,2.373,30.655],[3.692,2.599,30.308],[3.758,2.449,30.547],[3.855,2.527,30.439],[4.017,2.364,30.688],[4.192,2.338,30.744],[4.045,2.6,30.339],[4.099,2.446,30.586],[4.164,2.526,30.474],[4.244,2.044,31.071],[4.355,2.064,31.073],[4.209,2.133,30.979],[4.402,2.153,30.992],[4.377,2.259,30.871],[4.576,2.056,31.126],[4.772,2.019,31.21],[4.625,2.157,31.036],[4.617,2.256,30.923],[4.389,2.373,30.731],[4.367,2.455,30.614],[4.361,2.6,30.384],[4.67,2.399,30.755],[4.537,2.515,30.555],[4.68,2.6,30.446],[4.842,-2.6,3.054],[5.136,-2.6,2.921],[5.362,-2.6,2.81],[5.344,-2.007,2.819],[5.594,-2.6,2.688],[5.891,-2.599,2.521],[5.963,-2.6,4.127],[5.816,-2.29,2.564],[5.613,-2.17,2.678],[4.843,-2.6,4.61],[4.913,-2.54,4.693],[5.083,-2.464,4.75],[4.822,-2.436,4.89],[5.257,-2.601,4.447],[5.311,-2.534,4.544],[5.361,-2.448,4.662],[5.13,-2.371,4.867],[5.369,-2.281,4.891],[4.828,-2.21,5.182],[4.867,-2.079,5.311],[5.147,-2.245,5.024],[5.132,-2.132,5.158],[5.399,-2.153,5.031],[5.162,-2.044,5.237],[5.109,-1.95,5.347],[5.504,-2.509,4.505],[5.655,-2.6,4.273],[5.408,-2.356,4.775],[5.66,-2.39,4.62],[5.611,-2.311,4.75],[5.803,-2.535,4.324],[5.788,-2.455,4.462],[5.945,-2.359,4.532],[5.658,-2.21,4.856],[5.431,-2.019,5.158],[5.607,-2.102,5],[5.905,-2.256,4.688],[5.935,-2.164,4.785],[5.744,-1.99,5.054],[4.975,-1.776,2.995],[4.812,-1.933,5.468],[4.956,-1.82,5.514],[5.388,-1.929,5.259],[5.227,-1.827,5.41],[5.178,-1.685,5.538],[5.096,-1.555,5.655],[4.923,-1.423,5.796],[5.044,-1.308,5.817],[5.223,-1.48,5.658],[5.339,-1.309,5.709],[5.663,-1.903,5.171],[5.418,-1.83,5.333],[5.45,-1.708,5.416],[5.632,-1.747,5.314],[5.916,-1.769,5.173],[5.547,-1.562,5.48],[5.519,-1.403,5.588],[5.536,-1.308,5.633],[5.944,-1.598,5.288],[5.71,-1.423,5.499],[5.732,-1.308,5.553],[5.903,-1.424,5.416],[5.926,-1.308,5.47],[6.11,-2.455,2.388],[6.167,-2.6,2.352],[6.375,-2.6,2.216],[6.581,-2.273,1.206],[6.546,-2.174,1.065],[6.497,-2.049,0.903],[6.643,-2.6,1.751],[6.635,-2.505,1.576],[6.615,-2.402,1.402],[6.894,-1.959,1.01],[6.846,-2.078,1.106],[7.025,-2.199,1.335],[6.052,-2.474,4.305],[6.117,-2.368,4.435],[6.18,-2.251,4.561],[6.01,-2.047,4.878],[6.246,-2.111,4.694],[6.3,-1.982,4.802],[6.446,-1.936,0.765],[6.382,-1.807,0.618],[6.316,-1.684,0.486],[6.268,-1.6,0.401],[6.304,-1.479,0.338],[6.937,-1.842,0.924],[6.979,-1.712,0.839],[7.016,-1.587,0.765],[7.057,-1.43,0.684],[6.051,-1.91,4.991],[6.289,-1.83,4.947],[6.208,-1.712,5.082],[6.399,-1.698,4.999],[6.246,-1.579,5.16],[6.17,-1.433,5.291],[6.217,-1.308,5.339],[6.442,-1.547,5.087],[6.512,-1.444,5.117],[6.5,-1.31,5.202],[6.352,-1.295,0.254],[6.394,-1.102,0.181],[6.428,-0.916,0.124],[6.457,-0.71,0.073],[7.091,-1.281,0.616],[7.121,-1.126,0.555],[7.15,-0.954,0.498],[7.171,-0.794,0.455],[6.476,-0.532,0.041],[6.488,-0.38,0.021],[6.496,-0.195,0.005],[6.5,-0.005,-0],[7.19,-0.628,0.418],[7.417,-2.416,1.823],[7.481,-2.304,1.696],[7.577,-2.524,2.079],[7.682,-2.419,1.961],[7.773,-2.327,1.874],[7.392,-2.535,3.532],[7.45,-2.449,3.647],[7.5,-2.6,2.181],[7.501,-2.6,3.357],[7.583,-2.517,3.466],[7.522,-2.326,3.791],[7.707,-2.395,3.6],[7.626,-1.99,1.406],[7.574,-2.226,3.895],[7.622,-2.124,3.992],[7.672,-2.007,4.09],[7.873,-2.228,1.794],[7.99,-2.111,1.715],[8.145,-1.956,1.634],[7.862,-2.239,3.735],[7.973,-2.127,3.811],[8.085,-2.016,3.875],[7.678,-1.85,1.302],[7.718,-1.728,1.221],[7.71,-1.908,4.167],[8.297,-1.804,1.572],[8.192,-1.909,3.925],[8.313,-1.788,3.97],[7.808,-1.399,1.04],[7.766,-1.745,4.28],[7.821,-1.557,4.39],[8.445,-1.656,1.529],[8.441,-1.659,4.007],[8.5,-1.6,1.517],[8.5,-1.556,1.486],[8.5,-1.476,1.434],[8.501,-1.337,1.352],[8.5,-1.599,4.021],[8.5,-1.418,4.139],[8.5,-1.308,4.202],[7.84,-1.257,0.978],[7.868,-1.112,0.922],[7.899,-0.919,0.86],[7.918,-0.771,0.821],[7.608,-0.467,0.595],[7.935,-0.615,0.788],[7.952,-0.344,0.748],[7.961,-0.184,0.736],[7.963,-0.052,0.732],[8.5,-1.192,1.276],[8.501,-1.046,1.211],[8.5,-0.863,1.142],[8.501,-0.686,1.089],[8.501,-0.482,1.044],[8.501,-0.271,1.014],[8.5,-0.071,1.001],[5.035,-2.516,28.432],[4.879,-2.426,28.166],[4.964,-2.306,28.04],[5.281,-2.495,28.57],[5.173,-2.6,28.7],[5.128,-2.403,28.301],[5.198,-2.306,28.201],[5.357,-2.403,28.465],[5.03,-2.202,27.941],[4.862,-2.075,27.675],[5.266,-2.202,28.104],[5.112,-2.059,27.82],[5.332,-2.089,28.009],[5.42,-2.6,28.885],[5.472,-2.531,28.781],[5.637,-2.6,29.053],[5.693,-2.532,28.951],[5.429,-2.306,28.366],[5.574,-2.415,28.646],[5.657,-2.306,28.535],[5.911,-2.532,29.125],[5.851,-2.6,29.224],[5.796,-2.417,28.82],[5.883,-2.306,28.708],[5.499,-2.202,28.27],[5.403,-1.955,27.909],[5.567,-2.089,28.177],[5.618,-1.996,28.107],[5.729,-2.202,28.44],[5.956,-2.202,28.615],[5.786,-2.11,28.364],[5.839,-2.017,28.294],[4.833,-2.477,30.682],[4.956,-2.533,30.626],[5.093,-2.6,30.552],[5.058,-2.466,30.761],[4.923,-2.418,30.792],[4.998,-2.353,30.905],[5.285,-2.526,30.74],[5.357,-2.473,30.85],[5.206,-2.4,30.907],[5.157,-2.277,31.05],[5.388,-2.37,31.011],[5.356,-2.291,31.102],[4.965,-2.247,31.025],[4.964,-2.145,31.139],[4.881,-2.05,31.211],[4.924,-1.968,31.302],[5.093,-2.027,31.301],[5.143,-2.152,31.191],[5.313,-2.19,31.209],[5.128,-1.952,31.384],[5.292,-2.073,31.326],[5.422,-2.6,30.66],[5.525,-2.448,30.95],[5.561,-2.52,30.852],[5.531,-2.28,31.186],[5.594,-2.388,31.068],[5.726,-2.6,30.777],[5.742,-2.51,30.944],[5.994,-2.6,30.897],[5.835,-2.42,31.127],[5.729,-2.317,31.223],[5.937,-2.322,31.317],[5.502,-2.181,31.293],[5.692,-2.197,31.36],[5.538,-2.081,31.417],[5.42,-1.97,31.479],[5.652,-2,31.552],[5.937,-2.199,31.475],[5.81,-2.08,31.544],[5.901,-2,31.676],[4.941,-1.915,27.555],[4.801,-1.645,27.23],[5.001,-1.772,27.462],[5.041,-1.667,27.401],[5.278,-1.689,27.575],[5.211,-1.854,27.675],[4.845,-1.51,27.159],[5.079,-1.558,27.342],[4.894,-1.34,27.08],[5.326,-1.554,27.503],[5.12,-1.425,27.278],[5.37,-1.419,27.439],[5.676,-1.88,28.027],[5.484,-1.778,27.793],[5.891,-1.917,28.225],[5.939,-1.818,28.162],[5.75,-1.712,27.925],[5.997,-1.684,28.085],[5.401,-1.307,27.392],[5.614,-1.419,27.608],[5.56,-1.582,27.684],[5.807,-1.561,27.846],[5.854,-1.425,27.783],[4.949,-1.889,31.38],[4.848,-1.729,31.475],[5.054,-1.706,31.557],[5.103,-1.813,31.494],[5.253,-1.93,31.45],[5.357,-1.845,31.563],[5.277,-1.716,31.635],[4.85,-1.573,31.583],[4.872,-1.482,31.646],[5.032,-1.617,31.613],[5.089,-1.541,31.683],[5.016,-1.436,31.722],[5.026,-1.309,31.794],[5.22,-1.607,31.689],[5.252,-1.514,31.764],[5.369,-1.49,31.828],[5.247,-1.311,31.88],[5.612,-1.903,31.624],[5.503,-1.773,31.687],[5.64,-1.69,31.814],[5.827,-1.91,31.725],[5.743,-1.801,31.777],[5.986,-1.896,31.825],[5.767,-1.638,31.92],[5.939,-1.781,31.9],[5.904,-1.646,31.988],[5.432,-1.622,31.768],[5.561,-1.582,31.855],[5.655,-1.511,31.949],[5.433,-1.42,31.9],[5.407,-1.308,31.95],[5.59,-1.403,31.984],[5.603,-1.307,32.044],[5.861,-1.555,32.03],[5.919,-1.475,32.118],[5.754,-1.419,32.06],[5.824,-1.308,32.163],[6.063,-2.6,29.398],[6.124,-2.534,29.305],[6.016,-2.417,28.995],[6.105,-2.306,28.885],[6.233,-2.418,29.175],[6.323,-2.546,29.501],[6.404,-2.6,29.695],[6.559,-2.521,29.655],[6.44,-2.427,29.366],[6.324,-2.306,29.066],[6.54,-2.306,29.251],[6.18,-2.202,28.793],[6.015,-2.11,28.54],[6.069,-2.017,28.471],[6.295,-2.017,28.651],[6.24,-2.11,28.719],[6.401,-2.202,28.975],[6.475,-2.089,28.887],[6.553,-1.957,28.794],[6.671,-2.403,29.53],[6.753,-2.306,29.439],[6.912,-2.367,29.686],[6.978,-2.286,29.614],[6.618,-2.202,29.161],[6.833,-2.202,29.351],[6.681,-2.11,29.089],[6.738,-2.017,29.023],[6.896,-2.11,29.28],[7.042,-2.205,29.546],[6.955,-2.017,29.215],[7.122,-2.089,29.46],[6.01,-2.517,31.055],[6.27,-2.599,31.037],[6.067,-2.43,31.225],[6.114,-2.338,31.388],[6.322,-2.52,31.215],[6.383,-2.45,31.368],[6.592,-2.6,31.222],[6.578,-2.527,31.354],[6.311,-2.361,31.466],[6.418,-2.338,31.565],[6.553,-2.425,31.515],[6.592,-2.393,31.593],[6.186,-2.244,31.554],[6.075,-2.111,31.654],[6.239,-2.089,31.774],[6.168,-1.987,31.843],[6.423,-2.263,31.674],[6.305,-2.171,31.717],[6.585,-2.239,31.814],[6.576,-2.132,31.946],[6.356,-2.023,31.924],[6.53,-2.044,32.018],[6.679,-2.6,29.942],[6.877,-2.6,30.133],[6.891,-2.485,29.889],[6.732,-2.477,31.545],[6.803,-2.6,31.358],[6.823,-2.533,31.504],[6.615,-2.332,31.701],[6.851,-2.41,31.745],[6.79,-2.324,31.838],[7.02,-2.55,30.154],[7.073,-2.6,30.324],[6.96,-2.482,31.699],[7.054,-2.599,31.538],[7.093,-2.533,31.704],[7.178,-2.373,29.949],[7.128,-2.452,31.889],[6.965,-2.338,31.952],[6.806,-2.239,31.976],[6.858,-2.154,32.132],[6.698,-2.057,32.129],[6.689,-1.979,32.211],[6.856,-2.089,32.215],[7.017,-2.252,32.126],[7.015,-2.116,32.316],[7.184,-2.174,32.389],[6.919,-1.988,32.39],[7.154,-2.077,32.495],[7.083,-1.986,32.543],[7.174,-1.963,32.66],[6.122,-1.917,28.402],[6.17,-1.819,28.341],[6.227,-1.691,28.268],[6.35,-1.917,28.584],[6.399,-1.819,28.522],[6.456,-1.694,28.453],[6.053,-1.538,28.011],[6.28,-1.558,28.201],[6.115,-1.353,27.929],[6.52,-1.535,28.373],[6.346,-1.37,28.116],[6.584,-1.351,28.295],[6.625,-1.818,28.708],[6.795,-1.917,28.958],[6.847,-1.819,28.899],[6.693,-1.671,28.627],[7.013,-1.917,29.151],[7.065,-1.819,29.092],[6.907,-1.691,28.829],[7.127,-1.691,29.024],[6.865,-1.533,28.658],[6.813,-1.352,28.485],[7.2,-1.522,28.943],[7.016,-1.419,28.704],[6.15,-1.843,31.971],[6.121,-1.74,32.042],[6.043,-1.639,32.076],[6.23,-1.642,32.193],[6.438,-1.936,32.071],[6.524,-1.881,32.189],[6.324,-1.782,32.14],[6.428,-1.665,32.315],[6.477,-1.768,32.261],[6.064,-1.582,32.132],[6.062,-1.474,32.206],[6.236,-1.53,32.282],[6.02,-1.31,32.282],[6.202,-1.422,32.333],[6.194,-1.309,32.397],[6.404,-1.547,32.39],[6.564,-1.559,32.506],[6.399,-1.41,32.484],[6.417,-1.307,32.562],[6.545,-1.398,32.607],[6.671,-1.89,32.292],[6.788,-1.87,32.408],[6.841,-1.794,32.531],[6.605,-1.781,32.348],[6.619,-1.684,32.445],[6.828,-1.711,32.6],[7.006,-1.898,32.572],[7.036,-1.803,32.703],[7.004,-1.686,32.791],[6.701,-1.503,32.664],[6.758,-1.625,32.615],[6.874,-1.568,32.77],[6.681,-1.404,32.721],[6.608,-1.307,32.72],[6.825,-1.444,32.822],[6.863,-1.393,32.897],[6.774,-1.308,32.87],[6.87,-1.308,32.964],[6.956,-1.535,32.878],[4.941,-1.146,27.006],[5.165,-1.263,27.21],[5.204,-1.094,27.15],[4.976,-0.97,26.95],[5.005,-0.79,26.903],[5.377,-0.942,27.197],[5.259,-0.793,27.066],[5.664,-1.243,27.536],[5.444,-1.136,27.328],[5.711,-1.046,27.47],[5.903,-1.259,27.715],[5.951,-1.064,27.649],[5.517,-0.749,27.222],[5.745,-0.87,27.421],[5.98,-0.921,27.609],[5.771,-0.699,27.383],[5.03,-0.6,26.864],[5.048,-0.392,26.835],[5.285,-0.589,27.024],[5.303,-0.395,26.998],[5.055,-0.26,26.823],[4.803,-0.052,26.655],[5.061,-0.1,26.814],[5.312,-0.231,26.984],[5.316,-0.074,26.977],[5.541,-0.546,27.185],[5.557,-0.363,27.162],[5.79,-0.547,27.357],[5.804,-0.393,27.337],[5.567,-0.152,27.147],[5.813,-0.236,27.323],[5.818,-0.104,27.317],[6.167,-1.165,27.86],[6.211,-0.976,27.802],[6.403,-1.168,28.043],[6.439,-1.019,27.998],[6.011,-0.742,27.567],[6.243,-0.8,27.759],[6.266,-0.65,27.729],[6.464,-0.899,27.965],[6.487,-0.771,27.936],[6.63,-1.194,28.238],[6.855,-1.212,28.434],[6.669,-1.038,28.189],[6.894,-1.065,28.388],[7.067,-1.262,28.645],[7.12,-1.072,28.584],[6.709,-0.852,28.141],[6.936,-0.874,28.338],[7.155,-0.921,28.545],[6.971,-0.67,28.296],[7.178,-0.802,28.518],[6.037,-0.539,27.531],[6.05,-0.388,27.512],[6.287,-0.462,27.7],[6.509,-0.62,27.907],[6.529,-0.434,27.882],[6.058,-0.26,27.501],[6.064,-0.124,27.494],[6.299,-0.311,27.685],[6.305,-0.182,27.677],[6.543,-0.243,27.864],[6.309,-0.03,27.672],[6.549,-0.029,27.857],[6.745,-0.623,28.096],[6.766,-0.438,28.07],[6.997,-0.462,28.265],[6.779,-0.257,28.054],[6.786,-0.05,28.046],[7.013,-0.26,28.247],[7.019,-0.056,28.238],[7.319,-2.111,29.675],[7.205,-1.957,29.371],[7.415,-1.961,29.575],[7.237,-2.453,30.161],[7.289,-2.534,31.864],[7.429,-2.599,31.843],[7.263,-2.277,29.87],[7.491,-2.527,32.059],[7.382,-2.455,32.102],[7.213,-2.364,32.115],[7.226,-2.285,32.26],[7.428,-2.356,32.331],[7.601,-2.447,32.334],[7.72,-2.6,32.114],[7.672,-2.532,32.224],[7.241,-2.218,29.756],[7.493,-2.152,29.904],[7.595,-2.002,29.803],[7.34,-2.262,32.404],[7.271,-2.111,32.563],[8.112,-2.348,33.031],[8.213,-2.182,30.669],[8.319,-2.031,30.564],[8.038,-2.26,33.105],[7.957,-2.156,33.185],[7.882,-2.047,33.26],[7.279,-1.822,29.291],[7.344,-1.691,29.222],[7.506,-1.799,29.482],[7.688,-1.843,29.709],[7.588,-1.628,29.396],[7.774,-1.676,29.623],[7.412,-1.536,29.149],[7.268,-1.333,28.868],[7.481,-1.35,29.075],[7.646,-1.491,29.337],[7.696,-1.359,29.285],[7.832,-1.547,29.566],[7.887,-1.41,29.51],[7.709,-1.749,33.433],[7.639,-1.601,33.503],[7.564,-1.42,33.578],[7.574,-1.308,33.669],[7.671,-1.331,33.751],[7.765,-1.371,33.816],[7.8,-1.917,33.342],[8.371,-1.841,33.998],[8.233,-1.72,33.986],[7.947,-1.487,33.909],[8.087,-1.596,33.956],[8.004,-1.529,33.93],[7.86,-1.427,33.869],[8.17,-1.518,33.976],[8.254,-1.518,33.989],[8.359,-1.518,33.998],[8.601,-2.457,31.534],[8.406,-2.283,31.022],[8.556,-2.362,31.309],[8.544,-2.6,32.938],[8.51,-2.525,33.077],[8.481,-2.438,33.229],[8.456,-2.324,33.416],[8.976,-2.156,31.392],[8.445,-2.235,33.551],[8.441,-2.14,33.69],[8.443,-2.041,33.828],[9.114,-2.6,32.366],[9.202,-2.554,32.344],[9.308,-2.495,32.321],[9.444,-2.416,32.297],[9.574,-2.336,32.28],[9.088,-1.989,31.28],[9.478,-2.011,31.699],[9.553,-2.25,32.115],[9.588,-2.21,32.444],[9.524,-2.146,31.929],[9.597,-2.081,32.618],[9.6,-1.95,32.799],[8.414,-1.875,30.469],[8.482,-1.745,30.4],[8.455,-1.915,33.997],[8.579,-1.835,33.984],[8.69,-1.773,33.962],[8.844,-1.699,33.913],[8.964,-1.653,33.857],[8.547,-1.612,30.336],[8.622,-1.431,30.261],[8.494,-1.518,33.995],[8.608,-1.518,33.98],[8.741,-1.518,33.949],[8.859,-1.518,33.907],[9.186,-1.821,31.182],[9.248,-1.698,31.12],[9.424,-1.876,31.482],[9.363,-1.74,31.276],[9.595,-1.874,32.913],[9.572,-1.789,33.059],[9.427,-1.635,33.418],[9.533,-1.719,33.194],[9.481,-1.669,33.319],[9.293,-1.6,31.073],[9.21,-1.444,30.859],[9.087,-1.62,33.782],[9.184,-1.603,33.706],[9.257,-1.601,33.638],[9.323,-1.605,33.565],[9.383,-1.619,33.486],[9.505,-1.518,33.268],[9.544,-1.518,33.161],[9.573,-1.518,33.055],[9.442,-1.422,33.395],[7.311,-1.194,28.82],[7.345,-1.068,28.782],[7.525,-1.212,29.028],[7.744,-1.213,29.236],[7.567,-1.065,28.983],[7.784,-1.074,29.194],[7.376,-0.94,28.748],[7.41,-0.771,28.71],[7.613,-0.868,28.934],[7.648,-0.672,28.896],[7.951,-1.224,29.446],[8.006,-1.033,29.391],[7.831,-0.877,29.145],[8.052,-0.835,29.345],[7.868,-0.677,29.107],[7.772,-1.084,33.821],[7.891,-1.084,33.885],[7.208,-0.616,28.483],[7.438,-0.588,28.679],[7.229,-0.434,28.459],[7.455,-0.437,28.66],[7.671,-0.5,28.871],[7.687,-0.341,28.855],[7.243,-0.261,28.443],[7.466,-0.311,28.648],[7.473,-0.18,28.64],[7.249,-0.081,28.436],[7.696,-0.19,28.845],[7.89,-0.519,29.084],[8.087,-0.641,29.31],[7.907,-0.365,29.067],[8.11,-0.468,29.287],[7.917,-0.21,29.057],[7.922,-0.054,29.051],[8.127,-0.279,29.27],[8.398,-0.299,29.545],[8.221,-0.112,29.349],[8.687,-1.246,30.195],[8.736,-1.08,30.146],[8.689,-0.662,29.92],[8.808,-0.822,30.097],[8.904,-0.96,30.253],[9.11,-1.274,30.637],[9.007,-1.11,30.432],[9.137,-0.779,30.694],[9.24,-0.779,30.933],[9.333,-0.779,31.185],[9.41,-0.779,31.431],[9.474,-0.779,31.68],[9.517,-0.779,31.888],[9.545,-0.779,32.059],[9.568,-0.779,32.233],[9.588,-0.779,32.445],[8.562,-0.5,29.748],[6.497,0.164,0.004],[6.489,0.35,0.017],[6.476,0.532,0.041],[7.195,0.568,0.408],[6.457,0.705,0.072],[6.436,0.865,0.11],[6.413,1.003,0.149],[6.374,1.201,0.217],[7.18,0.721,0.437],[7.155,0.921,0.488],[7.12,1.135,0.558],[4.975,1.776,2.995],[4.942,1.308,5.851],[4.926,1.403,5.806],[4.807,1.542,5.764],[5.141,1.309,5.782],[5.122,1.422,5.727],[5.102,1.528,5.671],[4.875,1.671,5.655],[5.069,1.682,5.579],[4.84,1.825,5.55],[4.929,1.945,5.417],[5.342,1.698,5.467],[5.117,1.82,5.456],[5.198,1.93,5.333],[5.445,1.309,5.669],[5.414,1.422,5.619],[5.416,1.547,5.543],[5.832,1.308,5.512],[5.801,1.424,5.461],[5.779,1.556,5.388],[5.649,1.685,5.353],[5.484,1.863,5.28],[5.942,1.685,5.227],[5.867,1.818,5.156],[5.331,2,2.826],[4.842,2.6,3.054],[5.136,2.6,2.921],[5.561,2.14,2.706],[5.717,2.232,2.62],[5.426,2.6,2.777],[5.938,2.359,2.493],[5.728,2.599,2.615],[5.791,2.6,4.21],[5.962,2.6,4.126],[4.959,2.083,5.273],[4.915,2.211,5.149],[5.298,2.05,5.18],[5.169,2.185,5.086],[4.877,2.311,5.042],[4.969,2.394,4.897],[4.839,2.504,4.779],[5.005,2.541,4.654],[4.979,2.601,4.558],[5.208,2.279,4.959],[5.33,2.38,4.776],[5.171,2.467,4.711],[5.327,2.508,4.582],[5.269,2.6,4.443],[5.518,2.098,5.041],[5.565,1.968,5.152],[5.461,2.241,4.904],[5.829,1.971,5.037],[5.788,2.101,4.922],[5.752,2.211,4.814],[5.604,2.327,4.733],[5.539,2.45,4.584],[5.585,2.54,4.416],[5.552,2.6,4.319],[5.8,2.413,4.523],[5.929,2.302,4.618],[5.854,2.511,4.341],[6.29,1.529,0.363],[6.268,1.6,0.401],[6.328,1.391,0.296],[6.299,1.654,0.456],[6.348,1.743,0.548],[6.411,1.864,0.681],[7.079,1.336,0.64],[7.048,1.468,0.702],[7.006,1.624,0.786],[7.176,1.759,0.975],[6.119,1.309,5.384],[6.09,1.445,5.32],[6.148,1.56,5.221],[6.355,1.308,5.273],[6.385,1.426,5.192],[6.433,1.58,5.068],[6.214,1.694,5.094],[6.135,1.932,4.929],[6.17,1.834,5.001],[6.381,1.757,4.963],[6.325,1.916,4.852],[6.465,1.979,0.816],[6.522,2.11,0.981],[6.559,2.209,1.114],[6.592,2.309,1.258],[6.024,2.599,2.442],[6.223,2.518,2.316],[6.019,2.522,4.24],[6.373,2.599,2.219],[6.826,2.123,1.146],[6.616,2.401,1.401],[6.634,2.503,1.57],[6.643,2.6,1.752],[6.09,2.051,4.835],[6.275,2.043,4.752],[6.036,2.177,4.722],[6.226,2.154,4.654],[6.088,2.417,4.378],[6.166,2.279,4.533],[7.792,0.399,0.674],[7.962,0.141,0.733],[7.938,0.571,0.78],[7.923,0.726,0.811],[7.898,0.926,0.862],[7.866,1.12,0.925],[8.501,0.108,1.002],[8.5,0.31,1.018],[8.501,0.484,1.044],[8.501,0.69,1.09],[8.501,0.875,1.146],[8.501,1.051,1.213],[8.501,1.241,1.301],[7.786,1.491,1.086],[7.491,1.86,1.217],[7.711,1.904,4.17],[7.828,1.311,1.001],[8.185,1.916,1.615],[8.296,1.804,1.572],[8.396,1.705,3.995],[8.207,1.895,3.93],[7.769,1.737,4.285],[7.296,1.996,1.247],[7.575,2.11,1.507],[7.665,2.023,4.078],[7.625,2.117,3.998],[7.577,2.221,3.901],[7.495,2.276,1.666],[7.435,2.386,1.787],[7.737,2.364,1.907],[7.643,2.457,2.002],[7.563,2.538,2.097],[7.45,2.449,3.647],[7.5,2.6,3.356],[7.516,2.337,3.779],[7.718,2.383,3.612],[7.5,2.6,2.181],[7.622,2.479,3.511],[7.556,2.545,3.432],[8.052,2.049,1.68],[7.92,2.18,1.76],[7.836,2.264,1.822],[8.031,2.07,3.845],[7.926,2.174,3.781],[7.832,2.268,3.712],[8.501,1.427,1.404],[8.5,1.557,1.487],[8.5,1.6,1.517],[8.5,1.308,4.202],[8.501,1.436,4.128],[8.5,1.6,4.021],[8.443,1.658,1.529],[4.801,0.156,26.658],[5.061,0.128,26.815],[5.316,0.102,26.978],[5.31,0.26,26.986],[5.05,0.361,26.832],[5.035,0.546,26.856],[5.301,0.419,27.001],[5.287,0.568,27.022],[5.569,0.051,27.144],[5.564,0.236,27.152],[5.819,0.048,27.316],[5.814,0.208,27.322],[5.553,0.412,27.167],[5.534,0.617,27.197],[5.806,0.363,27.333],[5.79,0.549,27.357],[5.017,0.7,26.884],[4.993,0.87,26.922],[5.272,0.699,27.046],[5.25,0.851,27.08],[4.958,1.066,26.979],[4.922,1.229,27.036],[5.223,0.999,27.12],[5.188,1.166,27.174],[5.51,0.793,27.232],[5.485,0.94,27.269],[5.771,0.699,27.383],[5.744,0.874,27.422],[5.971,0.97,27.622],[5.459,1.068,27.307],[5.432,1.189,27.347],[5.666,1.239,27.534],[5.711,1.046,27.47],[5.938,1.116,27.666],[5.902,1.26,27.716],[6.065,0.03,27.492],[6.062,0.186,27.497],[6.299,0.308,27.684],[6.307,0.124,27.674],[6.547,0.156,27.86],[6.053,0.361,27.509],[6.039,0.517,27.528],[6.025,0.641,27.548],[6.284,0.498,27.705],[6.266,0.645,27.728],[6.535,0.367,27.874],[6.515,0.572,27.9],[6.784,0.122,28.047],[6.777,0.286,28.056],[7.018,0.104,28.24],[7.012,0.261,28.247],[6.764,0.462,28.073],[6.741,0.648,28.1],[6.999,0.438,28.263],[6.978,0.622,28.288],[6.002,0.793,27.578],[6.248,0.771,27.753],[6.226,0.897,27.782],[6.483,0.8,27.941],[6.191,1.067,27.828],[6.15,1.23,27.883],[6.445,0.992,27.99],[6.404,1.165,28.042],[6.713,0.827,28.136],[7.181,0.789,28.515],[6.946,0.823,28.326],[6.916,0.97,28.362],[7.149,0.946,28.551],[6.674,1.019,28.184],[6.881,1.116,28.403],[6.631,1.191,28.237],[7.109,1.116,28.597],[6.948,1.284,28.555],[4.884,1.376,27.097],[4.845,1.511,27.159],[5.095,1.508,27.317],[5.14,1.355,27.247],[5.389,1.353,27.411],[5.347,1.49,27.473],[5.042,1.664,27.398],[4.982,1.818,27.49],[5.301,1.627,27.541],[5.351,1.786,27.707],[5.607,1.442,27.618],[5.547,1.619,27.704],[5.842,1.462,27.798],[5.41,1.943,27.899],[5.767,1.671,27.902],[5.993,1.694,28.09],[5.704,1.818,27.988],[5.939,1.819,28.162],[5.891,1.917,28.225],[4.955,1.308,31.769],[5.008,1.4,31.739],[4.854,1.465,31.651],[4.872,1.597,31.574],[5.08,1.514,31.697],[5.218,1.383,31.827],[5.247,1.508,31.766],[5.382,1.55,31.796],[5.249,1.307,31.88],[5.4,1.397,31.897],[4.867,1.746,31.468],[5.093,1.746,31.543],[4.863,1.884,31.357],[5.03,1.85,31.438],[5.055,1.939,31.369],[5.113,1.626,31.636],[5.285,1.687,31.66],[5.254,1.814,31.548],[5.33,1.889,31.514],[5.488,1.308,31.987],[5.577,1.376,31.993],[5.644,1.308,32.065],[5.581,1.496,31.922],[5.642,1.609,31.876],[5.798,1.308,32.149],[5.744,1.398,32.067],[5.948,1.31,32.237],[5.874,1.418,32.129],[5.79,1.559,31.989],[5.953,1.59,32.059],[5.466,1.68,31.741],[5.607,1.721,31.776],[5.452,1.805,31.638],[5.622,1.822,31.701],[5.571,1.929,31.582],[5.762,1.785,31.802],[5.797,1.924,31.696],[5.831,1.683,31.918],[5.902,1.768,31.89],[4.921,1.957,27.585],[4.855,2.089,27.686],[5.095,2.089,27.846],[5.03,2.202,27.941],[5.163,1.956,27.744],[5.332,2.089,28.009],[5.266,2.202,28.104],[4.886,2.415,28.154],[4.964,2.306,28.04],[5.053,2.495,28.408],[4.978,2.6,28.56],[5.198,2.306,28.201],[5.128,2.403,28.301],[5.339,2.426,28.489],[5.236,2.544,28.632],[5.2,2.6,28.722],[5.638,1.957,28.079],[5.567,2.089,28.177],[5.499,2.202,28.27],[5.839,2.017,28.294],[5.786,2.11,28.364],[5.729,2.202,28.44],[5.956,2.202,28.615],[5.429,2.306,28.366],[5.657,2.306,28.535],[5.572,2.418,28.648],[5.47,2.534,28.784],[5.42,2.6,28.885],[5.693,2.532,28.951],[5.637,2.6,29.053],[5.796,2.417,28.82],[5.883,2.306,28.708],[5.911,2.532,29.125],[5.851,2.6,29.224],[4.997,2.05,31.248],[4.826,2.136,31.11],[4.914,2.239,31.02],[5.027,2.154,31.149],[5.171,2.063,31.294],[5.294,2.005,31.396],[5.148,2.224,31.111],[5.321,2.138,31.269],[5.328,2.224,31.174],[4.826,2.432,30.746],[4.803,2.332,30.876],[4.993,2.351,30.905],[4.917,2.516,30.645],[5.048,2.462,30.764],[5,2.6,30.526],[5.23,2.324,31.016],[5.249,2.424,30.884],[5.248,2.492,30.782],[5.285,2.533,30.727],[5.348,2.599,30.634],[5.407,1.96,31.483],[5.404,2.068,31.377],[5.567,2.006,31.506],[5.605,2.09,31.437],[5.521,2.149,31.337],[5.674,2.189,31.358],[5.571,2.252,31.237],[5.779,2.006,31.607],[5.948,2.037,31.663],[5.824,2.122,31.508],[5.808,2.245,31.354],[5.951,2.254,31.414],[5.446,2.299,31.127],[5.488,2.39,31.022],[5.658,2.355,31.142],[5.574,2.548,30.808],[5.641,2.599,30.742],[5.47,2.486,30.871],[5.667,2.447,31.01],[5.843,2.338,31.249],[5.89,2.431,31.136],[5.998,2.375,31.273],[5.743,2.525,30.919],[5.968,2.523,31.024],[5.976,2.599,30.889],[6.1,1.4,27.949],[6.047,1.556,28.019],[6.294,1.523,28.183],[6.356,1.336,28.104],[6.597,1.307,28.278],[6.561,1.419,28.322],[6.227,1.691,28.268],[6.122,1.917,28.402],[6.17,1.819,28.341],[6.457,1.691,28.451],[6.399,1.819,28.523],[6.35,1.917,28.584],[6.788,1.426,28.514],[6.613,1.546,28.457],[7.014,1.425,28.707],[6.963,1.558,28.764],[6.693,1.671,28.627],[6.625,1.818,28.708],[6.847,1.819,28.898],[6.795,1.917,28.958],[6.906,1.695,28.831],[7.139,1.666,29.011],[7.013,1.917,29.151],[7.069,1.813,29.089],[6.095,1.308,32.331],[6.128,1.429,32.279],[6.268,1.307,32.45],[6.267,1.417,32.382],[6.033,1.508,32.165],[6.237,1.586,32.242],[6.448,1.31,32.587],[6.372,1.439,32.445],[6.401,1.598,32.348],[6.524,1.539,32.49],[6.016,1.884,31.852],[6.07,1.676,32.064],[6.238,1.706,32.147],[6.098,1.795,31.983],[6.22,1.873,31.988],[6.465,1.684,32.326],[6.329,1.789,32.138],[6.434,1.911,32.093],[6.485,1.807,32.233],[6.609,1.308,32.72],[6.609,1.413,32.651],[6.774,1.308,32.871],[6.871,1.416,32.888],[6.87,1.308,32.964],[6.666,1.553,32.596],[6.766,1.463,32.753],[6.885,1.544,32.8],[6.849,1.604,32.714],[6.634,1.706,32.439],[6.782,1.707,32.565],[6.878,1.784,32.575],[6.622,1.841,32.304],[6.745,1.879,32.364],[6.954,1.697,32.73],[7.041,1.81,32.702],[6.913,1.929,32.453],[7.054,1.911,32.602],[6.069,2.017,28.471],[6.015,2.11,28.54],[6.295,2.017,28.651],[6.24,2.11,28.719],[6.18,2.202,28.793],[6.553,1.957,28.794],[6.475,2.089,28.887],[6.401,2.202,28.975],[6.119,2.417,29.078],[6.211,2.307,28.972],[6.063,2.6,29.398],[6.126,2.532,29.302],[6.54,2.306,29.251],[6.562,2.395,29.418],[6.404,2.6,29.695],[6.508,2.475,29.518],[6.454,2.551,29.626],[6.738,2.017,29.023],[6.681,2.11,29.089],[6.896,2.11,29.28],[6.618,2.202,29.161],[6.833,2.202,29.351],[6.955,2.017,29.215],[7.184,2.189,29.655],[6.753,2.306,29.439],[6.978,2.286,29.614],[6.913,2.365,29.684],[6.083,1.984,31.794],[6.111,2.081,31.706],[6.267,2.024,31.864],[6.007,2.151,31.569],[6.271,2.142,31.731],[6.232,2.239,31.587],[6.436,2.213,31.747],[6.448,2.033,31.974],[6.591,2.01,32.102],[6.564,2.134,31.935],[6.059,2.325,31.376],[6.139,2.31,31.441],[6.163,2.432,31.273],[6.054,2.466,31.162],[6.229,2.52,31.163],[6.449,2.317,31.616],[6.3,2.357,31.467],[6.377,2.465,31.341],[6.311,2.599,31.059],[6.567,2.451,31.481],[6.48,2.527,31.293],[6.529,2.6,31.183],[6.621,2.239,31.839],[6.72,2.105,32.088],[6.759,1.973,32.272],[6.86,2.092,32.215],[6.762,2.209,31.983],[6.998,2.059,32.374],[7.116,2.009,32.545],[6.941,2.228,32.098],[7.093,2.16,32.324],[7.094,2.248,32.199],[6.657,2.319,31.749],[6.76,2.403,31.691],[6.68,2.6,29.942],[6.812,2.474,29.793],[6.878,2.6,30.132],[6.736,2.6,31.314],[6.735,2.533,31.444],[6.823,2.477,31.609],[7.189,2.284,29.81],[7.108,2.379,29.894],[6.989,2.501,30.016],[7.185,2.505,30.217],[7.073,2.6,30.324],[6.953,2.457,31.743],[7.003,2.533,31.635],[7.048,2.599,31.533],[7.117,2.465,31.855],[6.841,2.295,31.922],[6.926,2.331,31.932],[7.191,2.339,32.14],[7.061,2.375,31.969],[7.249,0.084,28.436],[7.477,0.002,28.636],[7.243,0.259,28.443],[7.473,0.179,28.64],[7.7,0.001,28.84],[7.694,0.235,28.847],[7.229,0.437,28.459],[7.464,0.34,28.65],[7.208,0.619,28.484],[7.449,0.496,28.667],[7.675,0.472,28.868],[7.652,0.646,28.892],[7.92,0.102,29.053],[7.96,0.256,29.102],[8.155,0.082,29.281],[8.343,0.233,29.481],[7.897,0.461,29.077],[7.877,0.617,29.098],[8.099,0.558,29.299],[8.116,0.407,29.281],[7.429,0.653,28.689],[7.401,0.819,28.72],[7.626,0.8,28.92],[7.363,0.994,28.762],[7.324,1.147,28.805],[7.584,0.999,28.965],[7.531,1.193,29.022],[7.759,1.164,29.22],[7.853,0.764,29.122],[8.083,0.665,29.315],[8.06,0.797,29.338],[7.811,0.965,29.166],[8.035,0.913,29.363],[8.006,1.033,29.391],[7.952,1.224,29.446],[7.678,1.084,33.757],[8.505,0.429,29.676],[8.631,0.587,29.84],[8.75,0.743,30.009],[8.868,0.907,30.192],[8.687,1.246,30.195],[8.736,1.08,30.146],[9.134,0.779,30.688],[9.236,0.779,30.922],[9.313,0.779,31.126],[9.381,0.779,31.333],[9.44,0.779,31.542],[9.481,0.779,31.711],[9.516,0.779,31.882],[9.545,0.779,32.053],[9.573,0.779,32.269],[9.594,0.779,32.53],[9.008,1.112,30.435],[9.11,1.275,30.638],[7.269,1.33,28.866],[7.478,1.359,29.078],[7.305,1.501,29.022],[7.699,1.35,29.282],[7.666,1.534,29.39],[7.364,1.648,29.201],[7.281,1.819,29.29],[7.647,1.655,29.478],[7.59,1.791,29.554],[7.887,1.409,29.51],[7.563,1.308,33.658],[7.629,1.32,33.717],[7.758,1.368,33.812],[7.598,1.507,33.544],[7.645,1.936,29.773],[7.685,1.703,33.457],[7.873,1.435,33.877],[7.982,1.513,33.923],[8.084,1.594,33.956],[8.201,1.518,33.982],[8.296,1.518,33.993],[8.381,1.518,33.998],[7.801,1.918,33.342],[8.206,1.697,33.982],[8.354,1.827,33.997],[7.205,1.957,29.371],[7.22,2.08,29.539],[7.421,1.951,29.57],[7.463,2.201,29.948],[7.556,2.074,29.859],[7.218,2.096,32.53],[7.291,2.184,32.476],[7.305,2.263,32.367],[7.305,2.386,30.1],[7.392,2.288,30.017],[7.247,2.528,31.84],[7.288,2.6,31.722],[7.344,2.338,32.282],[7.346,2.431,32.115],[7.487,2.379,32.348],[7.445,2.523,32.026],[7.517,2.46,32.221],[7.531,2.599,31.934],[7.623,2.535,32.169],[7.721,2.6,32.114],[7.868,2.026,33.274],[7.893,2.063,33.249],[7.93,2.117,33.212],[8.007,2.222,33.135],[8.109,2.344,33.034],[8.19,2.432,32.952],[8.638,1.387,30.245],[8.585,1.524,30.298],[8.498,1.518,33.994],[8.592,1.518,33.982],[8.696,1.518,33.961],[8.843,1.518,33.914],[8.983,1.518,33.847],[8.455,1.915,33.997],[8.578,1.835,33.984],[8.644,1.797,33.972],[8.846,1.698,33.912],[8.737,1.748,33.949],[8.962,1.654,33.858],[9.184,1.4,30.801],[9.256,1.529,30.975],[9.064,1.624,33.797],[9.155,1.608,33.731],[9.233,1.601,33.661],[9.315,1.605,33.575],[9.388,1.62,33.478],[9.493,1.518,33.294],[9.536,1.518,33.185],[9.562,1.518,33.098],[9.584,1.518,32.998],[9.208,1.78,31.16],[9.135,1.911,31.233],[9.327,1.666,31.167],[9.4,1.822,31.398],[9.449,1.937,31.578],[9.439,1.64,33.399],[9.484,1.67,33.313],[9.529,1.715,33.204],[9.563,1.768,33.095],[9.6,1.917,32.846],[9.589,1.845,32.962],[8.946,2.196,31.423],[8.444,2.015,33.863],[8.443,2.04,33.83],[8.441,2.137,33.694],[8.449,2.267,33.504],[8.668,2.505,31.701],[8.789,2.383,31.579],[8.875,2.284,31.493],[8.473,2.404,33.286],[8.507,2.518,33.089],[8.544,2.6,32.938],[9.073,2.013,31.295],[9.011,2.106,31.358],[9.501,2.074,31.803],[9.6,1.982,32.756],[9.595,2.116,32.571],[9.552,2.241,32.097],[9.588,2.21,32.444],[9.114,2.6,32.366],[9.247,2.529,32.334],[9.445,2.415,32.297],[9.573,2.336,32.28],[9.337,2.478,32.315]],
 faces=[[0,1,3],[6,2,1],[1,2,3],[4,5,1],[5,6,1],[94,7,2],[0,3,35],[1,0,36],[4,1,36],[3,2,37],[2,13,38],[5,4,39],[6,5,40],[9,8,7],[11,9,7],[2,7,13],[7,8,13],[8,9,17],[9,10,18],[11,10,9],[28,11,7],[24,12,11],[10,11,19],[11,12,20],[8,15,13],[8,17,15],[9,18,17],[13,15,14],[15,16,14],[15,17,16],[17,42,16],[17,18,43],[18,48,43],[10,19,18],[11,20,19],[12,29,20],[18,19,48],[20,50,19],[20,29,51],[21,22,6],[94,2,6],[22,94,6],[23,91,22],[21,6,67],[22,21,69],[23,22,70],[25,24,11],[28,25,11],[12,24,29],[24,25,30],[25,26,31],[28,26,25],[26,27,32],[28,27,26],[27,28,33],[24,30,29],[25,31,30],[29,71,51],[29,30,71],[30,31,71],[31,72,71],[26,32,31],[31,32,72],[27,33,32],[28,34,33],[32,33,75],[33,76,75],[33,34,76],[36,0,35],[35,3,37],[2,38,37],[39,4,36],[40,5,39],[67,6,40],[13,14,38],[14,16,41],[16,42,41],[14,41,44],[17,43,42],[42,43,47],[43,48,47],[14,44,38],[44,45,55],[44,41,45],[42,46,41],[41,46,45],[42,47,46],[47,56,46],[47,52,56],[19,49,48],[19,50,49],[48,49,52],[20,51,50],[49,50,54],[50,51,53],[48,52,47],[49,54,52],[52,54,62],[50,53,54],[53,63,54],[44,55,38],[55,58,38],[45,46,59],[45,59,55],[46,57,59],[46,56,57],[56,60,57],[55,59,58],[38,58,106],[58,59,111],[59,61,111],[57,61,59],[57,60,61],[60,112,61],[52,62,56],[54,64,62],[56,62,60],[62,64,65],[54,63,64],[64,63,66],[62,65,60],[60,65,112],[65,64,117],[63,82,66],[64,66,117],[66,82,119],[66,119,118],[68,21,67],[21,68,69],[70,22,69],[98,23,70],[478,67,40],[71,73,51],[51,73,53],[71,72,73],[72,74,73],[53,73,63],[73,80,63],[73,81,80],[73,74,81],[32,75,72],[72,75,74],[74,78,85],[76,77,75],[75,77,78],[75,78,74],[78,88,85],[77,79,78],[78,79,88],[63,80,82],[80,81,82],[74,85,81],[85,83,81],[81,84,82],[82,84,137],[81,83,84],[83,138,84],[85,88,86],[85,86,83],[86,88,87],[83,86,87],[83,87,138],[87,90,142],[79,89,88],[88,89,87],[89,90,87],[91,94,22],[92,93,91],[93,94,91],[91,23,98],[92,91,99],[93,92,100],[94,93,101],[491,28,7],[95,96,94],[94,491,7],[96,474,94],[97,472,96],[95,94,102],[96,95,104],[97,96,105],[471,97,105],[28,496,34],[34,496,76],[99,91,98],[100,92,99],[101,93,100],[102,94,101],[478,68,67],[68,478,69],[478,70,69],[478,98,70],[478,99,98],[549,35,37],[38,549,37],[549,36,35],[550,38,106],[103,95,102],[104,95,103],[105,96,104],[478,100,99],[478,101,100],[478,102,101],[549,39,36],[549,40,39],[478,103,102],[478,104,103],[478,105,104],[76,525,77],[77,527,79],[79,535,89],[89,535,90],[106,114,107],[107,114,108],[108,124,109],[109,124,110],[110,128,156],[58,114,106],[58,111,114],[61,113,111],[61,112,113],[112,116,113],[111,115,114],[114,124,108],[114,115,123],[111,113,115],[113,116,125],[113,125,115],[116,121,125],[65,117,112],[112,117,116],[66,118,117],[119,120,118],[117,118,122],[118,120,122],[117,121,116],[117,122,121],[121,122,132],[122,120,133],[122,133,132],[114,123,124],[123,115,127],[115,125,127],[125,121,126],[125,130,127],[125,126,130],[124,128,110],[124,123,129],[124,129,128],[123,127,129],[127,130,129],[130,160,129],[130,131,160],[130,126,131],[126,165,131],[121,132,134],[121,134,126],[133,135,132],[133,146,135],[132,135,134],[126,134,165],[134,166,165],[134,167,166],[134,135,167],[135,136,167],[82,137,119],[119,137,120],[120,137,139],[84,138,137],[137,138,140],[137,140,139],[120,139,133],[139,146,133],[139,140,146],[140,147,146],[138,141,140],[140,141,147],[87,142,138],[142,143,138],[142,145,143],[138,143,141],[141,143,148],[145,144,143],[143,144,152],[142,90,145],[146,147,149],[146,149,135],[141,148,147],[147,148,149],[135,149,136],[136,149,186],[149,150,186],[148,150,149],[148,153,150],[150,153,187],[143,151,148],[143,152,151],[148,151,153],[152,144,154],[151,152,154],[151,155,153],[153,155,190],[151,154,155],[154,191,155],[156,162,157],[158,157,173],[158,177,159],[177,953,159],[159,953,944],[185,159,944],[128,162,156],[128,129,162],[129,160,163],[129,163,162],[131,161,160],[160,161,163],[161,164,163],[131,165,161],[161,165,169],[162,173,157],[162,163,174],[162,174,173],[163,175,174],[161,169,164],[163,164,175],[164,176,175],[164,169,176],[165,166,170],[166,171,170],[167,171,166],[136,168,167],[167,168,171],[165,170,169],[169,170,182],[168,172,171],[171,183,170],[171,172,183],[158,173,177],[173,174,177],[174,178,177],[174,175,178],[175,176,179],[176,180,179],[177,178,954],[177,954,953],[178,179,956],[178,956,954],[175,179,178],[179,180,181],[179,181,956],[176,182,180],[169,182,176],[170,183,182],[172,197,183],[183,184,182],[183,197,184],[180,182,962],[180,962,181],[182,963,962],[182,184,963],[184,200,984],[184,984,963],[136,186,168],[186,189,168],[150,187,186],[153,190,187],[186,187,189],[168,188,172],[168,189,188],[188,196,172],[188,189,196],[187,193,189],[189,198,196],[189,193,198],[155,192,190],[187,190,193],[155,191,192],[191,194,192],[190,192,195],[190,195,193],[192,194,195],[195,194,204],[172,196,197],[196,199,197],[196,198,199],[198,202,199],[197,200,184],[197,199,200],[200,985,984],[200,201,985],[199,201,200],[199,202,205],[199,205,201],[193,202,198],[193,195,202],[195,203,202],[195,204,203],[202,206,205],[202,203,206],[203,204,206],[204,207,206],[206,207,990],[600,106,107],[601,107,108],[602,108,109],[602,109,110],[145,584,144],[90,537,145],[144,589,154],[154,593,191],[652,110,156],[653,156,157],[654,157,158],[654,158,159],[633,159,185],[191,634,194],[194,636,204],[204,643,207],[209,210,208],[210,211,208],[211,214,208],[212,214,211],[214,224,208],[230,215,208],[209,208,239],[210,209,240],[241,211,210],[212,211,241],[208,215,238],[214,212,243],[253,221,213],[253,213,214],[217,216,215],[220,217,215],[220,218,217],[220,219,218],[230,220,215],[215,216,261],[216,217,266],[217,218,267],[218,219,267],[219,220,272],[220,226,285],[213,222,214],[221,222,213],[222,224,214],[223,224,222],[222,221,274],[276,223,222],[224,223,280],[225,224,280],[227,226,220],[230,227,220],[230,228,227],[230,229,228],[226,227,287],[227,228,291],[228,229,293],[229,230,294],[239,208,238],[240,209,239],[241,210,240],[242,212,241],[215,261,238],[212,242,243],[254,214,243],[214,254,253],[216,263,261],[216,266,263],[217,267,266],[219,270,267],[219,272,270],[220,285,272],[221,253,274],[276,222,274],[223,276,280],[225,280,281],[226,287,285],[227,288,287],[227,291,288],[228,293,291],[229,294,293],[224,684,208],[225,232,224],[231,232,225],[232,234,224],[233,234,232],[281,231,225],[232,231,423],[424,233,232],[234,233,427],[699,230,208],[234,684,224],[235,236,234],[236,237,234],[237,684,234],[684,699,208],[428,235,234],[236,235,431],[237,236,432],[683,237,432],[231,281,420],[423,231,420],[424,232,423],[427,233,424],[428,234,427],[431,235,428],[236,431,432],[683,432,715],[230,781,294],[244,239,238],[240,239,245],[239,244,245],[246,240,245],[245,244,250],[246,245,249],[247,241,246],[241,240,246],[242,241,247],[242,247,252],[247,246,251],[252,247,257],[250,244,248],[249,245,250],[250,248,298],[250,296,249],[246,249,251],[257,247,251],[249,296,251],[257,251,303],[261,244,238],[244,261,248],[248,261,298],[261,262,298],[252,243,242],[254,243,259],[243,252,256],[259,243,256],[255,253,254],[255,254,259],[256,252,257],[259,256,305],[258,256,257],[305,256,258],[260,255,259],[305,260,259],[261,263,262],[262,263,326],[263,264,326],[263,266,265],[263,265,264],[267,268,266],[266,268,265],[267,269,268],[268,269,330],[267,270,269],[270,271,269],[270,272,271],[269,271,338],[272,273,271],[272,285,273],[271,273,339],[285,286,273],[273,286,340],[255,275,253],[275,274,253],[275,255,278],[277,276,274],[277,280,276],[277,274,275],[278,255,260],[278,260,363],[277,275,279],[279,275,278],[283,277,279],[279,278,364],[282,280,277],[281,280,282],[421,281,282],[282,277,283],[282,283,284],[284,421,282],[285,287,286],[287,289,286],[288,290,287],[288,291,290],[287,290,289],[291,293,292],[290,292,385],[291,292,290],[293,393,292],[294,295,293],[293,295,393],[250,298,299],[299,296,250],[303,251,296],[297,296,299],[297,306,296],[306,303,296],[297,299,302],[306,297,310],[310,297,302],[298,262,300],[301,299,298],[298,300,301],[300,312,301],[311,299,301],[302,299,311],[300,262,312],[312,262,316],[258,257,304],[304,257,303],[305,258,304],[260,305,308],[308,305,304],[365,260,308],[303,306,307],[304,303,307],[320,306,310],[306,320,307],[308,304,309],[309,304,307],[367,365,308],[367,308,309],[312,311,301],[311,312,315],[315,313,311],[262,1117,316],[302,311,313],[310,302,314],[314,302,313],[317,312,316],[317,315,312],[1114,315,317],[1117,262,1126],[315,318,313],[318,319,313],[319,314,313],[318,315,1114],[319,318,1115],[320,321,307],[320,310,324],[323,320,324],[321,320,323],[309,307,322],[307,321,322],[374,367,309],[374,309,322],[321,323,322],[323,377,322],[323,324,1122],[1185,377,323],[324,310,314],[324,314,325],[325,314,319],[1122,324,325],[264,327,326],[264,265,327],[265,328,327],[327,328,332],[265,268,328],[268,329,328],[268,330,329],[328,329,332],[329,331,332],[329,330,331],[330,338,335],[330,335,331],[326,327,333],[327,334,333],[327,332,334],[332,336,334],[332,331,336],[331,335,336],[335,337,336],[335,343,337],[269,338,330],[338,341,335],[271,339,338],[338,339,342],[338,342,341],[273,340,339],[339,340,342],[340,344,342],[340,384,344],[335,341,343],[341,342,343],[342,354,343],[342,344,354],[344,345,354],[344,388,345],[333,334,346],[334,347,346],[336,348,334],[334,348,347],[347,348,350],[336,337,348],[337,349,348],[337,343,349],[349,352,348],[343,355,349],[349,355,358],[262,326,1251],[347,350,346],[346,350,351],[348,352,350],[326,333,1251],[350,1146,351],[350,352,1145],[349,353,352],[352,353,1149],[349,358,353],[343,354,355],[354,356,355],[354,357,356],[354,345,357],[345,388,402],[345,402,357],[357,402,361],[355,356,358],[356,359,358],[356,357,359],[357,360,359],[358,359,1157],[357,361,360],[360,361,1159],[361,362,1159],[365,363,260],[364,278,363],[366,363,365],[369,279,364],[364,363,368],[368,369,364],[373,365,367],[373,366,365],[368,363,366],[368,366,376],[376,366,373],[369,283,279],[283,369,370],[284,283,370],[435,284,370],[371,369,368],[370,369,371],[380,371,368],[372,435,370],[372,370,371],[373,367,375],[375,367,374],[376,373,378],[378,373,375],[377,374,322],[377,375,374],[379,375,377],[378,375,379],[1186,378,379],[376,380,368],[380,376,382],[382,376,378],[371,380,381],[372,371,381],[444,372,381],[381,380,383],[383,380,382],[382,378,1191],[1191,378,1186],[383,446,381],[1193,383,382],[1193,382,1191],[1193,446,383],[286,384,340],[286,289,384],[289,386,384],[384,387,344],[384,386,387],[289,385,386],[289,290,385],[386,385,389],[386,389,387],[385,395,389],[344,387,388],[387,390,388],[390,404,388],[387,389,390],[389,391,390],[389,395,391],[390,391,404],[391,410,404],[292,392,385],[292,393,392],[385,392,395],[392,396,395],[295,394,393],[392,393,396],[393,398,396],[393,394,398],[394,399,398],[395,397,391],[395,396,397],[391,397,410],[396,400,397],[398,400,396],[398,399,400],[399,401,400],[397,400,413],[400,401,413],[388,404,402],[402,404,403],[404,405,403],[402,403,361],[403,405,406],[404,410,405],[410,411,405],[405,411,408],[403,406,361],[361,406,362],[406,407,362],[406,409,407],[405,408,406],[408,409,406],[408,411,416],[409,1209,407],[408,416,409],[409,416,1209],[397,413,410],[410,413,412],[410,412,411],[413,401,414],[401,415,414],[413,414,412],[412,414,417],[414,415,418],[411,417,416],[412,417,411],[416,417,1215],[417,1216,1215],[414,418,417],[417,419,1216],[418,419,417],[420,281,421],[422,420,421],[423,420,422],[284,434,421],[434,422,421],[425,423,422],[434,436,422],[425,422,440],[440,422,436],[424,423,425],[427,424,429],[426,424,425],[441,426,425],[441,425,440],[429,424,426],[454,429,426],[428,427,429],[431,428,430],[430,428,429],[430,429,455],[432,431,433],[715,432,717],[433,431,430],[457,433,430],[717,432,433],[458,717,433],[294,781,295],[434,284,435],[438,436,434],[438,434,435],[438,440,436],[437,435,372],[439,438,435],[439,435,437],[438,442,440],[442,441,440],[454,426,441],[442,443,441],[443,454,441],[449,442,438],[449,438,439],[451,442,449],[443,442,451],[437,372,444],[445,437,444],[446,444,381],[439,437,445],[450,439,445],[447,445,444],[446,447,444],[447,446,1390],[447,448,445],[448,450,445],[448,447,1393],[449,439,450],[451,449,453],[453,449,450],[452,450,448],[452,453,450],[464,453,452],[455,429,454],[454,443,456],[455,454,456],[457,430,455],[459,457,455],[462,443,451],[443,462,456],[459,455,456],[466,459,456],[462,466,456],[458,433,457],[458,457,460],[732,717,458],[732,458,461],[460,457,459],[467,460,459],[466,467,459],[461,458,460],[467,740,460],[740,461,460],[462,451,463],[463,451,453],[468,462,463],[466,462,468],[465,463,453],[465,453,464],[469,468,463],[469,463,465],[467,466,470],[470,466,468],[740,467,742],[742,467,470],[470,468,469],[742,470,1411],[1411,470,469],[783,394,295],[394,847,399],[399,847,401],[401,861,415],[415,865,418],[418,865,419],[471,472,97],[472,474,96],[473,474,472],[472,471,478],[473,472,479],[474,473,480],[28,491,496],[496,525,76],[475,476,474],[476,477,474],[474,505,94],[477,486,474],[505,491,94],[475,474,481],[476,475,482],[477,476,483],[485,477,484],[478,471,105],[479,472,478],[480,473,479],[481,474,480],[549,478,40],[525,527,77],[527,535,79],[535,537,90],[482,475,481],[483,476,482],[484,477,483],[550,549,38],[549,479,478],[549,480,479],[549,481,480],[485,486,477],[486,489,474],[487,488,486],[488,489,486],[489,505,474],[486,485,520],[487,486,521],[488,487,521],[489,488,522],[500,489,523],[493,490,491],[492,490,495],[490,492,491],[491,492,497],[507,493,491],[506,494,493],[507,506,493],[490,493,498],[493,494,499],[494,506,513],[497,495,524],[491,497,496],[492,495,497],[496,497,525],[497,526,525],[490,498,495],[493,499,498],[494,513,499],[495,498,524],[498,499,529],[499,513,530],[500,501,489],[501,503,489],[502,503,501],[503,505,489],[504,505,503],[501,500,543],[502,501,544],[503,502,545],[504,503,546],[505,504,548],[557,505,549],[510,507,491],[505,510,491],[509,508,507],[506,507,514],[507,508,514],[510,509,507],[510,511,509],[512,511,510],[508,509,516],[509,511,518],[510,505,557],[511,512,519],[512,510,517],[506,514,513],[508,515,514],[508,516,515],[513,551,530],[513,514,551],[514,515,551],[515,516,555],[509,518,516],[517,510,557],[511,519,518],[512,517,519],[516,518,556],[518,519,558],[519,517,559],[519,559,558],[520,485,484],[521,486,520],[522,488,521],[523,489,522],[549,482,481],[549,483,482],[549,484,483],[549,520,484],[549,521,520],[528,524,531],[528,531,533],[525,526,527],[497,524,526],[526,524,528],[526,528,527],[527,528,535],[498,529,524],[524,529,531],[499,530,529],[529,530,532],[529,532,531],[531,539,533],[531,532,539],[530,553,532],[532,553,539],[536,528,533],[533,538,534],[536,580,578],[533,534,536],[536,534,580],[534,541,580],[528,536,535],[535,536,537],[536,578,537],[533,539,538],[539,542,538],[539,553,542],[553,540,542],[538,541,534],[538,542,541],[542,540,585],[542,585,541],[543,500,523],[544,501,543],[545,502,544],[546,503,545],[547,504,546],[548,504,547],[549,505,548],[549,522,521],[549,523,522],[549,543,523],[549,544,543],[549,545,544],[549,546,545],[549,547,546],[549,548,547],[551,552,530],[551,515,552],[515,555,554],[515,554,552],[555,560,554],[530,552,553],[552,554,565],[552,565,553],[554,566,565],[554,560,566],[516,556,555],[555,556,560],[556,558,561],[518,558,556],[517,557,559],[558,559,563],[558,563,561],[559,557,564],[556,561,560],[560,561,570],[561,571,570],[562,557,549],[559,564,563],[564,557,562],[561,563,571],[563,564,571],[564,562,572],[553,565,540],[540,565,567],[565,566,567],[540,567,585],[566,568,567],[566,573,568],[567,568,605],[568,573,569],[568,569,605],[560,570,566],[566,570,573],[570,571,573],[575,562,549],[572,562,575],[564,572,571],[571,572,576],[572,575,576],[571,574,573],[573,574,569],[575,549,550],[613,575,550],[577,575,613],[571,576,574],[576,575,577],[574,576,614],[576,577,614],[584,581,144],[581,589,144],[537,584,145],[589,593,154],[593,634,191],[600,550,106],[601,600,107],[602,601,108],[603,602,110],[652,603,110],[633,655,159],[634,636,194],[636,643,204],[643,647,207],[653,652,156],[654,653,157],[655,654,159],[578,580,579],[578,579,584],[580,583,579],[580,587,583],[584,579,581],[581,579,582],[579,583,582],[581,582,589],[582,583,590],[583,587,592],[537,578,584],[580,541,587],[541,586,587],[541,585,586],[585,604,586],[586,595,587],[587,595,592],[586,604,588],[604,607,588],[586,588,595],[582,590,589],[589,590,593],[590,591,593],[583,592,590],[590,592,591],[593,591,634],[591,594,634],[591,592,594],[592,597,594],[595,588,596],[595,596,592],[588,607,617],[588,598,596],[588,617,598],[592,596,597],[596,599,597],[596,598,599],[617,620,598],[598,620,656],[598,656,599],[613,550,600],[626,600,601],[626,601,602],[630,602,603],[630,603,652],[585,567,604],[567,605,604],[604,605,608],[569,606,605],[569,611,606],[604,608,607],[605,606,608],[606,611,610],[606,609,608],[606,610,609],[569,574,611],[574,612,611],[574,614,612],[612,614,615],[616,577,613],[577,616,614],[611,612,610],[612,624,610],[612,615,624],[626,613,600],[613,626,616],[616,627,628],[616,626,627],[614,616,615],[615,616,628],[607,608,617],[608,609,618],[608,618,617],[617,618,620],[609,619,618],[609,610,619],[610,624,619],[618,619,621],[619,624,622],[618,621,620],[620,657,656],[620,621,657],[619,622,621],[621,622,623],[621,623,657],[622,659,623],[624,615,625],[615,628,625],[624,625,622],[628,631,625],[628,627,631],[630,626,602],[627,626,630],[622,625,629],[625,631,629],[622,629,659],[627,632,631],[627,630,632],[632,665,631],[632,630,665],[634,594,637],[634,637,636],[594,597,635],[594,635,637],[636,637,643],[635,644,637],[635,640,644],[597,638,635],[597,599,638],[599,639,638],[599,656,639],[639,656,642],[635,638,640],[638,639,640],[639,641,640],[639,642,641],[637,644,643],[643,644,646],[644,640,645],[644,645,646],[643,646,647],[646,648,647],[646,645,648],[645,649,1640],[645,1640,648],[640,641,649],[640,649,645],[641,642,650],[641,650,649],[642,669,650],[1640,649,1644],[649,650,1644],[650,1646,1644],[650,669,651],[650,651,1646],[651,1647,1646],[667,652,653],[1662,655,633],[653,654,679],[679,654,682],[1679,654,655],[1679,682,654],[657,658,656],[657,623,658],[656,658,642],[623,659,660],[623,660,658],[659,664,660],[658,661,642],[658,660,661],[660,664,662],[660,671,661],[660,662,671],[629,631,663],[629,664,659],[629,663,664],[631,665,663],[667,630,652],[665,630,667],[663,665,668],[663,666,662],[663,668,666],[662,666,676],[666,668,677],[664,663,662],[665,667,668],[679,667,653],[668,667,678],[667,679,678],[642,661,669],[661,670,669],[661,671,670],[676,674,673],[662,676,671],[671,673,670],[671,676,673],[669,670,672],[669,672,651],[670,675,672],[651,672,1647],[673,674,675],[675,674,1672],[670,673,675],[666,677,676],[676,680,674],[676,677,680],[668,678,677],[677,678,680],[678,681,680],[678,679,681],[674,680,1675],[680,1677,1676],[679,682,681],[680,681,1677],[682,1679,1677],[681,682,1677],[683,684,237],[686,684,685],[689,684,686],[684,683,716],[685,684,720],[686,685,721],[722,687,686],[699,696,230],[230,696,781],[687,688,686],[688,689,686],[692,684,689],[690,691,689],[691,692,689],[688,687,725],[689,688,726],[690,689,729],[691,690,730],[716,683,715],[720,684,716],[721,685,720],[686,721,722],[725,687,722],[726,688,725],[730,690,729],[729,689,726],[707,684,692],[693,694,692],[699,684,707],[694,702,692],[695,701,694],[701,702,694],[692,691,768],[769,693,692],[694,693,774],[776,695,694],[701,695,777],[699,697,696],[699,698,697],[699,708,700],[699,709,708],[696,697,781],[697,698,784],[698,699,785],[699,700,786],[700,708,787],[702,707,692],[703,704,702],[704,707,702],[705,707,704],[706,707,705],[699,707,714],[702,701,794],[789,703,702],[704,703,790],[705,704,791],[706,705,792],[707,706,792],[714,707,793],[709,699,714],[711,710,709],[711,709,714],[713,712,711],[713,711,714],[708,709,805],[709,710,807],[710,711,810],[711,712,811],[712,713,811],[713,714,814],[768,691,730],[692,768,769],[774,693,769],[694,774,776],[777,695,776],[697,782,781],[697,784,782],[698,785,784],[699,786,785],[700,787,786],[794,701,777],[789,702,794],[790,703,789],[791,704,790],[792,705,791],[793,707,792],[814,714,793],[708,805,787],[709,807,805],[710,810,807],[711,811,810],[713,815,811],[713,814,815],[716,715,718],[720,716,719],[718,715,717],[733,718,717],[719,716,718],[719,718,734],[721,720,723],[722,721,724],[723,720,719],[737,723,719],[724,721,723],[724,723,737],[781,783,295],[725,722,724],[726,725,728],[727,725,724],[750,727,724],[728,725,727],[750,728,727],[753,728,750],[729,726,731],[771,729,731],[730,729,771],[731,726,728],[731,728,753],[754,731,753],[755,771,731],[754,755,731],[733,717,732],[733,732,735],[734,718,733],[734,733,736],[735,732,461],[740,741,461],[741,735,461],[736,733,735],[741,736,735],[741,744,736],[737,719,734],[737,734,739],[738,724,737],[738,737,739],[739,734,736],[744,745,736],[745,739,736],[746,738,739],[745,746,739],[741,740,742],[743,741,742],[744,741,743],[1789,742,1411],[743,742,1789],[747,744,743],[745,744,747],[746,745,747],[749,746,747],[747,743,748],[749,747,748],[783,843,394],[843,847,394],[847,848,401],[848,861,401],[861,865,415],[865,867,419],[750,724,738],[751,750,738],[751,752,750],[757,753,750],[752,757,750],[746,751,738],[761,751,746],[761,752,751],[757,752,758],[758,752,761],[759,754,753],[757,759,753],[755,754,756],[756,754,759],[760,759,757],[760,757,758],[820,756,759],[820,759,760],[761,746,762],[762,746,749],[758,761,765],[765,761,762],[763,762,749],[765,762,764],[764,762,763],[760,758,766],[766,758,765],[820,760,766],[828,820,766],[831,828,766],[764,767,765],[767,766,765],[767,764,1809],[767,831,766],[831,767,1810],[771,768,730],[769,768,772],[770,769,772],[770,774,769],[772,768,771],[755,772,771],[773,770,772],[776,774,775],[775,774,770],[778,777,776],[778,776,775],[778,775,779],[775,770,779],[779,770,773],[779,773,823],[780,778,779],[781,782,783],[782,842,783],[782,784,842],[784,845,842],[785,853,845],[784,785,845],[785,786,853],[786,856,853],[786,787,788],[787,806,788],[786,788,856],[788,806,857],[792,791,800],[799,793,792],[778,794,777],[794,778,796],[795,794,796],[795,789,794],[790,789,795],[796,778,780],[780,879,796],[795,796,797],[798,795,797],[797,796,879],[798,790,795],[798,791,790],[800,791,798],[800,798,803],[801,792,800],[799,792,801],[801,800,803],[804,799,801],[802,798,797],[803,798,802],[886,803,802],[801,803,887],[804,801,887],[799,814,793],[814,799,804],[888,804,887],[814,804,888],[816,814,888],[787,805,806],[805,809,806],[807,810,812],[807,808,805],[807,812,808],[805,808,809],[808,912,809],[808,812,912],[812,810,813],[810,811,813],[919,812,813],[811,815,817],[814,816,815],[811,817,813],[815,816,921],[815,921,817],[772,755,818],[818,755,756],[819,772,818],[819,773,772],[819,818,822],[818,756,820],[821,818,820],[821,820,829],[822,818,821],[825,819,822],[830,822,821],[823,773,819],[824,779,823],[823,819,825],[824,823,826],[780,779,824],[827,824,826],[780,824,827],[826,823,825],[833,825,822],[826,825,834],[834,825,833],[835,827,826],[835,826,834],[882,827,835],[829,820,828],[831,829,828],[829,830,821],[830,833,822],[830,829,832],[838,830,832],[832,829,831],[1863,832,831],[1862,1863,831],[838,832,839],[839,832,1863],[834,833,836],[838,833,830],[836,833,838],[835,834,836],[893,835,837],[837,835,836],[836,838,840],[840,838,839],[841,836,840],[841,837,836],[1920,841,840],[842,843,783],[842,844,843],[842,845,844],[843,844,847],[844,846,850],[845,853,846],[845,846,844],[846,851,850],[853,854,846],[846,854,851],[847,844,848],[844,850,848],[850,849,848],[848,849,861],[850,852,849],[850,851,852],[858,852,851],[852,863,849],[853,856,855],[853,855,854],[854,855,858],[788,857,856],[856,857,855],[857,859,855],[854,858,851],[855,859,858],[858,869,852],[858,859,870],[858,870,869],[857,914,859],[859,914,860],[860,870,859],[860,872,870],[849,863,862],[861,849,862],[861,862,865],[862,864,866],[852,869,863],[863,869,871],[863,864,862],[863,871,864],[865,866,867],[865,862,866],[866,1883,867],[864,868,866],[871,868,864],[866,868,1883],[868,1884,1883],[869,870,871],[870,873,871],[873,875,871],[870,872,873],[872,874,873],[871,875,868],[868,875,876],[875,878,876],[876,1884,868],[876,878,1891],[873,874,878],[873,878,875],[874,877,878],[878,877,1893],[877,935,1893],[879,780,881],[881,780,827],[880,879,881],[797,879,880],[885,797,880],[882,881,827],[880,881,883],[883,881,882],[884,880,883],[884,885,880],[895,884,883],[885,884,900],[802,797,885],[886,802,885],[886,887,803],[887,886,889],[890,886,885],[890,885,900],[889,888,887],[816,888,892],[888,889,892],[889,886,891],[891,886,890],[892,889,891],[903,892,891],[816,892,904],[816,904,908],[893,882,835],[894,883,882],[894,882,893],[896,893,837],[897,894,893],[894,895,883],[900,884,895],[900,895,901],[895,894,898],[901,895,898],[841,896,837],[896,897,893],[1920,896,841],[1921,897,896],[898,894,897],[898,897,899],[901,898,906],[899,897,1921],[906,898,899],[890,900,902],[902,900,901],[891,890,902],[903,891,902],[904,892,903],[903,902,907],[904,903,907],[1930,816,908],[905,901,906],[905,902,901],[905,906,1927],[905,907,902],[908,904,907],[909,907,905],[1927,909,905],[908,907,909],[816,1930,1935],[816,1935,1947],[806,910,857],[806,911,910],[806,809,911],[857,910,914],[910,915,914],[910,911,915],[812,919,912],[809,912,911],[911,912,913],[911,913,915],[912,919,913],[914,915,916],[915,917,916],[914,916,860],[916,872,860],[916,929,872],[916,917,929],[917,931,929],[913,917,915],[913,918,917],[913,919,918],[917,918,931],[813,920,919],[813,922,920],[919,920,924],[920,922,924],[813,817,922],[817,923,922],[817,921,923],[921,926,923],[919,924,918],[922,927,924],[918,924,925],[925,924,927],[922,923,927],[927,923,928],[923,926,928],[926,940,928],[872,929,874],[929,930,874],[931,930,929],[930,934,874],[930,932,934],[931,918,932],[931,932,930],[918,933,932],[933,936,932],[874,934,877],[877,934,935],[934,936,935],[936,1955,935],[932,936,934],[933,937,936],[936,937,1955],[937,1956,1955],[925,938,933],[925,927,938],[927,939,938],[941,938,939],[918,925,933],[933,938,937],[928,939,927],[939,928,942],[928,940,942],[938,941,937],[941,1963,1964],[937,941,1964],[937,1964,1956],[939,942,941],[921,816,2074],[940,943,942],[941,942,1963],[1963,942,1966],[926,921,2074],[942,943,1966],[944,957,945],[953,957,944],[983,944,945],[946,945,957],[947,945,946],[983,185,944],[947,983,945],[946,970,948],[946,957,970],[947,946,948],[951,952,948],[948,950,949],[951,948,949],[1007,951,949],[970,950,948],[970,974,950],[1026,952,951],[952,947,948],[956,955,954],[953,954,957],[956,181,960],[955,956,960],[181,964,960],[954,958,957],[954,955,958],[958,969,957],[955,959,958],[958,959,969],[955,960,959],[964,961,960],[960,971,959],[960,961,971],[181,962,964],[962,963,965],[962,965,964],[963,967,965],[963,968,967],[984,968,963],[965,966,964],[964,966,961],[965,967,966],[967,968,978],[967,978,966],[968,986,978],[957,969,970],[959,972,969],[969,974,970],[969,975,974],[969,972,975],[959,971,972],[971,961,973],[971,973,972],[974,1019,950],[974,975,1019],[972,976,975],[973,980,972],[972,980,976],[975,976,1019],[961,977,973],[961,966,977],[966,979,977],[966,978,979],[986,994,978],[978,982,979],[978,994,982],[973,977,980],[977,981,980],[977,979,981],[979,982,1022],[979,1022,981],[982,1034,1022],[185,983,1028],[983,947,1028],[1028,947,952],[1029,185,1028],[1044,185,1029],[1044,1045,185],[984,985,968],[985,987,968],[201,205,988],[201,988,985],[968,987,986],[986,987,995],[985,988,987],[987,988,995],[988,996,995],[988,999,996],[206,990,205],[205,990,989],[205,989,988],[990,992,989],[207,991,990],[990,991,992],[989,992,988],[988,992,999],[991,993,992],[992,993,1000],[986,995,994],[995,997,994],[995,996,997],[996,999,997],[982,994,1034],[997,998,994],[994,998,1034],[997,1002,998],[997,999,1002],[992,1000,999],[999,1000,1003],[993,1001,1000],[1000,1001,1003],[1001,1004,1003],[999,1003,1002],[1003,1005,1002],[1003,1004,1005],[1005,1006,1039],[1005,1004,1006],[1007,1009,1014],[1014,1009,1013],[1015,1007,1014],[1010,1007,1015],[1010,1011,1007],[1007,949,1008],[949,950,1008],[1007,1008,1009],[1008,950,1009],[950,1019,1062],[1019,1020,1063],[1012,951,1007],[1012,1025,951],[1025,1026,951],[1011,1012,1007],[1015,1014,1057],[1010,1015,1058],[1059,1014,1013],[1058,1015,1057],[1009,1065,1013],[950,1065,1009],[950,1062,1065],[1019,1063,1062],[1020,1067,1063],[1011,1010,1018],[1017,1011,1018],[1012,1011,1017],[1012,1016,1025],[1016,1012,1017],[1018,1010,1058],[1016,1017,1069],[1021,1070,1067],[1021,1071,1070],[976,1020,1019],[976,980,1021],[976,1021,1020],[980,981,1021],[981,1023,1021],[981,1022,1023],[1022,1034,1024],[1022,1024,1023],[1020,1021,1067],[1021,1023,1071],[1023,1024,1072],[1023,1072,1071],[1026,1027,952],[1027,1028,952],[1030,1026,1025],[1031,1027,1026],[1029,1028,1032],[1032,1028,1027],[1044,1029,1033],[1016,1030,1025],[1030,1031,1026],[1027,1031,1032],[1030,1016,1069],[1033,1029,1032],[1048,1044,1033],[998,1035,1034],[1024,1034,1035],[998,1036,1035],[998,1002,1036],[1002,1038,1036],[1036,1037,1035],[1036,1038,1037],[1002,1039,1038],[1038,1039,1041],[1005,1039,1002],[1039,1040,1043],[1006,1040,1039],[1038,1041,1037],[1039,1042,1041],[1039,1043,1042],[1024,1035,1081],[1035,1037,1086],[1041,1087,1037],[1041,1042,1087],[1043,1095,1042],[1045,1046,185],[1046,1047,185],[1052,1053,185],[1047,1052,185],[1053,1054,185],[1055,633,185],[1054,1055,185],[207,647,991],[991,1641,993],[993,1651,1001],[1001,1651,1004],[1004,1654,1006],[1006,1654,1040],[1045,1044,1049],[1049,1044,1048],[1046,1045,1050],[1050,1045,1049],[1047,1046,1051],[1051,1046,1050],[1056,1047,1051],[1052,1047,1056],[1101,1053,1052],[1101,1052,1056],[1103,1054,1053],[1055,1054,1105],[1040,1711,1043],[1059,1013,1064],[1014,1059,1057],[1057,1059,1060],[1061,1057,1060],[1058,1057,1061],[1073,1058,1061],[1065,1064,1013],[1062,1066,1065],[1062,1063,1066],[1065,1059,1064],[1065,1066,1059],[1066,1068,1059],[1068,1060,1059],[1063,1068,1066],[1068,1076,1060],[1063,1067,1068],[1067,1076,1068],[1074,1017,1018],[1018,1058,1073],[1069,1017,1074],[1074,1018,1073],[1067,1070,1076],[1070,1071,1076],[1071,1072,1078],[1090,1061,1060],[1075,1069,1074],[1090,1073,1061],[1090,1074,1073],[1076,1077,1060],[1077,1078,1060],[1071,1077,1076],[1078,1090,1060],[1077,1071,1078],[1072,1081,1078],[1024,1081,1072],[1030,1069,1079],[1080,1030,1079],[1031,1030,1080],[1032,1031,1080],[1088,1032,1080],[1048,1033,1085],[1033,1032,1091],[1097,1048,1085],[1085,1033,1091],[1079,1069,1075],[1080,1079,1082],[1082,1079,1075],[1090,1075,1074],[1088,1080,1082],[1090,1082,1075],[1081,1086,1084],[1081,1083,1078],[1081,1084,1083],[1086,1087,1089],[1083,1090,1078],[1083,1084,1090],[1086,1089,1084],[1032,1088,1091],[1097,1085,1093],[1085,1091,1092],[1093,1085,1092],[1087,1094,1089],[1087,1095,1094],[1035,1086,1081],[1037,1087,1086],[1042,1095,1087],[1095,1043,1096],[1090,1088,1082],[1084,1089,1090],[1091,1088,1090],[1094,1091,1090],[1094,1092,1091],[1089,1094,1090],[1094,1095,1092],[1095,1093,1092],[1095,1096,1093],[1049,1048,1097],[1050,1049,1098],[1098,1049,1097],[1099,1050,1098],[1051,1050,1099],[1056,1051,1100],[1100,1051,1099],[1056,1100,1102],[1098,1097,1106],[1099,1098,1107],[1106,1097,1093],[1107,1098,1106],[1100,1099,1108],[1108,1099,1107],[1100,1109,1102],[1109,1100,1108],[1103,1053,1101],[1101,1056,1102],[1104,1054,1103],[1105,1054,1104],[1110,1101,1102],[1110,1103,1101],[1109,1110,1102],[1110,1111,1103],[1111,1104,1103],[1111,1112,1104],[1112,1105,1104],[1112,1743,1105],[1043,1785,1096],[1106,1093,1096],[1107,1106,1096],[1108,1107,1096],[1110,1109,1096],[1111,1110,1096],[1109,1108,1096],[1112,1111,1096],[1743,1112,1096],[1113,317,316],[1114,317,1113],[1117,1113,316],[1118,1114,1113],[262,1128,1126],[1128,262,1134],[1115,318,1114],[1119,1114,1118],[1119,1115,1114],[1116,1113,1117],[1120,1118,1113],[1116,1120,1113],[1116,1117,1127],[1134,262,1245],[1127,1117,1126],[1118,1120,1130],[1119,1118,1130],[1185,323,1122],[325,319,1121],[319,1115,1121],[1121,1115,1123],[1124,325,1121],[1122,325,1124],[1185,1122,1124],[1123,1115,1119],[1125,1124,1121],[1123,1125,1121],[1123,1119,1137],[1137,1119,1130],[1125,1123,1139],[1190,1124,1138],[1125,1138,1124],[1131,1116,1127],[1120,1116,1131],[1127,1126,1129],[1126,1128,1129],[1131,1127,1135],[1135,1127,1129],[1132,1120,1131],[1120,1132,1130],[1128,1133,1129],[1133,1128,1134],[1135,1129,1247],[1133,1134,1246],[1247,1129,1133],[1136,1132,1131],[1136,1131,1135],[1248,1135,1247],[1136,1135,1248],[1139,1123,1137],[1141,1137,1130],[1132,1141,1130],[1139,1137,1143],[1143,1137,1141],[1140,1125,1139],[1138,1125,1140],[1144,1140,1139],[1141,1132,1142],[1132,1136,1142],[1257,1143,1141],[1142,1257,1141],[1144,1139,1143],[1199,1140,1144],[1258,1144,1143],[1257,1258,1143],[1327,1199,1144],[351,1146,1147],[350,1145,1146],[352,1149,1145],[1145,1148,1146],[1145,1149,1148],[333,346,1251],[1146,1148,1151],[353,1150,1149],[353,358,1150],[358,1157,1150],[1149,1150,1148],[1148,1150,1153],[1150,1157,1154],[346,351,1251],[1146,1151,1147],[1148,1153,1151],[262,1251,1245],[1147,1151,1166],[1151,1153,1152],[1150,1154,1153],[1153,1155,1152],[1153,1154,1155],[1154,1156,1155],[359,1158,1157],[360,1158,359],[1157,1162,1154],[1157,1158,1162],[1158,1159,1162],[360,1159,1158],[362,1160,1159],[1159,1161,1162],[1160,1161,1159],[1160,1208,1161],[1161,1208,1164],[1154,1162,1163],[1162,1165,1163],[1154,1163,1156],[1156,1163,1169],[1163,1165,1177],[1162,1161,1165],[1161,1164,1165],[1164,1212,1165],[1212,1180,1165],[351,1147,1251],[1151,1168,1166],[1166,1168,1171],[1147,1166,1251],[1152,1168,1151],[1152,1167,1168],[1168,1172,1171],[1168,1167,1172],[1167,1170,1172],[1152,1155,1167],[1155,1170,1167],[1156,1170,1155],[1156,1169,1170],[1170,1169,1175],[1166,1171,1251],[1171,1172,1173],[1172,1170,1174],[1172,1276,1173],[1172,1174,1276],[1174,1278,1276],[1170,1175,1174],[1174,1175,1176],[1175,1178,1176],[1174,1176,1278],[1176,1182,1279],[1163,1177,1169],[1169,1177,1178],[1169,1178,1175],[1177,1179,1178],[1179,1183,1178],[1165,1179,1177],[1165,1180,1179],[1180,1181,1179],[1179,1181,1183],[1180,1225,1181],[1178,1183,1182],[1178,1182,1176],[1182,1183,1289],[1181,1184,1183],[1181,1228,1184],[1184,1289,1183],[1187,379,377],[1185,1187,377],[1187,1185,1190],[1187,1188,379],[1188,1186,379],[1189,1187,1190],[1189,1188,1187],[1194,1188,1189],[1190,1185,1124],[1198,1190,1138],[1189,1190,1198],[1191,1186,1192],[1188,1192,1186],[1195,1191,1192],[1195,1193,1191],[1193,1195,1391],[1194,1192,1188],[1196,1195,1192],[1194,1189,1205],[1194,1196,1192],[1195,1203,1391],[1196,1203,1195],[1197,1198,1138],[1197,1138,1140],[1197,1201,1198],[1205,1189,1198],[1205,1198,1201],[1199,1197,1140],[1199,1200,1197],[1200,1201,1197],[1202,1201,1200],[1333,1201,1202],[1196,1194,1204],[1204,1194,1205],[1397,1196,1204],[1203,1196,1397],[1397,1204,1400],[1204,1205,1207],[1206,1205,1201],[1207,1205,1206],[1333,1206,1201],[1207,1206,1333],[1400,1204,1207],[1400,1207,1335],[362,407,1160],[407,1208,1160],[407,1209,1208],[1208,1211,1164],[1208,1209,1211],[416,1215,1209],[1209,1215,1210],[1210,1211,1209],[1215,1217,1210],[1164,1211,1212],[1211,1210,1213],[1211,1213,1212],[1212,1213,1180],[1210,1214,1213],[1210,1217,1214],[1217,1221,1214],[1213,1214,1226],[1214,1221,1234],[1215,1216,1217],[1217,1216,1218],[1216,1219,1218],[1216,419,1219],[419,1220,1219],[1219,1220,1222],[1217,1218,1221],[1221,1218,1222],[1218,1219,1222],[1221,1222,1234],[1222,1223,1234],[1220,1224,1222],[1222,1224,1223],[1223,1224,1237],[1224,1238,1237],[1180,1213,1225],[1213,1226,1225],[1181,1225,1228],[1226,1229,1225],[1214,1234,1226],[1226,1234,1227],[1234,1235,1227],[1226,1227,1229],[1235,1231,1227],[1225,1229,1228],[1228,1230,1184],[1229,1230,1228],[1229,1232,1230],[1229,1227,1232],[1227,1231,1232],[1232,1233,1352],[1231,1233,1232],[1234,1223,1235],[1223,1237,1235],[1235,1237,1236],[1235,1236,1231],[1237,1238,1239],[1238,1240,1239],[1237,1239,1236],[1239,1243,1236],[1239,1240,1243],[1231,1236,1241],[1231,1241,1233],[1236,1243,1241],[1243,1242,1241],[1233,1241,1353],[1241,1242,1353],[1243,1244,1242],[1240,1244,1243],[1242,1244,1361],[1244,1363,1361],[1246,1134,1245],[1247,1133,1249],[1133,1246,1249],[1246,1245,1250],[1245,1251,1250],[1253,1246,1250],[1246,1253,1249],[1254,1248,1247],[1249,1254,1247],[1251,1252,1250],[1252,1253,1250],[1253,1252,1264],[1255,1249,1253],[1254,1249,1255],[1265,1255,1253],[1257,1142,1260],[1136,1256,1142],[1256,1136,1248],[1260,1142,1256],[1256,1248,1261],[1248,1254,1261],[1262,1260,1256],[1258,1257,1259],[1327,1144,1258],[1259,1257,1260],[1330,1327,1258],[1259,1330,1258],[1261,1254,1268],[1262,1256,1261],[1254,1255,1268],[1262,1261,1270],[1270,1261,1268],[1263,1330,1259],[1259,1260,1262],[1263,1259,1262],[1271,1263,1262],[1252,1300,1264],[1265,1253,1264],[1300,1266,1264],[1266,1265,1264],[1266,1267,1265],[1267,1266,1467],[1268,1255,1269],[1269,1255,1265],[1270,1268,1272],[1269,1265,1273],[1272,1268,1269],[1270,1271,1262],[1340,1263,1271],[1271,1270,1274],[1274,1270,1272],[1343,1340,1271],[1265,1267,1273],[1272,1269,1275],[1275,1269,1273],[1267,1476,1273],[1476,1267,1467],[1461,1275,1273],[1274,1272,1275],[1343,1271,1274],[1462,1274,1275],[1462,1343,1274],[1171,1173,1251],[1173,1277,1251],[1173,1276,1277],[1276,1278,1280],[1276,1280,1277],[1278,1281,1280],[1278,1176,1279],[1278,1279,1281],[1279,1284,1281],[1279,1288,1284],[1277,1298,1251],[1298,1252,1251],[1277,1282,1298],[1277,1280,1282],[1280,1281,1283],[1280,1283,1282],[1281,1286,1283],[1284,1286,1281],[1284,1285,1286],[1288,1285,1284],[1288,1292,1285],[1285,1287,1286],[1285,1292,1287],[1287,1292,1304],[1292,1294,1304],[1182,1288,1279],[1182,1289,1288],[1288,1289,1293],[1289,1290,1293],[1289,1184,1291],[1230,1291,1184],[1289,1291,1290],[1296,1293,1290],[1290,1291,1296],[1288,1293,1292],[1292,1293,1294],[1295,1294,1293],[1293,1296,1295],[1351,1296,1291],[1296,1355,1297],[1296,1297,1295],[1355,1317,1297],[1300,1252,1298],[1282,1299,1298],[1298,1299,1307],[1300,1298,1307],[1282,1283,1302],[1283,1303,1302],[1283,1286,1301],[1283,1301,1303],[1282,1302,1299],[1302,1303,1310],[1301,1309,1303],[1301,1305,1309],[1286,1287,1301],[1287,1305,1301],[1287,1304,1305],[1294,1306,1304],[1305,1306,1314],[1304,1306,1305],[1307,1299,1308],[1299,1302,1308],[1464,1300,1307],[1302,1310,1308],[1303,1311,1310],[1303,1309,1311],[1305,1313,1309],[1310,1466,1308],[1310,1311,1466],[1309,1313,1311],[1313,1465,1311],[1266,1300,1312],[1464,1312,1300],[1467,1266,1312],[1305,1314,1313],[1306,1315,1314],[1315,1320,1314],[1314,1470,1313],[1314,1320,1470],[1320,1471,1470],[1294,1295,1315],[1294,1315,1306],[1295,1316,1315],[1295,1317,1316],[1316,1320,1315],[1297,1317,1295],[1317,1318,1319],[1355,1318,1317],[1317,1319,1316],[1319,1318,1323],[1371,1323,1318],[1316,1321,1320],[1316,1319,1321],[1320,1322,1471],[1320,1321,1322],[1321,1324,1322],[1319,1323,1321],[1321,1323,1324],[1323,1377,1325],[1324,1325,1480],[1323,1325,1324],[1325,1326,1480],[1328,1199,1327],[1200,1199,1328],[1330,1331,1327],[1331,1328,1327],[1202,1200,1329],[1329,1200,1328],[1332,1329,1328],[1334,1202,1329],[1331,1330,1339],[1339,1330,1263],[1331,1332,1328],[1336,1329,1332],[1332,1331,1342],[1342,1331,1339],[1342,1336,1332],[1334,1333,1202],[1337,1333,1334],[1335,1207,1333],[1337,1335,1333],[1336,1334,1329],[1337,1334,1336],[1338,1337,1336],[1431,1337,1338],[1341,1263,1340],[1341,1339,1263],[1342,1339,1345],[1345,1339,1341],[1347,1342,1345],[1344,1340,1343],[1341,1340,1344],[1487,1343,1462],[1487,1344,1343],[1345,1341,1346],[1346,1341,1344],[1346,1344,1488],[1349,1345,1346],[1342,1347,1336],[1347,1348,1336],[1348,1338,1336],[1350,1348,1347],[1432,1338,1348],[1349,1347,1345],[1349,1350,1347],[1435,1348,1350],[1349,1494,1350],[1435,1350,1494],[1230,1351,1291],[1230,1232,1351],[1232,1352,1351],[1352,1357,1351],[1233,1353,1352],[1353,1354,1352],[1352,1354,1357],[1351,1355,1296],[1351,1357,1355],[1355,1357,1356],[1357,1359,1356],[1355,1356,1318],[1356,1374,1371],[1356,1359,1374],[1354,1359,1357],[1354,1358,1359],[1358,1374,1359],[1358,1375,1374],[1358,1366,1375],[1353,1242,1360],[1353,1360,1354],[1360,1361,1354],[1242,1361,1360],[1354,1361,1362],[1354,1362,1358],[1361,1364,1362],[1364,1366,1362],[1361,1363,1364],[1363,1365,1364],[1364,1365,1368],[1362,1366,1358],[1366,1367,1375],[1366,1368,1367],[1364,1368,1366],[1365,1369,1368],[1368,1370,1367],[1368,1369,1370],[1369,1384,1370],[1356,1371,1318],[1374,1372,1371],[1372,1374,1373],[1372,1323,1371],[1372,1373,1377],[1374,1375,1373],[1375,1381,1376],[1375,1376,1373],[1381,1382,1376],[1372,1377,1323],[1373,1378,1377],[1377,1326,1325],[1377,1378,1326],[1376,1378,1373],[1378,1376,1379],[1382,1379,1376],[1375,1367,1381],[1367,1380,1381],[1367,1370,1380],[1381,1380,1382],[1383,1382,1380],[1383,1385,1382],[1382,1385,1389],[1370,1383,1380],[1370,1384,1383],[1383,1384,1387],[1383,1387,1385],[1385,1387,1386],[1385,1386,1389],[1387,1388,1386],[1382,1389,1379],[1379,1389,1501],[1389,1386,1502],[1386,1388,1502],[1390,446,1193],[1391,1390,1193],[1393,447,1390],[1392,1393,1390],[1392,1390,1391],[1398,1391,1203],[1392,1391,1398],[1395,1393,1392],[1395,1392,1398],[452,448,1393],[1394,452,1393],[1396,1394,1393],[1406,452,1394],[464,452,1406],[1396,1393,1395],[1396,1395,1402],[1408,1406,1394],[1408,1394,1396],[1408,1396,1402],[1398,1203,1397],[1397,1399,1398],[1399,1395,1398],[1401,1399,1397],[1404,1399,1401],[1397,1400,1401],[1403,1402,1395],[1399,1403,1395],[1403,1405,1402],[1405,1417,1402],[1404,1403,1399],[1426,1403,1404],[1405,1403,1426],[1442,1405,1426],[465,464,1406],[1407,465,1406],[469,465,1407],[1409,1406,1408],[1409,1407,1406],[1413,1407,1409],[1409,1408,1416],[1413,1409,1416],[1410,469,1407],[1412,469,1410],[1412,1411,469],[1790,1411,1412],[1413,1410,1407],[1412,1410,1413],[1414,1412,1413],[1791,1412,1414],[1414,1413,1419],[1415,1408,1402],[1416,1408,1415],[1417,1415,1402],[1418,1416,1415],[1418,1415,1417],[1417,1405,1442],[1442,1443,1417],[1420,1416,1418],[1443,1418,1417],[1443,1447,1418],[1419,1413,1416],[1420,1419,1416],[1797,1414,1419],[1797,1419,1799],[1421,1419,1420],[1447,1420,1418],[1447,1448,1420],[1799,1419,1421],[1448,1421,1420],[1824,1799,1421],[1448,1824,1421],[419,1881,1220],[1220,1889,1224],[1889,1238,1224],[1238,1900,1240],[1240,1902,1244],[1244,1907,1363],[1422,1400,1335],[1401,1400,1422],[1337,1424,1335],[1424,1422,1335],[1423,1401,1422],[1423,1404,1401],[1425,1423,1422],[1424,1337,1431],[1424,1425,1422],[1425,1424,1433],[1433,1424,1431],[1427,1404,1423],[1427,1426,1404],[1428,1426,1427],[1425,1429,1423],[1427,1423,1429],[1430,1427,1429],[1437,1429,1425],[1437,1430,1429],[1428,1427,1445],[1445,1427,1430],[1454,1445,1430],[1431,1338,1432],[1434,1431,1432],[1434,1433,1431],[1438,1433,1434],[1435,1432,1348],[1435,1436,1432],[1436,1435,1572],[1436,1434,1432],[1436,1439,1434],[1437,1425,1433],[1438,1437,1433],[1454,1430,1437],[1438,1440,1437],[1440,1454,1437],[1439,1438,1434],[1439,1441,1438],[1441,1440,1438],[1441,1589,1440],[1442,1426,1428],[1444,1443,1442],[1444,1442,1428],[1449,1443,1444],[1444,1428,1445],[1446,1444,1445],[1449,1444,1451],[1451,1444,1446],[1449,1447,1443],[1448,1447,1450],[1450,1447,1449],[1824,1448,1452],[1452,1448,1450],[1450,1449,1451],[1452,1450,1453],[1453,1450,1451],[1454,1455,1445],[1455,1446,1445],[1455,1454,1456],[1455,1457,1446],[1456,1454,1440],[1589,1456,1440],[1589,1591,1456],[1459,1455,1456],[1595,1459,1456],[1595,1456,1591],[1457,1451,1446],[1457,1458,1451],[1457,1455,1459],[1458,1453,1451],[1460,1458,1457],[1460,1457,1459],[1598,1459,1595],[1838,1458,1460],[1598,1460,1459],[2140,1460,1598],[2023,1365,1363],[1365,2025,1369],[2029,1384,1369],[1384,2042,1387],[1387,2046,1388],[1476,1461,1273],[1461,1463,1275],[1463,1462,1275],[1463,1461,1478],[1311,1465,1466],[1474,1308,1466],[1307,1308,1528],[1467,1312,1517],[1312,1464,1518],[1313,1469,1465],[1465,1468,1466],[1465,1469,1468],[1469,1473,1468],[1313,1470,1469],[1470,1472,1469],[1470,1471,1472],[1471,1479,1472],[1469,1472,1473],[1466,1468,1474],[1468,1475,1474],[1468,1473,1475],[1472,1479,1484],[1472,1481,1473],[1477,1476,1467],[1477,1461,1476],[1478,1461,1477],[1477,1467,1482],[1322,1479,1471],[1322,1480,1479],[1322,1324,1480],[1480,1326,1486],[1479,1480,1485],[1479,1485,1484],[1326,1506,1486],[1480,1486,1485],[1464,1307,1528],[1308,1474,1527],[1517,1312,1518],[1464,1528,1516],[1464,1516,1518],[1473,1520,1475],[1474,1475,1519],[1472,1484,1481],[1473,1481,1521],[1520,1519,1475],[1521,1520,1473],[1484,1522,1481],[1481,1522,1521],[1482,1467,1517],[1483,1477,1482],[1478,1477,1483],[1539,1478,1483],[1485,1486,1525],[1486,1506,1526],[1484,1485,1524],[1524,1522,1484],[1485,1525,1524],[1506,1541,1526],[1486,1526,1525],[1489,1487,1462],[1489,1462,1463],[1488,1344,1487],[1488,1493,1346],[1488,1487,1489],[1491,1488,1489],[1478,1490,1463],[1490,1489,1463],[1492,1491,1489],[1490,1492,1489],[1493,1349,1346],[1493,1488,1491],[1493,1495,1349],[1495,1494,1349],[1496,1493,1491],[1498,1496,1491],[1491,1492,1498],[1499,1496,1498],[1495,1493,1497],[1497,1493,1496],[1575,1495,1497],[1499,1497,1496],[1582,1497,1499],[1326,1378,1506],[1378,1379,1500],[1379,1501,1500],[1378,1500,1506],[1389,1502,1501],[1388,1504,1502],[1388,1503,1504],[1501,1502,1511],[1502,1512,1509],[1512,1502,1505],[1504,1505,1502],[1490,1478,1539],[1492,1490,1540],[1540,1490,1539],[1546,1492,1540],[1506,1500,1507],[1500,1501,1508],[1501,1510,1508],[1506,1507,1541],[1508,1507,1500],[1508,1515,1507],[1492,1546,1498],[1546,1547,1498],[1547,1499,1498],[1547,1609,1499],[1501,1511,1510],[1502,1509,1511],[1588,1511,1509],[1512,1588,1509],[1510,1513,1508],[1513,1514,1508],[1514,1515,1508],[1308,1527,1528],[1531,1517,1518],[1530,1518,1516],[1474,1519,1527],[1519,1520,1527],[1520,1521,1527],[1523,1482,1517],[1483,1482,1523],[1539,1483,1532],[1534,1523,1517],[1532,1483,1523],[1526,1543,1525],[1522,1566,1521],[1521,1566,1527],[1524,1566,1522],[1525,1566,1524],[1531,1534,1517],[1528,1529,1516],[1529,1530,1516],[1530,1531,1518],[1535,1530,1529],[1537,1529,1528],[1527,1556,1528],[1535,1531,1530],[1533,1532,1523],[1534,1536,1523],[1536,1533,1523],[1554,1532,1533],[1537,1535,1529],[1538,1537,1528],[1556,1538,1528],[1557,1556,1527],[1559,1557,1527],[1567,1558,1527],[1558,1560,1527],[1560,1559,1527],[1540,1539,1552],[1539,1532,1552],[1546,1540,1553],[1553,1540,1552],[1541,1542,1526],[1542,1543,1526],[1543,1544,1525],[1507,1548,1541],[1541,1548,1542],[1515,1548,1507],[1549,1543,1542],[1544,1545,1525],[1545,1563,1525],[1563,1564,1525],[1550,1544,1543],[1564,1565,1525],[1562,1547,1546],[1614,1609,1547],[1562,1614,1547],[1548,1549,1542],[1549,1550,1543],[1550,1551,1544],[1551,1545,1544],[1532,1554,1552],[1561,1546,1553],[1555,1553,1552],[1554,1555,1552],[1555,1561,1553],[1621,1533,1536],[1566,1567,1527],[1565,1566,1525],[1623,1534,1531],[1535,1624,1531],[1622,1536,1534],[1537,1624,1535],[1570,1556,1557],[1560,1568,1559],[1559,1569,1557],[1561,1562,1546],[1619,1555,1554],[1620,1554,1533],[1618,1561,1555],[1558,1571,1560],[1567,1571,1558],[1569,1570,1557],[1568,1569,1559],[1571,1568,1560],[1572,1435,1494],[1574,1494,1495],[1572,1494,1574],[1576,1572,1574],[1578,1439,1436],[1573,1436,1572],[1578,1436,1573],[1573,1572,1576],[1578,1573,1576],[1575,1574,1495],[1575,1497,1582],[1575,1577,1574],[1577,1576,1574],[1577,1584,1576],[1579,1441,1439],[1579,1439,1578],[1579,1578,1580],[1579,1589,1441],[1590,1589,1579],[1581,1590,1579],[1580,1578,1576],[1584,1580,1576],[1581,1579,1580],[1586,1581,1580],[1584,1586,1580],[1575,1582,1577],[1582,1583,1577],[1583,1584,1577],[1609,1582,1499],[1610,1583,1582],[1584,1583,1585],[1586,1584,1585],[1601,1586,1585],[1583,1613,1585],[1611,1601,1585],[1504,1587,1505],[1587,1512,1505],[1587,1588,1512],[1589,1592,1591],[1592,1589,1590],[1596,1595,1591],[1592,1596,1591],[1593,1590,1581],[1592,1590,1593],[1600,1593,1581],[1594,1592,1593],[1596,1592,1594],[1602,1594,1593],[1597,1598,1595],[1596,1597,1595],[1597,2141,1598],[1599,1596,1594],[1597,1596,1599],[1604,1599,1594],[2144,1597,1599],[2141,1597,2144],[1605,2144,1599],[1586,1600,1581],[1600,1586,1601],[1603,1600,1601],[1600,1602,1593],[1603,1602,1600],[1606,1602,1603],[1625,1603,1601],[1607,1606,1603],[1625,1607,1603],[1602,1604,1594],[1604,1602,1606],[1608,1604,1606],[1604,1605,1599],[1608,1605,1604],[2154,1605,1608],[1608,1606,1607],[2155,1608,1607],[1388,2204,1503],[1503,2205,1504],[1504,2175,1587],[1511,2212,1510],[1588,2211,1511],[1510,2212,1513],[1513,2213,1514],[1514,2214,1515],[1587,2210,1588],[1609,1610,1582],[1610,1613,1583],[1615,1610,1609],[1615,1609,1614],[1610,1615,1613],[1613,1612,1585],[1612,1611,1585],[1616,1614,1562],[1617,1562,1561],[1616,1615,1614],[1617,1616,1562],[1618,1617,1561],[1620,1619,1554],[1621,1620,1533],[1619,1618,1555],[1623,1622,1534],[1624,1623,1531],[1622,1621,1536],[1537,2191,1624],[2294,1537,1538],[1611,1625,1601],[2176,1607,1625],[1615,2179,1613],[1515,2215,1548],[1548,2247,1549],[1549,2249,1550],[1550,2250,1551],[1551,2250,1545],[2177,1625,1611],[2178,1611,1612],[2179,1612,1613],[2182,1615,1616],[1545,2251,1563],[1563,2261,1564],[1564,2262,1565],[2263,1566,1565],[1556,2278,1538],[1566,2263,1567],[1570,2268,1556],[2267,1570,1569],[1568,2266,1569],[1567,2264,1571],[2265,1568,1571],[1617,2183,1616],[2184,1617,1618],[1619,2185,1618],[1620,2186,1619],[1621,2188,1620],[2189,1621,1622],[1623,2190,1622],[1624,2190,1623],[1626,633,1055],[647,1638,991],[1638,1641,991],[1641,1651,993],[1651,1654,1004],[1627,633,1626],[1628,633,1627],[1630,633,1628],[1631,633,1630],[1633,633,1632],[1632,633,1631],[1626,1055,1738],[1627,1626,1738],[1630,1628,1629],[1628,1627,1737],[1629,1628,1737],[1654,1708,1040],[1708,1711,1040],[1711,1785,1043],[1631,1630,1634],[1632,1631,1635],[1634,1630,1629],[1635,1631,1634],[1633,1632,1636],[1636,1632,1635],[1704,1633,1636],[1637,633,1699],[1700,633,1633],[1698,633,1700],[1699,633,1698],[1661,1637,1699],[1664,1661,1699],[648,1639,1638],[647,648,1638],[648,1640,1639],[1638,1639,1641],[1639,1642,1641],[1639,1640,1642],[1640,1644,1643],[1640,1643,1642],[1641,1642,1651],[1642,1643,1652],[1642,1652,1651],[1643,1645,1653],[1643,1653,1652],[1644,1646,1645],[1644,1645,1643],[1646,1649,1645],[1646,1647,1649],[1649,1647,1650],[1645,1649,1648],[1645,1648,1653],[1650,1673,1658],[1649,1658,1648],[1649,1650,1658],[1651,1655,1654],[1651,1652,1655],[1652,1653,1655],[1653,1656,1655],[1653,1657,1656],[1654,1655,1708],[1656,1659,1710],[1655,1656,1709],[1653,1648,1657],[1648,1658,1657],[1657,1658,1660],[1658,1686,1660],[1659,1657,1660],[1657,1659,1656],[1686,1688,1660],[1660,1688,1716],[1637,1662,633],[1663,1637,1661],[1663,1662,1637],[1679,655,1662],[1679,1662,1663],[1666,1663,1661],[1684,1679,1663],[1663,1666,1694],[1684,1663,1694],[1665,1664,1702],[1664,1666,1661],[1665,1668,1664],[1668,1666,1664],[1669,1666,1668],[1669,1694,1666],[1667,1668,1665],[1723,1668,1667],[1670,1668,1723],[1670,1669,1668],[1697,1669,1670],[1697,1670,1725],[672,1671,1647],[672,675,1671],[1647,1671,1650],[675,1672,1671],[674,1675,1672],[1671,1672,1674],[1672,1675,1674],[1675,1680,1674],[1671,1673,1650],[1671,1674,1673],[1673,1674,1685],[1674,1687,1685],[1674,1680,1687],[680,1676,1675],[1675,1676,1680],[1677,1679,1678],[1677,1678,1682],[1676,1677,1682],[1676,1681,1680],[1676,1682,1681],[1680,1681,1687],[1682,1678,1683],[1678,1679,1683],[1679,1684,1683],[1682,1683,1681],[1681,1683,1692],[1683,1684,1693],[1658,1673,1686],[1673,1685,1686],[1686,1685,1688],[1685,1687,1689],[1687,1690,1689],[1687,1691,1690],[1685,1689,1688],[1688,1689,1731],[1689,1733,1731],[1689,1690,1733],[1733,1690,1696],[1687,1681,1691],[1681,1692,1691],[1691,1692,1695],[1683,1693,1692],[1693,1684,1694],[1692,1693,1695],[1693,1694,1669],[1691,1696,1690],[1691,1695,1696],[1695,1735,1696],[1695,1693,1697],[1693,1669,1697],[1697,1735,1695],[1697,1725,1735],[1700,1633,1704],[1698,1700,1705],[1699,1698,1706],[1701,1664,1699],[1702,1664,1701],[1703,1665,1702],[1701,1699,1706],[1706,1702,1701],[1705,1700,1704],[1706,1698,1705],[1706,1707,1702],[1707,1703,1702],[1751,1719,1703],[1707,1751,1703],[1751,1759,1719],[1709,1712,1711],[1655,1709,1708],[1708,1709,1711],[1656,1710,1709],[1709,1710,1712],[1710,1714,1713],[1710,1713,1712],[1710,1659,1714],[1659,1660,1714],[1660,1716,1714],[1714,1716,1717],[1688,1715,1716],[1716,1718,1717],[1716,1715,1718],[1714,1717,1713],[1711,1712,1786],[1712,1713,1787],[1717,1758,1713],[1717,1718,1752],[1719,1665,1703],[1667,1665,1719],[1720,1667,1719],[1721,1667,1720],[1724,1667,1722],[1722,1667,1721],[1728,1724,1722],[1726,1724,1729],[1729,1724,1728],[1730,1726,1729],[1724,1723,1667],[1670,1723,1726],[1726,1723,1724],[1736,1735,1771],[1735,1725,1769],[1725,1670,1775],[1720,1719,1759],[1727,1720,1759],[1721,1720,1727],[1722,1721,1764],[1721,1727,1777],[1734,1763,1762],[1728,1722,1765],[1729,1728,1765],[1765,1722,1764],[1768,1730,1729],[1770,1726,1730],[1770,1670,1726],[1735,1769,1771],[1736,1771,1763],[1725,1775,1769],[1670,1770,1775],[1688,1731,1715],[1731,1732,1715],[1715,1732,1718],[1731,1734,1732],[1733,1734,1731],[1733,1696,1736],[1733,1736,1734],[1696,1735,1736],[1732,1734,1762],[1732,1761,1718],[1734,1736,1763],[1732,1762,1761],[1738,1055,1105],[1737,1627,1738],[1634,1629,1739],[1739,1629,1737],[1744,1737,1738],[1743,1738,1105],[1743,1744,1738],[1745,1739,1737],[1744,1745,1737],[1745,1746,1739],[1635,1634,1740],[1740,1634,1739],[1741,1635,1740],[1636,1635,1741],[1704,1636,1753],[1742,1636,1741],[1753,1636,1742],[1746,1740,1739],[1747,1740,1746],[1747,1741,1740],[1748,1741,1747],[1742,1741,1748],[1753,1742,1749],[1749,1742,1748],[1785,1743,1096],[1785,1744,1743],[1785,1745,1744],[1785,1746,1745],[1785,1747,1746],[1785,1748,1747],[1785,1749,1748],[1705,1704,1753],[1706,1705,1750],[1750,1705,1753],[1788,1706,1750],[1707,1706,1788],[1755,1751,1707],[1759,1751,1754],[1750,1753,1782],[1782,1753,1749],[1788,1750,1783],[1783,1750,1782],[1755,1707,1788],[1754,1751,1755],[1754,1755,1784],[1776,1754,1784],[1777,1776,1784],[1758,1752,1757],[1761,1757,1752],[1756,1757,1784],[1758,1756,1787],[1758,1757,1756],[1757,1779,1784],[1711,1786,1785],[1712,1787,1786],[1717,1752,1758],[1718,1761,1752],[1713,1758,1787],[1760,1727,1759],[1764,1721,1777],[1777,1727,1760],[1760,1759,1776],[1778,1764,1777],[1761,1762,1779],[1762,1763,1780],[1763,1781,1780],[1767,1729,1765],[1768,1729,1767],[1730,1768,1773],[1765,1764,1766],[1767,1765,1766],[1766,1764,1778],[1773,1770,1730],[1781,1772,1767],[1771,1781,1763],[1771,1769,1772],[1769,1774,1772],[1771,1772,1781],[1774,1768,1767],[1775,1773,1768],[1775,1770,1773],[1774,1775,1768],[1772,1774,1767],[1769,1775,1774],[1776,1759,1754],[1778,1777,1784],[1766,1778,1784],[1777,1760,1776],[1767,1766,1784],[1779,1767,1784],[1761,1779,1757],[1762,1780,1779],[1779,1780,1767],[1780,1781,1767],[1784,1788,1783],[1786,1782,1749],[1785,1786,1749],[1787,1783,1782],[1786,1787,1782],[1787,1784,1783],[1755,1788,1784],[1787,1756,1784],[1789,1411,1790],[743,1789,1793],[1793,1789,1790],[1791,1790,1412],[1792,1790,1791],[1792,1793,1790],[1792,1791,1798],[748,743,1793],[1794,748,1793],[749,748,1794],[1805,749,1794],[1795,1793,1792],[1795,1794,1793],[1795,1792,1801],[1796,1794,1795],[1805,1794,1807],[1807,1794,1796],[1796,1795,1802],[1807,1796,1802],[1797,1791,1414],[1798,1791,1797],[1801,1792,1798],[1800,1798,1797],[1800,1797,1799],[1825,1800,1799],[1824,1825,1799],[1803,1798,1800],[1829,1803,1800],[1825,1829,1800],[1802,1795,1801],[1803,1801,1798],[1802,1801,1804],[1804,1815,1802],[1804,1801,1803],[1830,1804,1803],[1829,1830,1803],[1815,1804,1831],[1830,1831,1804],[867,1881,419],[1881,1889,1220],[1889,1900,1238],[1900,1902,1240],[1902,1905,1244],[1905,1907,1244],[763,749,1805],[1806,763,1805],[1806,1805,1808],[764,763,1806],[1809,764,1806],[1808,1805,1807],[1808,1807,1813],[1811,1806,1808],[1811,1808,1814],[1811,1809,1806],[1810,767,1809],[1810,1809,1812],[1865,1810,1812],[1812,1809,1811],[1818,1811,1814],[1812,1811,1818],[1865,1812,1866],[1819,1812,1818],[1866,1812,1819],[1813,1807,1802],[1815,1813,1802],[1815,1816,1813],[1814,1808,1813],[1816,1814,1813],[1816,1821,1814],[1816,1815,1844],[1844,1815,1831],[1817,1821,1816],[1817,1816,1844],[1821,1818,1814],[1821,1820,1818],[1820,1819,1818],[1820,1866,1819],[1822,1820,1821],[1822,1821,1817],[1823,1820,1822],[1849,1823,1822],[1827,1825,1824],[1827,1824,1452],[1826,1829,1825],[1826,1825,1827],[1827,1452,1828],[1828,1452,1453],[1826,1827,1828],[1834,1826,1828],[1832,1830,1829],[1833,1831,1830],[1832,1829,1826],[1833,1830,1832],[1832,1826,1834],[1835,1832,1834],[1833,1832,1835],[1458,1836,1453],[1836,1828,1453],[1836,1458,1838],[1836,1837,1828],[1837,1834,1828],[1837,1836,1839],[1839,1836,1838],[1838,1460,2140],[2142,1838,2140],[2142,1839,1838],[2146,1839,2142],[1837,1840,1834],[1840,1835,1834],[1840,1837,1842],[1840,1841,1835],[1841,1840,1843],[1842,1837,1839],[2146,1842,1839],[1843,1840,1842],[2148,1843,1842],[2148,1842,2146],[1907,2023,1363],[2023,2025,1365],[2025,2029,1369],[2029,2042,1384],[2042,2044,1387],[2044,2046,1387],[2046,2204,1388],[1845,1844,1831],[1845,1831,1833],[1846,1817,1844],[1846,1844,1845],[1847,1833,1835],[1845,1833,1847],[1841,1847,1835],[1846,1845,1847],[1850,1846,1847],[1857,1850,1847],[1848,1822,1817],[1848,1817,1846],[1850,1848,1846],[1849,1822,1848],[1999,1823,1849],[1851,1849,1848],[1850,1851,1848],[1851,1850,1857],[1859,1851,1857],[1851,2002,1849],[2002,1851,2003],[2003,1851,1859],[1852,1847,1841],[1843,1854,1841],[1854,1852,1841],[1857,1847,1852],[1855,1852,1854],[1857,1852,1855],[1853,1854,1843],[2148,1853,1843],[1856,1855,1854],[1853,1856,1854],[1858,1859,1857],[1858,1857,1855],[2003,1859,1861],[1861,1859,1858],[1860,1858,1855],[1856,1860,1855],[1860,1861,1858],[2194,1861,1860],[1862,831,1810],[1865,1862,1810],[1864,1862,1865],[1864,1863,1862],[1868,839,1863],[1868,1863,1864],[1867,1864,1865],[1866,1867,1865],[1867,1870,1864],[1870,1868,1864],[1870,1867,1873],[1869,840,839],[1868,1869,839],[1869,1920,840],[1924,1920,1869],[1871,1868,1870],[1869,1868,1871],[1871,1870,1873],[1924,1869,1871],[1924,1871,1875],[1867,1866,1872],[1872,1866,1820],[1873,1867,1872],[1874,1873,1872],[1872,1820,1874],[1874,1820,1823],[1874,1823,1999],[1876,1873,1874],[2000,1874,1999],[1876,1874,2000],[1876,1871,1873],[1876,1878,1871],[1878,1875,1871],[1878,1936,1875],[1878,1876,1879],[1877,1876,2000],[1879,1876,1877],[1880,1878,1879],[1880,1936,1878],[1880,1879,2006],[867,1883,1881],[1881,1883,1882],[1882,1886,1881],[1883,1885,1882],[1884,1885,1883],[1884,1896,1885],[1886,1889,1881],[1882,1885,1886],[1886,1890,1889],[1887,1890,1886],[1885,1887,1886],[1885,1896,1887],[1896,1897,1887],[1888,1890,1887],[1887,1897,1888],[1889,1890,1900],[876,1891,1884],[1884,1891,1896],[1891,1892,1896],[1891,1894,1892],[878,1893,1891],[1893,1894,1891],[1893,935,1895],[1893,1895,1894],[1896,1892,1897],[1892,1898,1897],[1897,1911,1888],[1898,1913,1897],[1892,1894,1898],[1894,1895,1898],[1898,1895,1899],[1899,1895,1959],[1898,1899,1913],[1890,1888,1903],[1911,1903,1888],[1911,1904,1903],[1890,1901,1900],[1890,1903,1901],[1900,1901,1902],[1901,1906,1902],[1901,1903,1906],[1903,1904,1909],[1902,1906,1905],[1906,1908,1905],[1906,1909,1908],[1908,1907,1905],[1908,2027,1907],[1903,1909,1906],[1918,1909,1904],[1909,1910,1908],[1908,1910,2027],[1909,1918,1910],[1897,1913,1911],[1913,1912,1911],[1911,1912,1904],[1912,1918,1904],[1913,1914,1912],[1914,1916,1912],[1913,1915,1914],[1899,1915,1913],[1915,1899,1974],[1914,1915,1917],[1916,1918,1912],[1916,1919,1918],[1914,1917,1916],[1916,2033,1919],[2033,1916,1917],[2033,1917,2087],[1918,2034,1910],[1918,1919,2034],[1921,896,1920],[1924,1922,1920],[1922,1921,1920],[899,1921,1923],[906,899,1928],[1928,899,1923],[1923,1921,1922],[1928,1923,1931],[1925,1922,1924],[1875,1925,1924],[1926,1923,1922],[1925,1926,1922],[1931,1923,1926],[1926,1925,1938],[1931,1926,1943],[1943,1926,1938],[1927,906,1928],[1932,1928,1931],[1932,1927,1928],[909,1927,1929],[1930,908,909],[1930,909,1929],[1929,1927,1932],[1934,1930,1929],[1949,816,1947],[816,1949,1953],[1933,1932,1931],[1933,1931,1943],[1933,1929,1932],[1933,1934,1929],[1935,1930,1934],[1934,1933,1946],[816,1953,2070],[1935,1934,1946],[1947,1935,1946],[1937,1875,1936],[1925,1875,1937],[1939,1937,1936],[1938,1925,1937],[1944,1943,1938],[1938,1937,1941],[1941,1937,1940],[1941,1944,1938],[1939,1936,1880],[1940,1937,1939],[2060,1939,1880],[2061,1940,1939],[2060,2061,1939],[1942,1941,1940],[1944,1941,1951],[2061,1942,1940],[1951,1941,1942],[1945,1933,1943],[1944,1945,1943],[1950,1945,1944],[1946,1933,1945],[1947,1946,1948],[1946,1945,1948],[1948,1945,1950],[1949,1947,1948],[1950,1944,1951],[1950,1951,2068],[1948,1950,1952],[1952,1949,1948],[1953,1949,1952],[1952,1950,2068],[1953,1952,2071],[935,1954,1895],[935,1955,1954],[1954,1958,1895],[1957,1958,1954],[1956,1957,1955],[1955,1957,1954],[1956,1965,1960],[1956,1960,1957],[1895,1958,1959],[1959,1974,1899],[1959,1975,1974],[1958,1961,1959],[1959,1961,1975],[1957,1960,1958],[1960,1961,1958],[1960,1969,1962],[1961,1962,1978],[1960,1962,1961],[1963,1967,1965],[1964,1965,1956],[1964,1963,1965],[1965,1967,1970],[1963,1966,1967],[940,926,2074],[943,1968,1966],[1972,1967,1966],[1966,1968,1972],[1965,1969,1960],[1965,1970,1969],[1969,1986,1962],[1969,1987,1986],[1970,1987,1969],[1967,1972,1971],[943,940,2074],[1968,1973,1972],[1972,1991,1971],[2074,816,2070],[1968,943,2074],[1967,1971,1970],[1970,1971,1991],[1974,1975,1976],[1976,1915,1974],[1975,1977,1976],[1978,1977,1975],[1915,1976,1917],[1976,1977,1981],[1961,1978,1975],[1962,1980,1978],[1962,1986,1980],[1978,1979,1977],[1978,1980,1979],[1980,1984,1979],[1976,1981,1917],[1981,1982,1917],[1977,1983,1981],[1917,1982,2087],[1983,1982,1981],[1983,2090,1982],[1977,1979,1983],[1979,1984,1983],[1983,1985,2090],[1984,1985,1983],[1986,1987,1988],[1970,1991,1987],[1986,1988,1980],[1988,1993,1980],[1987,1992,1988],[1972,1989,1991],[1972,1973,1989],[1990,1989,1973],[1973,1968,2074],[1991,1992,1987],[1991,1989,1992],[1992,1989,1996],[1989,1990,1996],[1980,1993,1984],[1988,1992,1994],[1988,1994,1993],[1984,1993,1985],[1993,1995,1985],[1993,1994,1995],[1995,1994,2100],[1990,1973,2074],[1992,1997,1994],[1992,1996,1997],[1990,1998,1996],[1994,1997,2100],[1996,1998,1997],[2002,1999,1849],[2001,1999,2002],[2000,1999,2001],[2005,2000,2001],[2001,2002,2004],[2004,2002,2003],[2012,2001,2004],[2008,2001,2012],[2005,1877,2000],[1879,1877,2007],[2007,1877,2005],[2009,2007,2005],[2006,1879,2007],[2010,2006,2007],[2008,2005,2001],[2008,2009,2005],[2015,2008,2012],[2009,2008,2016],[2016,2008,2015],[2009,2010,2007],[2010,2009,2065],[2065,2009,2016],[2011,2004,2003],[1861,2011,2003],[2011,2012,2004],[2012,2011,2014],[2014,2015,2012],[2011,1861,2013],[2013,1861,2194],[2194,2196,2013],[2014,2011,2013],[2196,2014,2013],[2020,2014,2196],[2016,2015,2017],[2014,2019,2015],[2017,2015,2019],[2018,2065,2016],[2018,2016,2017],[2018,2017,2021],[2020,2019,2014],[2017,2019,2022],[2022,2019,2020],[2022,2020,2200],[2021,2017,2022],[2219,2022,2200],[2219,2021,2022],[1907,2024,2023],[1907,2027,2024],[2025,2023,2024],[2026,2025,2024],[2024,2027,2028],[1910,2034,2027],[2034,2028,2027],[2024,2028,2026],[2028,2030,2026],[2025,2030,2029],[2026,2030,2025],[2029,2030,2032],[2029,2043,2042],[2032,2043,2029],[2028,2031,2030],[2030,2031,2032],[2032,2047,2043],[2031,2038,2032],[1919,2036,2034],[2036,2035,2034],[2034,2035,2028],[2028,2035,2031],[1919,2033,2036],[2033,2037,2036],[2033,2087,2037],[2036,2037,2035],[2035,2037,2039],[2035,2038,2031],[2035,2039,2038],[2039,2041,2038],[2038,2051,2032],[2041,2051,2038],[2041,2054,2051],[2037,2040,2039],[2039,2040,2041],[2037,2089,2040],[2040,2054,2041],[2054,2040,2095],[2042,2048,2044],[2043,2048,2042],[2046,2044,2045],[2044,2048,2045],[2043,2047,2048],[2051,2047,2032],[2047,2050,2048],[2048,2049,2045],[2048,2050,2049],[2047,2052,2050],[2049,2050,2056],[2046,2045,2205],[2045,2049,2207],[2047,2051,2052],[2051,2054,2052],[2052,2056,2050],[2053,2056,2052],[2054,2055,2052],[2095,2111,2054],[2054,2111,2055],[2055,2053,2052],[2055,2058,2053],[2055,2111,2058],[2053,2057,2056],[2049,2056,2209],[2053,2059,2057],[2053,2058,2059],[2060,1880,2006],[2061,2060,2063],[2062,2060,2006],[2010,2062,2006],[2063,2060,2062],[1942,2061,2064],[2064,2061,2063],[2069,1951,1942],[2064,2069,1942],[2067,2064,2063],[2069,2064,2067],[2065,2062,2010],[2066,2062,2065],[2063,2062,2066],[2077,2066,2065],[2066,2067,2063],[2069,2067,2072],[2067,2066,2080],[2080,2066,2078],[2072,2067,2080],[2068,1951,2069],[2068,2069,2073],[2071,1952,2068],[2070,1953,2071],[2075,2071,2068],[2070,2071,2076],[2073,2069,2072],[2073,2075,2068],[2076,2071,2075],[2074,2070,2076],[2076,2075,2122],[2077,2065,2018],[2077,2078,2066],[2082,2077,2018],[2079,2078,2077],[2079,2077,2082],[2080,2078,2081],[2072,2080,2084],[2084,2080,2081],[2081,2078,2079],[2085,2084,2081],[2082,2018,2021],[2079,2082,2220],[2219,2082,2021],[2220,2082,2219],[2081,2079,2083],[2085,2081,2083],[2083,2079,2220],[2127,2085,2083],[2073,2072,2084],[2086,2073,2084],[2085,2086,2084],[2086,2122,2073],[2122,2075,2073],[2086,2085,2128],[1982,2088,2087],[2090,2088,1982],[2089,2087,2088],[2089,2088,2091],[2090,2091,2088],[1985,2098,2090],[2090,2098,2092],[2090,2092,2091],[2089,2091,2094],[2093,2096,2091],[2092,2093,2091],[2092,2102,2093],[2093,2109,2096],[2119,2109,2093],[2087,2089,2037],[2089,2094,2040],[2091,2096,2094],[2094,2095,2040],[2094,2096,2095],[1985,2097,2098],[1995,2097,1985],[2097,2099,2098],[1995,2099,2097],[2099,1995,2100],[2098,2103,2092],[2098,2099,2103],[2099,2104,2103],[1998,1990,2074],[2105,1998,2074],[2100,2101,2099],[2100,1997,2101],[1998,2105,1997],[2104,2099,2101],[1997,2105,2101],[2092,2103,2102],[2102,2103,2106],[2103,2104,2106],[2102,2119,2093],[2102,2106,2120],[2121,2074,2076],[2121,2105,2074],[2108,2105,2121],[2101,2107,2104],[2101,2105,2107],[2107,2105,2108],[2104,2107,2106],[2107,2125,2106],[2124,2107,2108],[2109,2119,2113],[2095,2110,2111],[2096,2110,2095],[2112,2058,2111],[2110,2112,2111],[2110,2096,2113],[2096,2109,2113],[2110,2113,2112],[2113,2116,2112],[2119,2136,2113],[2136,2116,2113],[2114,2058,2112],[2058,2114,2059],[2112,2117,2114],[2114,2115,2059],[2114,2224,2115],[2117,2224,2114],[2112,2116,2117],[2116,2118,2117],[2116,2137,2118],[2117,2118,2226],[2102,2120,2119],[2136,2119,2120],[2136,2120,2137],[2132,2137,2120],[2121,2076,2122],[2123,2108,2121],[2129,2121,2122],[2123,2121,2129],[2124,2123,2131],[2120,2106,2126],[2106,2125,2126],[2124,2108,2123],[2107,2124,2125],[2120,2126,2132],[2125,2133,2126],[2124,2134,2125],[2122,2086,2128],[2128,2085,2127],[2227,2129,2128],[2132,2135,2139],[2129,2122,2128],[2123,2129,2130],[2131,2123,2130],[2130,2129,2227],[2133,2132,2126],[2132,2133,2135],[2134,2124,2131],[2134,2133,2125],[2133,2229,2135],[2230,2134,2131],[2133,2134,2229],[2134,2230,2229],[2136,2137,2116],[2137,2139,2118],[2137,2132,2139],[2118,2139,2138],[2118,2138,2226],[2139,2232,2138],[2139,2135,2232],[2141,2140,1598],[2141,2143,2140],[2143,2142,2140],[2143,2147,2142],[2145,2141,2144],[2143,2141,2145],[2152,2145,2144],[2147,2143,2145],[2147,2146,2142],[2147,2149,2146],[2149,2148,2146],[2160,2148,2149],[2150,2147,2145],[2149,2147,2150],[2156,2150,2145],[2151,2149,2150],[2160,2149,2151],[2157,2151,2150],[1605,2152,2144],[2152,1605,2154],[2153,2152,2154],[2152,2153,2145],[2153,2156,2145],[2155,2154,1608],[2155,2153,2154],[2159,2153,2155],[2156,2153,2159],[2158,2156,2159],[2156,2157,2150],[2157,2156,2158],[2169,2157,2158],[2176,2158,2159],[2176,2159,2155],[2177,2169,2158],[2204,2205,1503],[2205,2175,1504],[2175,2206,1587],[2206,2210,1587],[2210,2211,1588],[1511,2211,2212],[2212,2213,1513],[2213,2214,1514],[2214,2215,1515],[2161,2148,2160],[2161,1853,2148],[2161,2160,2162],[2161,1856,1853],[2163,1856,2161],[2163,2161,2165],[2162,2160,2151],[2157,2168,2151],[2168,2162,2151],[2165,2161,2162],[2168,2171,2162],[2171,2165,2162],[1860,1856,2163],[2164,1860,2163],[2164,2163,2165],[2166,2164,2165],[2194,1860,2164],[2194,2164,2166],[2195,2194,2166],[2167,2166,2165],[2171,2167,2165],[2197,2166,2167],[2169,2168,2157],[2170,2168,2169],[2171,2168,2170],[2172,2171,2170],[2173,2171,2172],[2178,2170,2169],[2179,2172,2170],[2179,2173,2172],[2173,2167,2171],[2174,2167,2173],[2197,2167,2174],[2181,2174,2173],[2180,2203,2174],[2205,2206,2175],[2176,2155,1607],[2176,2177,2158],[2177,2176,1625],[2178,2177,1611],[2179,2178,1612],[2192,2179,1615],[2215,2247,1548],[2247,2248,1549],[2248,2249,1549],[2250,2251,1545],[2249,2250,1550],[2182,2192,1615],[2183,2182,1616],[2184,2183,1617],[2185,2184,1618],[2186,2185,1619],[2187,2186,1620],[2188,2187,1620],[1537,2294,2191],[2189,2188,1621],[2190,2189,1622],[2191,2190,1624],[2251,2260,1563],[2260,2261,1563],[1564,2261,2262],[1565,2262,2263],[2268,2278,1556],[2278,2294,1538],[2263,2264,1567],[2264,2274,1571],[2265,2266,1568],[2266,2267,1569],[2267,2268,1570],[2274,2265,1571],[2178,2169,2177],[2178,2179,2170],[2179,2181,2173],[2181,2180,2174],[2192,2181,2179],[2180,2181,2192],[2193,2180,2192],[2193,2192,2182],[2183,2258,2182],[2259,2183,2184],[2258,2193,2182],[2259,2258,2183],[2185,2271,2184],[2186,2272,2185],[2273,2186,2187],[2188,2293,2187],[2296,2188,2189],[2190,2296,2189],[2191,2297,2190],[2195,2196,2194],[2199,2020,2196],[2196,2195,2198],[2199,2196,2198],[2197,2195,2166],[2198,2195,2197],[2198,2197,2203],[2201,2199,2198],[2200,2020,2199],[2200,2199,2202],[2221,2219,2200],[2221,2200,2202],[2202,2199,2201],[2202,2208,2221],[2203,2197,2174],[2246,2198,2203],[2246,2201,2198],[2204,2046,2205],[2045,2207,2205],[2049,2209,2207],[2205,2210,2206],[2205,2207,2210],[2207,2209,2212],[2056,2057,2209],[2057,2059,2216],[2115,2216,2059],[2057,2216,2209],[2245,2246,2203],[2207,2211,2210],[2207,2212,2211],[2212,2217,2213],[2213,2217,2214],[2214,2218,2215],[2202,2201,2271],[2208,2202,2269],[2209,2217,2212],[2209,2218,2217],[2209,2216,2218],[2217,2218,2214],[2216,2252,2218],[2216,2281,2252],[2221,2220,2219],[2220,2221,2223],[2083,2220,2223],[2223,2221,2208],[2127,2083,2222],[2228,2127,2222],[2222,2083,2223],[2115,2224,2241],[2117,2225,2224],[2225,2117,2226],[2115,2239,2216],[2115,2240,2239],[2115,2241,2240],[2224,2225,2242],[2225,2226,2242],[2224,2242,2241],[2128,2127,2228],[2227,2128,2228],[2236,2230,2131],[2236,2229,2230],[2131,2238,2236],[2130,2227,2286],[2131,2130,2285],[2138,2231,2226],[2232,2231,2138],[2233,2226,2231],[2232,2233,2231],[2232,2235,2233],[2135,2229,2232],[2229,2234,2232],[2232,2234,2235],[2229,2236,2234],[2226,2233,2243],[2235,2244,2233],[2234,2237,2235],[2236,2237,2234],[2238,2237,2236],[2223,2208,2291],[2228,2222,2280],[2222,2223,2292],[2216,2239,2281],[2239,2240,2282],[2240,2241,2283],[2239,2282,2281],[2240,2283,2282],[2241,2242,2283],[2242,2284,2283],[2227,2228,2287],[2238,2131,2298],[2286,2227,2287],[2285,2130,2286],[2298,2131,2285],[2226,2243,2242],[2233,2244,2243],[2235,2237,2289],[2244,2235,2289],[2238,2290,2237],[2243,2284,2242],[2243,2288,2284],[2243,2244,2288],[2237,2290,2289],[2288,2244,2289],[2180,2245,2203],[2271,2201,2246],[2193,2245,2180],[2258,2246,2245],[2193,2258,2245],[2215,2218,2247],[2247,2253,2248],[2248,2254,2249],[2249,2256,2250],[2255,2257,2250],[2250,2257,2251],[2270,2208,2269],[2269,2202,2271],[2218,2252,2247],[2252,2253,2247],[2254,2256,2249],[2253,2254,2248],[2252,2281,2253],[2254,2282,2256],[2256,2283,2255],[2253,2281,2254],[2256,2255,2250],[2261,2283,2262],[2262,2283,2263],[2255,2283,2257],[2257,2283,2260],[2260,2283,2261],[2271,2259,2184],[2258,2259,2246],[2259,2271,2246],[2272,2271,2185],[2273,2272,2186],[2293,2273,2187],[2257,2260,2251],[2265,2276,2266],[2274,2275,2265],[2266,2277,2267],[2267,2277,2268],[2272,2270,2269],[2271,2272,2269],[2272,2273,2270],[2263,2298,2264],[2296,2293,2188],[2294,2295,2191],[2295,2297,2191],[2301,2296,2190],[2297,2301,2190],[2275,2276,2265],[2276,2277,2266],[2277,2279,2268],[2268,2279,2278],[2291,2208,2270],[2292,2223,2291],[2280,2222,2292],[2287,2228,2280],[2281,2282,2254],[2282,2283,2256],[2283,2284,2263],[2284,2288,2263],[2288,2298,2263],[2300,2285,2286],[2290,2238,2298],[2288,2289,2298],[2289,2290,2298],[2291,2270,2273],[2293,2292,2291],[2296,2287,2280],[2293,2280,2292],[2293,2291,2273],[2293,2296,2280],[2298,2277,2276],[2298,2279,2277],[2298,2274,2264],[2298,2275,2274],[2298,2276,2275],[2279,2298,2278],[2298,2294,2278],[2299,2295,2294],[2302,2297,2295],[2296,2286,2287],[2301,2300,2286],[2302,2299,2285],[2299,2298,2285],[2300,2302,2285],[2296,2301,2286],[2298,2299,2294],[2299,2302,2295],[2300,2301,2297],[2302,2300,2297]]);}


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

module opengrid_bare_snap(snap_body, thickness) {
    // Drawn with the dimensions of the openGrid Bare Snap, Bare Lite Snap, Bare Directional Snap v2.1 and
    // Bare Directional Lite Snap v2 by David D (CC BY, https://makerworld.com/models/1179191).
    // Centered on the origin, z = 0 is the end in the board, z = thickness the wall side; the top of a
    // Directional snap points to +y. Everything that locks is measured from the wall side.
    directional = snap_body == "Directional";
    lite = thickness < 6.8;
    half = og_snap_width / 2;
    lock_z = thickness - 3.4;     // bottom of the snap tabs
    slot_top = thickness - 0.6;   // the springs are free from the wall side above this gap
    ramp = 0.4 / tan(35);         // height of the ramps of a 0.4 mm deep tab
    // The bottom side of a Directional snap leans back, so the snap can tilt into the board.
    lean = !directional ? 0 : lite ? 0.2 : 0.8;
    lean_z = lite ? 0.6 : 3.399;  // just off the edge of the tab at 3.4, so the two do not share an edge
    core = og_octagon(og_snap_core_corner);
    flange = og_octagon(og_snap_core_corner - 1.1 * sqrt(2));
    // Corners of the core moved out 0.6 mm and rounded with a radius of 1.5 mm.
    hook = [for (sx = [-1, 1], sy = [-1, 1], swap = [0, 1], a = [0:9:45])
        let (corner = og_snap_core_corner - 0.6 * sqrt(2), t = 1.5 * tan(22.5),
             p = [half - corner - t + 1.5 * sin(a), half - 1.5 + 1.5 * cos(a)])
        swap ? [sx * p[1], sy * p[0]] : [sx * p[0], sy * p[1]]];
    slot = [for (sx = [-1, 1], a = [-90:15:90]) [sx * (5.9 + 0.3 * cos(a)), 0.3 * sin(a) - 1]];
    difference() {
        union() {
            // Straight core with wide corners: a 45 degree flange that rests in the chamfer of the board.
            og_stack(concat(
                lean > 0 ? [[[for (p = core) p.y < 0 ? p + [0, lean] : p], 0], [core, lean_z]] : [[core, 0]],
                [[core, thickness - 1.5], [flange, thickness - 0.4], [flange, thickness]]));
            // The upper corners of a full Directional snap also hook behind the board.
            if (directional && !lite) intersection() {
                translate([-half, 0, 0]) cube([2 * half, half, 1.5]);
                og_hull([[hook, 0], [hook, 0.9], [core, 1.5]]);
            }
            for (side = [0:3]) rotate(side * 90) translate([0, half, lock_z])
                if (directional && side == 0)
                    og_tab(half - og_snap_core_corner - 0.001, 0.8, 0.8, lite ? 0.9 : og_snap_large_tab_radius, lite
                        ? [[0, 0], [0.097, 0.006], [0.226, 0.029], [0.332, 0.062], [0.427, 0.103], [0.506, 0.146], [0.602, 0.212],
                            [0.667, 0.268], [0.8, 0.4], [0.8, 2 - 2 * ramp], [0, 2]]
                        : [[0, -2], [0.8, 2 * ramp - 2], [0.8, 2 - 2 * ramp], [0, 2]]);
                else {
                    low = !lite ? 0 : directional && side == 2 ? 0.636 : 0.2;
                    og_tab(5.4, 2, 0.4, og_snap_small_tab_radius, [[0, low], [0.4, low + ramp], [0.4, 2 - ramp], [0, 2]]);
                }
        }
        for (side = [(directional ? 1 : 0):3]) rotate(side * 90) translate([0, half, 0]) {
            // Slot behind the spring, and the gap that frees the spring from the wall side.
            if (directional && side == 2) {
                og_hull([[[for (p = slot) p - [0, lean * (1 + 1 / lean_z)]], -1], [slot, lean_z]]);
                og_hull([[slot, lean_z], [slot, slot_top]]);
            } else
                og_hull([[slot, -1], [slot, slot_top]]);
            translate([-6, -0.7, thickness - 1.2]) cube([12, 1.4, 0.4]);
        }
        // Mark that points to the top.
        if (directional) og_hull([[[[-2.13, 8.35], [2.13, 8.35], [0, 11.777]], -0.2],
                                  [[[-1.286, 8.75], [1.286, 8.75], [0, 10.977]], 0.2]]);
    }
}

// Points of a square of the snap width with chamfered corners.
function og_octagon(corner) = let (h = og_snap_width / 2) [
    [h, h - corner], [h - corner, h], [corner - h, h], [-h, h - corner],
    [-h, corner - h], [corner - h, -h], [h - corner, -h], [h, corner - h]];

// Hull around flat outlines, each [points, z]. Without thin helper layers: those give stray faces in
// the older OpenSCAD of the MakerWorld customizer.
module og_hull(outlines) {
    points = [for (o = outlines, p = o[0]) [p[0], p[1], o[1]]];
    hull() polyhedron(points = points, faces = [[for (i = [0:len(points) - 1]) i]]);
}

// Solid through flat outlines with the same number of points, each [points, z], from the bottom up.
module og_stack(outlines) {
    n = len(outlines[0][0]);
    top = len(outlines) - 1;
    polyhedron(
        points = [for (o = outlines, p = o[0]) [p[0], p[1], o[1]]],
        faces = concat([[for (i = [0:n - 1]) i]],
            [for (k = [0:top - 1], i = [0:n - 1]) [k * n + i, (k + 1) * n + i, (k + 1) * n + (i + 1) % n, k * n + (i + 1) % n]],
            [[for (i = [n - 1:-1:0]) top * n + i]]));
}

// Snap tab on a side at y = 0: `profile` is [depth, z]; seen from the front the tab is a trapezoid that
// narrows by `taper` per side over `depth`, with corners rounded by `radius`.
module og_tab(half_width, taper, depth, radius, profile) {
    angle = atan(depth / taper);
    start = half_width - taper - radius * tan(angle / 2);
    arc = [for (n = [0:4]) let (a = angle * n / 4) [start + radius * sin(a), depth - radius * (1 - cos(a))]];
    // The slopes go on inside the snap (0.05 mm), so the tab and the snap do not share an edge.
    // A tab that starts at the end of the snap (z = 0) goes up inside, to stay above that end.
    function inside(p, q) = p[1] == 0 ? [-0.05, 0.05] : p - 0.05 * (q - p) / (q[0] - p[0]);
    n = len(profile);
    side = concat(arc, [[half_width, 0], [half_width - 0.05, -0.05]]);
    intersection() {
        rotate([90, 0, 90]) linear_extrude(2 * half_width, center = true)
            polygon(concat([inside(profile[0], profile[1])], profile, [inside(profile[n - 1], profile[n - 2])]));
        translate([0, 0, -3]) linear_extrude(6)
            polygon(concat(side, [for (n = [len(side) - 1:-1:0]) [-side[n][0], side[n][1]]]));
    }
}
