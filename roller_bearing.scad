// Print-in-place roller bearing for an 8 mm shaft (test part for the differential)
//
// Inner ring, outer ring and rollers print together, already assembled, flat
// on the bed. Each roller stands upright (round in every layer) and has a
// shallow double taper (cone_a from vertical) that runs in matching V races
// in both rings, so the rollers are captured without a cage. Every sloped
// surface is within cone_a of vertical, so nothing needs support.
//
// After printing: twist the outer ring firmly against the inner ring to break
// any first-layer bond, then spin it a few dozen turns to run it in.
// Tuning: if it fused, raise `gap`; if it rattles, lower it.

include <BOSL2/std.scad>

/* [Shaft] */
shaft_d   = 8;      // aluminium rod
bore_clr  = 0.4;    // bore = shaft_d + bore_clr: slips on easily

/* [Bearing] */
width     = 7;      // ring width = roller height
cone_a    = 30;     // roller taper, degrees from vertical (<= 45 for printing)
roller_re = 1.8;    // roller radius at its ends (it is widest in the middle)
gap       = 0.35;   // gap between moving surfaces, measured normal to them
roller_sp = 0.8;    // minimum space between neighbouring rollers
inner_wall = 1.2;   // thinnest part of the inner ring (at the bottom of its V)
outer_wall = 2.0;   // thinnest part of the outer ring (behind its ridge)
ch        = 0.5;    // chamfers (first layer + edges)

$fa = 1; $fs = 0.3;

// ---------- derived ----------
bore_r = (shaft_d + bore_clr) / 2;
t      = tan(cone_a);
roller_rm = roller_re + (width/2) * t;          // roller radius in the middle
c      = gap / cos(cone_a);                     // radial clearance giving a normal gap
pitch_r = bore_r + inner_wall + roller_rm + c;  // roller centre circle
od     = 2 * (pitch_r + roller_rm + c + outer_wall);
n_rollers = floor(360 / (2 * asin((roller_rm + roller_sp/2) / pitch_r)));
zc_ring   = ch / (1 + t);                       // where a 45 deg chamfer meets a race cone
zc_roller = ch / (1 - t);                       // ...or a roller cone

echo(str("Roller bearing: bore ", 2*bore_r, ", OD ", od, ", width ", width,
         ", ", n_rollers, " rollers of ", 2*roller_rm, " / ", 2*roller_re, " mm dia"));

// ---------- parts (2D profiles in (r, z), revolved) ----------
// race radius at height z: rings follow the roller cone, offset by c
function roller_r(z) = roller_rm - abs(z - width/2) * t;

module inner_ring() {
    ri = function(z) pitch_r - c - roller_r(z);
    rotate_extrude() polygon([
        [bore_r + ch, 0], [ri(0) - ch, 0], [ri(zc_ring), zc_ring],
        [ri(width/2), width/2],
        [ri(width - zc_ring), width - zc_ring], [ri(width) - ch, width],
        [bore_r + ch, width], [bore_r, width - ch], [bore_r, ch]
    ]);
}

module outer_ring() {
    ro = function(z) pitch_r + c + roller_r(z);
    rotate_extrude() polygon([
        [ro(0) + ch, 0], [od/2 - ch, 0], [od/2, ch], [od/2, width - ch], [od/2 - ch, width],
        [ro(width) + ch, width], [ro(width - zc_ring), width - zc_ring],
        [ro(width/2), width/2],
        [ro(zc_ring), zc_ring]
    ]);
}

module roller() {
    rotate_extrude() polygon([
        [0, 0], [roller_r(0) - ch, 0], [roller_r(zc_roller), zc_roller],
        [roller_r(width/2), width/2],
        [roller_r(width - zc_roller), width - zc_roller], [roller_r(width) - ch, width],
        [0, width]
    ]);
}

module rollers() {
    for (i = [0 : n_rollers - 1]) zrot(i * 360 / n_rollers) right(pitch_r) roller();
}

module roller_bearing() {
    inner_ring();
    outer_ring();
    rollers();
}

part = "bearing";  // [bearing, section, inner_ring, outer_ring, rollers]
if (part == "bearing") roller_bearing();
else if (part == "section") difference() { roller_bearing(); cube([100, 100, 100], anchor=BACK); }
else if (part == "inner_ring") inner_ring();
else if (part == "outer_ring") outer_ring();
else if (part == "rollers") rollers();
