// Example Gridfinity bins for the listing images of the Gridfinity holder: one hollow bin, drawn from
// the community specification. Not part of the listing files. Used by gridfinity.py.
w = 1; d = 1; h = 6; // units: width (y), depth (x), height
$fn = 48;
module slab(inset, z) {
    r = 3.75 - inset;
    translate([0, 0, z]) linear_extrude(height = 0.001) hull()
        for (x = [-1, 1], y = [-1, 1]) translate([x * (sx / 2 - inset - r), y * (sy / 2 - inset - r)]) circle(r = r);
}
module solid(p) for (i = [0:len(p) - 2]) hull() { slab(p[i][0], p[i][1]); slab(p[i + 1][0], p[i + 1][1]); }
sx = d * 42 - 0.5; sy = w * 42 - 0.5;
difference() {
    union() {
        solid([[0, 4.75], [0, h * 7 + 3.8]]);
        cx = max(1, floor(d)); cy = max(1, floor(w)); ux = d / cx * 42; uy = w / cy * 42;
        for (i = [0:cx - 1], j = [0:cy - 1])
            translate([(i - (cx - 1) / 2) * ux, (j - (cy - 1) / 2) * uy, 0]) one_foot(ux - 0.5, uy - 0.5);
    }
    solid([[1.2, 7], [1.2, h * 7 - 2.6], [2.6, h * 7 - 1.2], [2.6, h * 7], [1.9, h * 7 + 0.7], [1.9, h * 7 + 2.5], [0.3, h * 7 + 4.1]]);
}
module one_foot(a, b) {
    module s(inset, z) { r = 3.75 - inset; translate([0, 0, z]) linear_extrude(height = 0.001) hull()
        for (x = [-1, 1], y = [-1, 1]) translate([x * (a / 2 - inset - r), y * (b / 2 - inset - r)]) circle(r = r); }
    p = [[2.95, 0], [2.15, 0.8], [2.15, 2.6], [0, 4.75], [0, 5]];
    for (i = [0:3]) hull() { s(p[i][0], p[i][1]); s(p[i + 1][0], p[i + 1][1]); }
}
