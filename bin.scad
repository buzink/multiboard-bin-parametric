// Rectangular Bin - Parametric

include <BOSL2/std.scad>
include <BOSL2/rounding.scad>

// Adjust the variables below to customize the tray

/* [Bin] */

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

/* [Mounting system] */

// Centre-to-centre distance between fittings in mm. Set to 0 to use the default for the selected mounting system.
peg_spacing      = 0;

// Mounting system
mounting_system = "snaps_multiboard"; // [pegs_round:Round pegs, pegs_multiboard:Multiboard pegs, push_fit_multiboard:Push-fit Multiboard (legacy), snaps_multiboard:MultiBoard snaps, hooks_skadis:SKADIS hooks, opengrid_snap:openGrid snap, rails_lite_multibin:Multibin Lite rails, multiconnect:Multiconnect slots, screws:Screws]

// Maximise the number of fittings for the selected mounting system
maximize_mounting_fittings = false;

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

/* [Bottom] */

// Choose your preferred bottom type
bottom_type = "solid"; // [solid:Solid,honeycomb:Honeycomb,perforated:Perforated,multiboard:Multiboard]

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

// Snap profile type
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
chamfer_outer_leg = 8.737; // hypotenuse ≈ 12.355 mm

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
opengrid_snap_fitment = 0.5;

// Bare snap body dimensions from openGrid snap generator geometry
og_snap_width = 25;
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

// --- Derived values ---
side_wall_thickness = ((left_wall_type == "multiconnect") || (right_wall_type == "multiconnect")) ? wall_thickness + 2.5 : wall_thickness;
outer_width    = inner_width + 2 * side_wall_thickness;
inner_diameter = min(inner_width, inner_depth); // compatibility for unchanged mounting helpers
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
bottom_thickness_safe = (effective_magnets > 0) ? max(bottom_thickness, magnet_min_bottom) : bottom_thickness;
height         = inner_height + bottom_thickness_safe;
cube_height    = max((mounting_system == "screws") ? 50 : 35, height);  // cube height: total height with a minimum of 40 mm for screws, otherwise 35 mm
front_wall_thickness = (front_wall_type == "multiconnect") ? wall_thickness + 2.5 : wall_thickness;
back_wall_thickness = (mounting_system == "multiconnect") ? wall_thickness + 2.5 : wall_thickness;
inner_cavity_front_x = -inner_depth / 2;
inner_cavity_back_x = inner_cavity_front_x + inner_depth;
outer_front_x = inner_cavity_front_x - front_wall_thickness;
outer_back_x = inner_cavity_back_x + back_wall_thickness;
outer_depth = outer_back_x - outer_front_x;
extended_notch_max_depth = inner_depth + front_wall_thickness;
extended_notch_depth_safe = min(max(extended_notch_depth, 0), extended_notch_max_depth);
bottom_pattern_ring_width = 3.6;
honeycomb_wall_width = 3.6;
honeycomb_flat_size = 20;
honeycomb_hole_radius = honeycomb_flat_size / sqrt(3);
honeycomb_pitch_radius = (honeycomb_flat_size + honeycomb_wall_width) / sqrt(3);
honeycomb_x_pitch = 1.5 * honeycomb_pitch_radius;
honeycomb_y_pitch = sqrt(3) * honeycomb_pitch_radius;
honeycomb_fill_half_x = inner_depth / 2 - bottom_pattern_ring_width - honeycomb_hole_radius;
honeycomb_fill_half_y = inner_width / 2 - bottom_pattern_ring_width - honeycomb_hole_radius;
honeycomb_cols = max(0, ceil(honeycomb_fill_half_x / honeycomb_x_pitch) + 1);
honeycomb_rows = max(0, ceil(honeycomb_fill_half_y / honeycomb_y_pitch) + 1);
front_honeycomb_fill_half_y = inner_width / 2 - bottom_pattern_ring_width - honeycomb_hole_radius;
front_honeycomb_fill_half_z = inner_height / 2 - bottom_pattern_ring_width - honeycomb_hole_radius;
front_honeycomb_cols = max(0, ceil(front_honeycomb_fill_half_y / honeycomb_x_pitch) + 1);
front_honeycomb_rows = max(0, ceil(front_honeycomb_fill_half_z / honeycomb_y_pitch) + 1);
side_honeycomb_fill_half_x = inner_depth / 2 - bottom_pattern_ring_width - honeycomb_hole_radius;
side_honeycomb_fill_half_z = inner_height / 2 - bottom_pattern_ring_width - honeycomb_hole_radius;
side_honeycomb_cols = max(0, ceil(side_honeycomb_fill_half_x / honeycomb_x_pitch) + 1);
side_honeycomb_rows = max(0, ceil(side_honeycomb_fill_half_z / honeycomb_y_pitch) + 1);
perforated_hole_radius = perforated_hole_diameter / 2;
perforated_x_pitch = perforated_hole_diameter + perforated_wall_width;
perforated_y_pitch = sqrt(3) * perforated_x_pitch / 2;
perforated_fill_half_x = inner_depth / 2 - bottom_pattern_ring_width - perforated_hole_radius;
perforated_fill_half_y = inner_width / 2 - bottom_pattern_ring_width - perforated_hole_radius;
perforated_cols = max(0, ceil(perforated_fill_half_x / perforated_x_pitch) + 1);
perforated_rows = max(0, ceil(perforated_fill_half_y / perforated_y_pitch) + 1);
front_perforated_fill_half_y = inner_width / 2 - bottom_pattern_ring_width - perforated_hole_radius;
front_perforated_fill_half_z = inner_height / 2 - bottom_pattern_ring_width - perforated_hole_radius;
front_perforated_cols = max(0, ceil(front_perforated_fill_half_y / perforated_x_pitch) + 1);
front_perforated_rows = max(0, ceil(front_perforated_fill_half_z / perforated_y_pitch) + 1);
side_perforated_fill_half_x = inner_depth / 2 - bottom_pattern_ring_width - perforated_hole_radius;
side_perforated_fill_half_z = inner_height / 2 - bottom_pattern_ring_width - perforated_hole_radius;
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
multiboard_fill_half_x = inner_depth / 2 - bottom_pattern_ring_width;
multiboard_fill_half_y = inner_width / 2 - bottom_pattern_ring_width;
multiboard_grid_extent_x = multiboard_fill_half_x + multiboard_cell_size + multiboard_size_l_offset;
multiboard_grid_extent_y = multiboard_fill_half_y + multiboard_cell_size + multiboard_size_l_offset;
multiboard_cols = max(0, ceil(multiboard_grid_extent_x / multiboard_cell_size) + 1);
multiboard_rows = max(0, ceil(multiboard_grid_extent_y / multiboard_cell_size) + 1);
front_multiboard_fill_half_y = inner_width / 2 - bottom_pattern_ring_width;
front_multiboard_fill_half_z = inner_height / 2 - bottom_pattern_ring_width;
front_multiboard_grid_extent_y = front_multiboard_fill_half_y + multiboard_cell_size + multiboard_size_l_offset;
front_multiboard_grid_extent_z = front_multiboard_fill_half_z + multiboard_cell_size + multiboard_size_l_offset;
front_multiboard_cols = max(0, ceil(front_multiboard_grid_extent_y / multiboard_cell_size) + 1);
front_multiboard_rows = max(0, ceil(front_multiboard_grid_extent_z / multiboard_cell_size) + 1);
side_multiboard_fill_half_x = inner_depth / 2 - bottom_pattern_ring_width;
side_multiboard_fill_half_z = inner_height / 2 - bottom_pattern_ring_width;
side_multiboard_grid_extent_x = side_multiboard_fill_half_x + multiboard_cell_size + multiboard_size_l_offset;
side_multiboard_grid_extent_z = side_multiboard_fill_half_z + multiboard_cell_size + multiboard_size_l_offset;
side_multiboard_cols = max(0, ceil(side_multiboard_grid_extent_x / multiboard_cell_size) + 1);
side_multiboard_rows = max(0, ceil(side_multiboard_grid_extent_z / multiboard_cell_size) + 1);
peg_like_mount_d = (mounting_system == "screws") ? screw_width : peg_d_base;
rail_back_width = 17;  // widest rail cavity width at the back wall
rail_side_clearance = 2; // minimum clearance between rail cavity and cube side wall
rail_source_top_y = 7; // top reference Y in Lite Multipoint Rail - Negative.scad
rail_top_offset_from_cube_top = 5.5; // rail top starts this far below cube top
rail_mount_z = cube_height - rail_top_offset_from_cube_top - rail_source_top_y;
chamfer_back_inset = ((corner_type == "chamfer") || (corner_type == "chamfered")) ? chamfer_outer_leg : 0;
cube_width     = max(0, outer_width - 2 * chamfer_back_inset);
back_mount_span_scale = (outer_width > 0) ? cube_width / outer_width : 1;
front_mount_span = max(0, outer_width - 2 * chamfer_back_inset);
front_mount_span_scale = (outer_width > 0) ? front_mount_span / outer_width : 1;
side_mount_span = max(0, outer_depth - 2 * chamfer_back_inset);
side_mount_span_scale = (outer_depth > 0) ? side_mount_span / outer_depth : 1;
cube_depth     = back_wall_thickness;
backplate_corner_r = (corner_type == "rounded") ? min(corner_radius, cube_depth, cube_width / 2) : 0;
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
mounting_fittings_limited = !maximize_mounting_fittings;
standard_mount_spacing = 2 * peg_spacing_effective;
peg_base_cols  = max(0, floor(cube_width / (peg_spacing_effective + 2 * peg_like_mount_d + 2)) + 1);
peg_spacing_x  = (mounting_fittings_limited && (mounting_system == "pegs_round" || mounting_system == "pegs_multiboard" || mounting_system == "multiconnect" || mounting_system == "screws") && peg_base_cols >= 3) ? standard_mount_spacing : peg_spacing_effective;
peg_cols       = max(0, floor(cube_width / (peg_spacing_x + 2 * peg_like_mount_d + 2)) + 1); // number of vertical peg columns
front_peg_base_cols = max(0, floor(front_mount_span / (peg_spacing_effective + 2 * peg_like_mount_d + 2)) + 1);
front_peg_spacing_x = (mounting_fittings_limited && front_peg_base_cols >= 3) ? standard_mount_spacing : peg_spacing_effective;
front_peg_cols      = max(0, floor(front_mount_span / (front_peg_spacing_x + 2 * peg_like_mount_d + 2)) + 1); // number of front-wall slot columns
side_peg_base_cols = max(0, floor(side_mount_span / (peg_spacing_effective + 2 * peg_like_mount_d + 2)) + 1);
side_peg_spacing_x = (mounting_fittings_limited && side_peg_base_cols >= 3) ? standard_mount_spacing : peg_spacing_effective;
side_peg_cols      = max(0, floor(side_mount_span / (side_peg_spacing_x + 2 * peg_like_mount_d + 2)) + 1); // number of side-wall slot columns
screw_base_cols = max(0, floor(cube_width / (peg_spacing_effective + 2 * screw_width + 2)) + 1);
screw_spacing_x = (mounting_fittings_limited && screw_base_cols >= 3) ? standard_mount_spacing : peg_spacing_effective;
screw_cols      = max(0, floor(cube_width / (screw_spacing_x + 2 * screw_width + 2)) + 1);
front_screw_base_cols = max(0, floor(front_mount_span / (peg_spacing_effective + 2 * screw_width + 2)) + 1);
front_screw_spacing_x = (mounting_fittings_limited && front_screw_base_cols >= 3) ? standard_mount_spacing : peg_spacing_effective;
front_screw_cols      = max(0, floor(front_mount_span / (front_screw_spacing_x + 2 * screw_width + 2)) + 1);
side_screw_base_cols = max(0, floor(side_mount_span / (peg_spacing_effective + 2 * screw_width + 2)) + 1);
side_screw_spacing_x = (mounting_fittings_limited && side_screw_base_cols >= 3) ? standard_mount_spacing : peg_spacing_effective;
side_screw_cols      = max(0, floor(side_mount_span / (side_screw_spacing_x + 2 * screw_width + 2)) + 1);
rail_base_cols = max(0, floor((cube_width - rail_back_width - 2 * rail_side_clearance) / peg_spacing_effective) + 1);
rail_spacing_x = (mounting_fittings_limited && mounting_system == "rails_lite_multibin" && rail_base_cols >= 3) ? standard_mount_spacing : peg_spacing_effective;
rail_cols      = max(0, floor((cube_width - rail_back_width - 2 * rail_side_clearance) / rail_spacing_x) + 1); // number of rail columns with side clearance at the back wall
front_rail_base_cols = max(0, floor((front_mount_span - rail_back_width - 2 * rail_side_clearance) / peg_spacing_effective) + 1);
front_rail_spacing_x = (mounting_fittings_limited && front_rail_base_cols >= 3) ? standard_mount_spacing : peg_spacing_effective;
front_rail_cols      = max(0, floor((front_mount_span - rail_back_width - 2 * rail_side_clearance) / front_rail_spacing_x) + 1); // number of rail columns with side clearance at the front wall
side_rail_base_cols = max(0, floor((side_mount_span - rail_back_width - 2 * rail_side_clearance) / peg_spacing_effective) + 1);
side_rail_spacing_x = (mounting_fittings_limited && side_rail_base_cols >= 3) ? standard_mount_spacing : peg_spacing_effective;
side_rail_cols      = max(0, floor((side_mount_span - rail_back_width - 2 * rail_side_clearance) / side_rail_spacing_x) + 1); // number of rail columns with side-wall clearance at front/back edges
side_rail_mid_x = (outer_front_x + outer_back_x) / 2;
push_fit_diameter = 13.5;
multiboard_snap_size = 22.893;
multiboard_snap_depth = 6.17;
push_fit_base_cols = max(0, floor((cube_width - push_fit_diameter) / peg_spacing_effective) + 1);
push_fit_base_rows = max(0, floor(((cube_height - bottom_thickness_safe) - push_fit_diameter) / peg_spacing_effective) + 1);
push_fit_spacing_x = (mounting_fittings_limited && mounting_system == "push_fit_multiboard" && push_fit_base_cols >= 3) ? standard_mount_spacing : peg_spacing_effective;
push_fit_spacing_z = (mounting_fittings_limited && mounting_system == "push_fit_multiboard" && push_fit_base_rows >= 3) ? standard_mount_spacing : peg_spacing_effective;
push_fit_cols = max(0, floor((cube_width - push_fit_diameter) / push_fit_spacing_x) + 1);
push_fit_rows = max(0, floor(((cube_height - bottom_thickness_safe) - push_fit_diameter) / push_fit_spacing_z) + 1);
push_fit_row_start_z = bottom_thickness_safe + push_fit_diameter / 2 + max(0, (cube_height - bottom_thickness_safe - push_fit_diameter - (push_fit_rows - 1) * push_fit_spacing_z) / 2);
multiboard_snap_base_cols = max(0, floor((cube_width - multiboard_snap_size) / peg_spacing_effective) + 1);
multiboard_snap_base_rows = max(0, floor(((cube_height - bottom_thickness_safe) - multiboard_snap_size) / peg_spacing_effective) + 1);
multiboard_snap_spacing_x = (mounting_fittings_limited && mounting_system == "snaps_multiboard" && multiboard_snap_base_cols >= 3) ? standard_mount_spacing : peg_spacing_effective;
multiboard_snap_spacing_z = (mounting_fittings_limited && mounting_system == "snaps_multiboard" && multiboard_snap_base_rows >= 3) ? standard_mount_spacing : peg_spacing_effective;
multiboard_snap_cols = max(0, floor((cube_width - multiboard_snap_size) / multiboard_snap_spacing_x) + 1);
multiboard_snap_rows = max(0, floor(((cube_height - bottom_thickness_safe) - multiboard_snap_size) / multiboard_snap_spacing_z) + 1);
snap_top_offset_from_cube_top = 3.5;
multiboard_snap_top_row_center_z = cube_height - snap_top_offset_from_cube_top - multiboard_snap_size / 2;
multiboard_snap_row_start_z = multiboard_snap_top_row_center_z - max(0, multiboard_snap_rows - 1) * multiboard_snap_spacing_z;
opengrid_snap_base_cols = max(0, floor((cube_width - og_snap_width) / peg_spacing_effective) + 1);
opengrid_snap_base_rows = max(0, floor(((cube_height - bottom_thickness_safe) - og_snap_width) / peg_spacing_effective) + 1);
opengrid_snap_spacing_x = (mounting_fittings_limited && mounting_system == "opengrid_snap" && opengrid_snap_base_cols >= 3) ? standard_mount_spacing : peg_spacing_effective;
opengrid_snap_spacing_z = (mounting_fittings_limited && mounting_system == "opengrid_snap" && opengrid_snap_base_rows >= 3) ? standard_mount_spacing : peg_spacing_effective;
opengrid_snap_cols = max(0, floor((cube_width - og_snap_width) / opengrid_snap_spacing_x) + 1);
opengrid_snap_rows = max(0, floor(((cube_height - bottom_thickness_safe) - og_snap_width) / opengrid_snap_spacing_z) + 1);
opengrid_snap_top_row_center_z = cube_height - snap_top_offset_from_cube_top - og_snap_width / 2;
opengrid_snap_row_start_z = opengrid_snap_top_row_center_z - max(0, opengrid_snap_rows - 1) * opengrid_snap_spacing_z;
skadis_base_cols = max(0, floor((cube_width - skadis_hook_width) / peg_spacing_effective) + 1);
skadis_hook_bottom_extent = skadis_hook_upper_height - skadis_hook_lower_height;
skadis_base_rows = max(0, floor((cube_height - skadis_hook_bottom_extent - skadis_top_offset_from_cube_top - skadis_hook_lower_height) / peg_spacing_effective) + 1);
skadis_spacing_x = (mounting_fittings_limited && mounting_system == "hooks_skadis" && skadis_base_cols >= 3) ? standard_mount_spacing : peg_spacing_effective;
skadis_spacing_z = (mounting_fittings_limited && mounting_system == "hooks_skadis" && skadis_base_rows >= 3) ? standard_mount_spacing : peg_spacing_effective;
skadis_cols = max(0, floor((cube_width - skadis_hook_width) / skadis_spacing_x) + 1);
skadis_mid_z = cube_height / 2;
skadis_top_row_anchor_z = cube_height - skadis_top_offset_from_cube_top - skadis_hook_lower_height;
// Maximum row count when the top row keeps its clearance and the lowest hook stays above the bottom.
skadis_rows = (skadis_cols > 0) ? max(1, floor((skadis_top_row_anchor_z - skadis_hook_bottom_extent) / skadis_spacing_z) + 1) : 0;
// Single row stays centred unless that would violate the top clearance; multi-row layouts anchor the top row.
skadis_top_row_start_z = (skadis_rows > 1)
    ? skadis_top_row_anchor_z
    : min(skadis_top_row_anchor_z, max(skadis_hook_bottom_extent, skadis_mid_z));
screw_hole_width = screw_width + 0.2;
screw_head_hole_width = screw_head_width + 0.2;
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
            z_mid = bottom_thickness_safe + inner_height / 2,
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
            z_mid = bottom_thickness_safe + inner_height / 2,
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
            z_mid = bottom_thickness_safe + inner_height / 2,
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
            z_mid = bottom_thickness_safe + inner_height / 2,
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
            z_mid = bottom_thickness_safe + inner_height / 2,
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
            z_mid = bottom_thickness_safe + inner_height / 2,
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
            z_mid = bottom_thickness_safe + inner_height / 2,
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
            z_mid = bottom_thickness_safe + inner_height / 2,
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
            z_mid = bottom_thickness_safe + inner_height / 2,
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
            z_mid = bottom_thickness_safe + inner_height / 2,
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
            z_mid = bottom_thickness_safe + inner_height / 2,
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
            z_mid = bottom_thickness_safe + inner_height / 2,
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
                    rounded_box(outer_depth, outer_width, height, corner_radius);
                else if (corner_type == "chamfered")
                    chamfered_box(outer_depth, outer_width, height, chamfer_outer_leg);
                else
                    cube([outer_depth, outer_width, height]);

            // Rear mounting pad
            if (corner_type == "rounded" && backplate_corner_r > 0)
                translate([cube_x, -cube_width / 2, 0])
                    linear_extrude(height = cube_height, convexity = 10)
                        union() {
                            square([cube_depth - backplate_corner_r, cube_width]);
                            translate([cube_depth - backplate_corner_r, backplate_corner_r])
                                square([backplate_corner_r, cube_width - 2 * backplate_corner_r]);
                            translate([cube_depth - backplate_corner_r, backplate_corner_r])
                                circle(r = backplate_corner_r, $fn = 48);
                            translate([cube_depth - backplate_corner_r, cube_width - backplate_corner_r])
                                circle(r = backplate_corner_r, $fn = 48);
                        }
            else
                translate([cube_x, -cube_width / 2, 0])
                    cube([cube_depth, cube_width, cube_height]);
        }

        // Inner cavity
        translate([inner_cavity_front_x, -inner_width / 2, bottom_thickness_safe])
            if (corner_type == "rounded") {
                inner_corner_r = max(1, corner_radius - min(side_wall_thickness, front_wall_thickness));
                rounded_box(inner_depth, inner_width, inner_height + 0.01, inner_corner_r);
            } else if (corner_type == "chamfered") {
                inner_c = max(0.5, chamfer_outer_leg - min(side_wall_thickness, front_wall_thickness));
                chamfered_box(inner_depth, inner_width, inner_height + 0.01, inner_c);
            } else
                cube([inner_depth, inner_width, inner_height + 0.01]);

        // Optional U-shaped opening on the front wall
        if (notch_enabled)
            translate([outer_front_x - 0.01, -notch_width / 2, bottom_thickness_safe])
                cube([front_wall_thickness + 0.02, notch_width, height - bottom_thickness_safe + 0.02]);

        // Optional bottom slot extension from front wall towards the centre
        if (notch_enabled && extend_notch)
            translate([outer_front_x - 0.01, -notch_width / 2, -0.01])
                cube([extended_notch_depth_safe + 0.02, notch_width, bottom_thickness_safe + 0.02]);

        // Bottom pattern
        if (bottom_type == "honeycomb")
            honeycomb_bottom_negative();
        else if (bottom_type == "perforated")
            perforated_bottom_negative();
        else if (bottom_type == "multiboard")
            multiboard_bottom_open_negative();

        if (bottom_type == "multiboard")
            multiboard_bottom_holes_negative();

        if (front_wall_type == "honeycomb")
            front_wall_honeycomb_negative();
        else if (front_wall_type == "perforated")
            front_wall_perforated_negative();
        else if (front_wall_type == "multiboard") {
            front_wall_multiboard_open_negative();
            front_wall_multiboard_holes_negative();
        }

        if (left_wall_type == "honeycomb")
            left_wall_honeycomb_negative();
        else if (left_wall_type == "perforated")
            left_wall_perforated_negative();
        else if (left_wall_type == "multiboard") {
            left_wall_multiboard_open_negative();
            left_wall_multiboard_holes_negative();
        }

        if (right_wall_type == "honeycomb")
            right_wall_honeycomb_negative();
        else if (right_wall_type == "perforated")
            right_wall_perforated_negative();
        else if (right_wall_type == "multiboard") {
            right_wall_multiboard_open_negative();
            right_wall_multiboard_holes_negative();
        }

        if (front_wall_type == "magnets" && magnets > 0) {
            wall_offset = 1;
            span_y = inner_width - 2 * wall_offset;
            span_z = inner_height - 2 * wall_offset;

            if (magnets == 1) {
                front_mag_y = 0;
                front_mag_z = bottom_thickness_safe + inner_height / 2;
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
                z_start = bottom_thickness_safe + (inner_height - span_z) / 2 + gap_z + magnet_cav_d / 2;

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
            span_x = inner_depth - 2 * wall_offset;
            span_z = inner_height - 2 * wall_offset;

            if (magnets == 1) {
                left_mag_x = side_rail_mid_x;
                left_mag_z = bottom_thickness_safe + inner_height / 2;
                if (magnet_mounting == "top")
                    translate([left_mag_x, -inner_width / 2 + 0.01, left_mag_z])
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
                z_start = bottom_thickness_safe + (inner_height - span_z) / 2 + gap_z + magnet_cav_d / 2;

                for (row = [0:rows - 1])
                    for (col = [0:cols - 1]) {
                        mag_x = x_start + col * (magnet_cav_d + gap_x);
                        mag_z = z_start + row * (magnet_cav_d + gap_z);
                        if (magnet_mounting == "top")
                            translate([mag_x, -inner_width / 2 + 0.01, mag_z])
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
            span_x = inner_depth - 2 * wall_offset;
            span_z = inner_height - 2 * wall_offset;

            if (magnets == 1) {
                right_mag_x = side_rail_mid_x;
                right_mag_z = bottom_thickness_safe + inner_height / 2;
                if (magnet_mounting == "top")
                    translate([right_mag_x, inner_width / 2 - 0.01, right_mag_z])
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
                z_start = bottom_thickness_safe + (inner_height - span_z) / 2 + gap_z + magnet_cav_d / 2;

                for (row = [0:rows - 1])
                    for (col = [0:cols - 1]) {
                        mag_x = x_start + col * (magnet_cav_d + gap_x);
                        mag_z = z_start + row * (magnet_cav_d + gap_z);
                        if (magnet_mounting == "top")
                            translate([mag_x, inner_width / 2 - 0.01, mag_z])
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
            if (effective_magnets == 1) {
                translate([0, 0, magnet_z])
                    cylinder(h = magnet_cav_h, d = magnet_cav_d, $fn = 64);
            } else {
                wall_offset = 1;
                span_x = inner_depth - 2 * wall_offset;
                span_y = inner_width - 2 * wall_offset;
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
                            cylinder(h = magnet_cav_h, d = magnet_cav_d, $fn = 64);
            }
        }

        if (mounting_system == "rails_lite_multibin") {
            for (col = [0:rail_cols - 1]) {
                y_off = (col - (rail_cols - 1) / 2) * rail_spacing_x * back_mount_span_scale;
                translate([cube_x + cube_depth, y_off, rail_mount_z])
                    rotate([90, 0, -90])
                        lite_multipoint_rail_negative(1);
            }
        } else if (mounting_system == "multiconnect") {
            for (col = [0:peg_cols - 1]) {
                y_off = (col - (peg_cols - 1) / 2) * peg_spacing_x * back_mount_span_scale;
                translate([cube_x + cube_depth - 5 * slot_tolerance + 0.73, y_off, cube_height - 5.5 - 10.15 * slot_tolerance])
                    rotate([0, 0, 90])
                        slotTool(cube_height);
            }
        } else if (mounting_system == "screws") {
            for (col = [0:screw_cols - 1]) {
                y_off = (col - (screw_cols - 1) / 2) * screw_spacing_x * back_mount_span_scale;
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
                y_off = (col - (front_rail_cols - 1) / 2) * front_rail_spacing_x * front_mount_span_scale;
                translate([outer_front_x, y_off, rail_mount_z])
                    rotate([90, 0, 90])
                        lite_multipoint_rail_negative(1);
            }
        }

        if (left_wall_type == "rails_lite_multibin") {
            for (col = [0:side_rail_cols - 1]) {
                x_off = side_rail_mid_x + (col - (side_rail_cols - 1) / 2) * side_rail_spacing_x * side_mount_span_scale;
                translate([x_off, -outer_width / 2, rail_mount_z])
                    rotate([90, 0, 180])
                        lite_multipoint_rail_negative(1);
            }
        }

        if (right_wall_type == "rails_lite_multibin") {
            for (col = [0:side_rail_cols - 1]) {
                x_off = side_rail_mid_x + (col - (side_rail_cols - 1) / 2) * side_rail_spacing_x * side_mount_span_scale;
                translate([x_off, outer_width / 2, rail_mount_z])
                    rotate([90, 0, 0])
                        lite_multipoint_rail_negative(1);
            }
        }

        if (front_wall_type == "multiconnect") {
            for (col = [0:front_peg_cols - 1]) {
                y_off = (col - (front_peg_cols - 1) / 2) * front_peg_spacing_x * front_mount_span_scale;
                translate([outer_front_x + 5 * slot_tolerance - 0.73, y_off, cube_height - 5.5 - 10.15 * slot_tolerance])
                    rotate([0, 0, -90])
                        slotTool(cube_height);
            }
        }

        if (left_wall_type == "multiconnect") {
            for (col = [0:side_peg_cols - 1]) {
                x_off = side_rail_mid_x + (col - (side_peg_cols - 1) / 2) * side_peg_spacing_x * side_mount_span_scale;
                translate([x_off, -outer_width / 2 + 5 * slot_tolerance - 0.73, cube_height - 5.5 - 10.15 * slot_tolerance])
                    rotate([0, 0, 0])
                        slotTool(cube_height);
            }
        }

        if (right_wall_type == "multiconnect") {
            for (col = [0:side_peg_cols - 1]) {
                x_off = side_rail_mid_x + (col - (side_peg_cols - 1) / 2) * side_peg_spacing_x * side_mount_span_scale;
                translate([x_off, outer_width / 2 - 5 * slot_tolerance + 0.73, cube_height - 5.5 - 10.15 * slot_tolerance])
                    rotate([0, 0, 180])
                        slotTool(cube_height);
            }
        }

        if (front_wall_type == "screws") {
            for (col = [0:front_screw_cols - 1]) {
                y_off = (col - (front_screw_cols - 1) / 2) * front_screw_spacing_x * front_mount_span_scale;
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
                x_off = side_rail_mid_x + (col - (side_screw_cols - 1) / 2) * side_screw_spacing_x * side_mount_span_scale;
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
                x_off = side_rail_mid_x + (col - (side_screw_cols - 1) / 2) * side_screw_spacing_x * side_mount_span_scale;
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

rectangular_bin();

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
module snapConnectBacker(offset = 0, holdingTolerance=1, multiboard_snap_type="normal", debug_heavy_faces=false, anchor=CENTER, spin=0, orient=UP){
    attachable(anchor, spin, orient, size=[11.4465*2, 11.4465*2, 6.17+offset]){ 
    //bumpout profile
    bumpout = turtle([
        "ymove", -2.237,
        "turn", 40,
        "move", 0.557,
        "arcleft", 0.5, 50,
        "ymove", 0.252
        ]   );
    cutoutSides = multiboard_snap_type == "normal" ? [RIGHT, BACK, LEFT, FWD] : [RIGHT, LEFT];
    bumpoutSides = multiboard_snap_type == "normal" ? [RIGHT, BACK, LEFT, FWD] : [RIGHT, LEFT];

    down(6.2/2+offset/2)
    union(){
    side_len = 2*11.4465*sin(22.5);
    if (multiboard_snap_type == "moderate_weight")
        back(11.4465*cos(22.5) + 0.425) up(0)
            rotate([90,0,0])
                rotate([0,90,0])
                    linear_extrude(height=side_len, center=true, convexity=10)
                        polygon(points=[
                            [-0.425, 0],
                            [0.425, 0],
                            [-0.425, 2]
                        ]);
    if (multiboard_snap_type == "heavy_weight") {
        // 2D hook profile vertices (v0..v8). Each edge vi->v(i+1) maps to face label i+1 in debug mode.
        // Face 1: top lip, Face 2: nose shoulder, Face 3: outer drop, Face 4: lower nose,
        // Face 5: belly bottom, Face 6: inner rise, Face 7: throat, Face 8: root rise, Face 9: rear cap.
        heavy_profile = [
            [-0.55, -0.28],      // v0: rear top lip start
            [0.45, -0.18],       // v1: front top lip end
            [1.86, -0.75],   // v2: shoulder break
            [3.58, -2.55],   // v3: outer nose low point
            [2.46, -3.6],    // v4: lower nose tip
            [1.63, -4.56],    // v5: belly floor
            [0.32, -1.95],   // v6: inner vertical step
            [-1.56, -1.95],  // v7: throat back
            [0, 0.45]    // v8: rear upper return
        ];

        back(11.4465*cos(22.5) + 1.425) down(2.4)
            rotate([-90,0,0])
                rotate([0,90,0]) {
                    if (debug_heavy_faces) {
                        // Same index as face number: edge i (vi->v(i+1)) uses face_colors[i] and label i+1.
                        face_colors = ["red", "orange", "yellow", "lime", "cyan", "deepskyblue", "blue", "magenta", "white"];
                        color([0,0.6,0,0.45])
                            linear_extrude(height=side_len, center=true, convexity=10)
                                offset(r=0.36)
                                    offset(delta=-0.36)
                                        polygon(points=heavy_profile);

                        for (i = [0:len(heavy_profile)-1]) {
                            p1 = heavy_profile[i];
                            p2 = heavy_profile[(i+1) % len(heavy_profile)];
                            mid = [(p1[0]+p2[0])/2, (p1[1]+p2[1])/2];

                            color(face_colors[i % len(face_colors)])
                                linear_extrude(height=side_len, center=true, convexity=4)
                                    hull() {
                                        translate(p1) circle(r=0.08, $fn=12);
                                        translate(p2) circle(r=0.08, $fn=12);
                                    }

                            color(face_colors[i % len(face_colors)])
                                translate([mid[0], mid[1], side_len/2 + 0.12])
                                    linear_extrude(height=0.12)
                                        text(str(i+1), size=0.75, halign="center", valign="center");
                        }
                    } else {
                        linear_extrude(height=side_len, center=true, convexity=10)
                            offset(r=0.36)
                                offset(delta=-0.36)
                                    polygon(points=heavy_profile);
                    }
                }
    }
    diff("remove")
        //base
            oct_prism(h = 4.23, r = 11.4465, anchor=BOT) {
                //first bevel
                attach(TOP, BOT, shiftout=-0.01) oct_prism(h = 1.97, r1 = 11.4465, r2 = 12.5125, $fn =8, anchor=BOT)
                    //top - used as offset. Independen snap height is 2.2
                    attach(TOP, BOT, shiftout=-0.01) oct_prism(h = offset, r = 12.9885, anchor=BOTTOM);
                        //top bevel - not used when applied as backer
                        //position(TOP) oct_prism(h = 0.4, r1 = 12.9985, r2 = 12.555, anchor=BOTTOM);
            
            //end base
            //bumpouts
            attach(bumpoutSides,LEFT, shiftout=-0.01) down(0.87) fwd(1) scale([1,1,holdingTolerance]) rot([0,0,90]) offset_sweep(path = bumpout, height=3);
            //delete tools
            //Bottom and side cutout - 2 cubes that form an L (cut from bottom and from outside) and then rotated around the side
            tag("remove") 
                                    align(BOTTOM, cutoutSides, inside=true, shiftout=0.01, inset = 1.6) 
                                        cuboid([0.8,7.161,3.4], spin=cutoutSides[$idx]==RIGHT ? 0 : cutoutSides[$idx]==BACK ? 90 : cutoutSides[$idx]==LEFT ? 180 : 270)
                        align(RIGHT, [TOP]) cuboid([0.8,7.161,1], anchor=BACK);
            }
    }
    children();
    }

    //octo_prism - module that creates an oct_prism with anchors positioned on the faces instead of the edges (as per cyl default for 8 sides)
    module oct_prism(h, r=0, r1=0, r2=0, anchor=CENTER, spin=0, orient=UP) {
        attachable(anchor, spin, orient, size=[max(r*2, r1*2, r2*2), max(r*2, r1*2, r2*2), h]){ 
            down(h/2)
            if (r != 0) {
                // If r is provided, create a regular octagonal prism with radius r
                rotate (22.5) cylinder(h=h, r1=r, r2=r, $fn=8) rotate (-22.5);
            } else if (r1 != 0 && r2 != 0) {
                // If r1 and r2 are provided, create an octagonal prism with different top and bottom radii
                rotate (22.5) cylinder(h=h, r1=r1, r2=r2, $fn=8) rotate (-22.5);
            } else {
                echo("Error: You must provide either r or both r1 and r2.");
            }  
            children(); 
        }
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
if (mounting_system == "pegs_round") {
    // top J-hook peg row anchored to the top of the cube
    // top peg Z = cube_height - peg_d_base/2 - peg_offset
    // bottom peg Z = top peg Z - peg_spacing
    for (col = [0:peg_cols - 1]) {
        y_off = (col - (peg_cols - 1) / 2) * peg_spacing_x * back_mount_span_scale;
        difference() {
            translate([cube_x + cube_depth, y_off, cube_height - peg_d_base / 2 - peg_offset - peg_spacing_effective])
                rotate([0, 90, 0])
                    cylinder(h = peg_length, d1 = peg_d_base, d2 = peg_d_tip, $fn = 32);
            cylinder(h = cube_height + 1, d = inner_diameter, $fn = 128);
        }
    }
    // top J-hook peg row
    for (col = [0:peg_cols - 1]) {
        y_off = (col - (peg_cols - 1) / 2) * peg_spacing_x * back_mount_span_scale;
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
        y_off = (col - (peg_cols - 1) / 2) * peg_spacing_x * back_mount_span_scale;
        difference() {
            translate([cube_x + cube_depth - 1, y_off + 9.664 - 13.4, cube_height - 34.950])
                multiboard_peg_mounts(1);
            cylinder(h = cube_height + 1, d = inner_diameter, $fn = 128);
        }
    }
} else if (mounting_system == "push_fit_multiboard") {
    // push-fit pieces tiled on the cube wall using their 13.5 mm footprint
    for (col = [0:push_fit_cols - 1]) {
        y_off = (col - (push_fit_cols - 1) / 2) * push_fit_spacing_x * back_mount_span_scale;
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
    // multiboard snaps tiled on the cube wall using snapConnectBacker geometry
    for (col = [0:multiboard_snap_cols - 1]) {
        y_off = (col - (multiboard_snap_cols - 1) / 2) * multiboard_snap_spacing_x * back_mount_span_scale;
        for (row = [0:multiboard_snap_rows - 1]) {
            z_off = multiboard_snap_row_start_z + row * multiboard_snap_spacing_z;
            // Conditional snap type: use multiboard_snap_type only for top row if not normal, otherwise normal
            snap_type = (row == multiboard_snap_rows - 1 && multiboard_snap_type != "normal") ? multiboard_snap_type : "normal";
            difference() {
                translate([cube_x + cube_depth + multiboard_snap_depth / 2, y_off, z_off])
                    rotate([90, 0, 0])
                        rotate([0, -90, 0])
                            snapConnectBacker(
                                offset = 0,
                                holdingTolerance = holdingTolerance,
                                multiboard_snap_type = snap_type,
                                debug_heavy_faces = debug_heavy_fases);
                cylinder(h = cube_height + 1, d = inner_diameter, $fn = 128);
            }
        }
    }
} else if (mounting_system == "hooks_skadis") {
    // SKADIS hooks on peg_spacing grid, anchored from the cube top.
    for (col = [0:skadis_cols - 1]) {
        y_off = (col - (skadis_cols - 1) / 2) * skadis_spacing_x * back_mount_span_scale;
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
        y_off = (col - (opengrid_snap_cols - 1) / 2) * opengrid_snap_spacing_x * back_mount_span_scale;
        for (row = [0:opengrid_snap_rows - 1]) {
            z_off = opengrid_snap_row_start_z + row * opengrid_snap_spacing_z;
            // Conditional snap body type: Directional only for top row if requested, Symmetric for all others
            snap_body_type = (row == opengrid_snap_rows - 1 && opengrid_snap_body == "Directional") ? "Directional" : "Symmetric";
            difference() {
                translate([cube_x + cube_depth, y_off - og_snap_width / 2, z_off - 12.1])
                    rotate([0, 90, 0])
                        rotate([0, 0, 90])
                            opengrid_bare_snap(snap_body_type, opengrid_snap_fitment, opengrid_snap_thickness);
                cylinder(h = cube_height + 1, d = inner_diameter, $fn = 128);
            }
        }
    }
}



// --- Multiboard peg module (from mb-pegs.scad-v2.scad) ---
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
module opengrid_bare_snap(snap_body, fitment, thickness) {
    body_mode = (snap_body == "Directional") ? "Directional" : "Symmetric";
    // Base geometry is authored at 6.8 mm and scaled to requested thickness.
    scale([1, 1, thickness / 6.8])
        og_opengrid_snap(body_mode, fitment);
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


module og_snap_tab_large(fitment) { og_snap_tab(x_scale = 1.0, y_scale = 1.0, z_scale = fitment); }

module og_snap_tab_small(fitment) { og_snap_tab(x_scale = 0.8, y_scale = 0.5, z_scale = fitment); }


module og_top_tab(body, fitment) {
    if (body == "Directional") {
        translate([(og_snap_width + 14) / 2, og_snap_width - og_snap_part_overlap, 1.4])
            rotate([90, 0, 180]) og_snap_tab_large(fitment = 1.0);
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


module og_opengrid_snap(snap_body, fitment) {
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
        og_top_tab(body = snap_body, fitment = fitment);
        og_bottom_tab(fitment = fitment);
        og_left_tab(fitment = fitment);
        og_right_tab(fitment = fitment);
    }
}
