// Print-in-place gear bearing v3b for an 8 mm shaft (test part for the differential)
// v3b = v3 with bigger planets (7 teeth instead of 6). All settings below work in
// OpenSCAD's Customizer (Window > Customizer).
//
// A planetary gear set used as a bearing (sun = inner ring, planets = rollers,
// internal ring gear = outer ring), with straight spur teeth above and below a
// band in the middle:
//   - each planet has a raised V band (a double cone) around its middle,
//   - the sun and the ring gear have a matching V groove through their teeth.
// The band and grooves sit on the rolling (pitch) circles, so the band rolls in
// step with the teeth. The bands hold the planets in axially; the teeth only
// keep them spaced. Every slope is 45 deg (band, grooves, and the trimmed tooth
// ends next to the band), so it prints in place with no supports.
//
// After printing: hold the inner ring and twist the outer ring firmly to break
// any first-layer bond, then spin it a few dozen turns to run it in.
// Tuning: fused -> raise backlash / tip_clr / band_gap; sloppy -> lower them.

include <BOSL2/std.scad>
include <BOSL2/gears.scad>

/* [Shaft] */
shaft_d   = 8;      // aluminium rod
bore_clr  = 0.4;    // bore = shaft_d + bore_clr (8.4 slipped on in the v1 test)

/* [Gears] */
mod       = 1.0;    // gear module
max_ring_teeth = 32; // planetary_gears() picks the tooth counts: 32 -> 17 / 7 / 31 (28 -> 15 / 6 / 27)
planets   = 6;      // (sun + ring teeth) must divide evenly by this
gear_h    = 4.5;    // height of each toothed section (top and bottom)
backlash  = 0.2;    // per gear: thins every tooth for a print-in-place gap
tip_clr   = 0.25;   // gap between tooth tips and the roots they face

/* [Band] */
band_d    = 1.5;    // how far the planet band sticks out (= groove depth)
band_flat = 1;      // flat on the band above and below the V
band_gap  = 0.4;    // radial gap between the bands (normal gap on the V = band_gap * cos 45)

/* [Rings] */
outer_wall = 3;     // ring gear wall behind its tooth roots
ch        = 0.5;    // chamfers (first layer + edges)

$fa = 1; $fs = 0.3;
eps = 0.01;

// ---------- derived ----------
gd = planetary_gears(n=planets, max_teeth=max_ring_teeth, sun_ring=2, mod=mod, helical=0);
g_sun = gd[0]; g_ring = gd[1]; g_pl = gd[2];
sun_teeth = g_sun[1]; ring_teeth = g_ring[1]; planet_teeth = g_pl[1];
assert((sun_teeth + ring_teeth) % planets == 0, "planets would not be evenly spaced; try another max_ring_teeth");
sun_shift = g_sun[2]; ring_shift = g_ring[2]; pl_shift = g_pl[2];

bore_r  = (shaft_d + bore_clr) / 2;
orbit_r = norm(g_pl[4][0]);                          // planet centres
// rolling (operating pitch) radii: ring = sun + 2 planets, so both meshes share them
op_sun    = orbit_r * sun_teeth / (sun_teeth + planet_teeth);
op_planet = orbit_r * planet_teeth / (sun_teeth + planet_teeth);
op_ring   = orbit_r * ring_teeth / (sun_teeth + planet_teeth);
// band surfaces (the flats), gaps split so the planet band rolls on the pitch circles
pb_r = op_planet;                 // planet band flat
sb_r = op_sun - band_gap;         // sun band flat
rb_r = op_ring + band_gap;        // ring band flat

ring_r  = pitch_radius(mod=mod, teeth=ring_teeth);
sun_tip = outer_radius(mod=mod, teeth=sun_teeth, profile_shift=sun_shift);
pl_tip  = outer_radius(mod=mod, teeth=planet_teeth, profile_shift=pl_shift);
ring_tip = ring_r - mod * (1 - ring_shift) - 0.05;   // inner tips of the ring teeth (shift moves them out; measured)
od      = 2 * (ring_r + mod * (1.25 + abs(ring_shift)) + tip_clr + outer_wall);

band_h  = 2 * (band_d + band_flat);                   // band height
trans_h = max(pl_tip - pb_r, sun_tip - sb_r, rb_r - ring_tip) + 0.2;  // 45 deg tooth trim next to the band
width   = 2 * (gear_h + trans_h) + band_h;
zc      = width / 2;                                  // band centre height

assert(sb_r - band_d - bore_r >= 1.5, "inner ring too thin under the groove");
assert(2 * orbit_r * sin(180/planets) > 2 * max(pl_tip, pb_r + band_d) + 0.8, "planets would touch each other");

echo(str("Gear bearing v3b: bore ", 2*bore_r, ", OD ", od, ", width ", width, ", ",
         sun_teeth, "/", planet_teeth, "/", ring_teeth, " teeth, ", planets, " planets; band ",
         2*pb_r, " mm + ", band_d, " V"));

// ---------- profiles ----------
// V offset at height z: band_d at the band centre, 0 at the flats, 45 deg
function vee(z) = max(0, band_d - abs(z - zc));

// External gear trimmed so its teeth climb 45 deg away from the band, plus the band itself
module external_part(teeth, shift, spin, tip_r, flat_r, band_sign) {
    union() {
        intersection() {
            spur_gear(mod=mod, teeth=teeth, thickness=width, backlash=backlash, clearance=tip_clr,
                      profile_shift=shift, gear_spin=spin, anchor=BOTTOM);
            // envelope: the band surface inside the band (including a groove, if any),
            // growing 45 deg beyond it; chamfered ends
            rotate_extrude() polygon(concat(
                [[0, 0], [tip_r - ch, 0], [tip_r, ch],
                 [tip_r, zc - band_h/2 - (tip_r - flat_r)]],
                [for (z = [zc - band_h/2, zc - band_d, zc, zc + band_d, zc + band_h/2])
                    [flat_r + min(0, band_sign) * vee(z), z]],
                [[tip_r, zc + band_h/2 + (tip_r - flat_r)],
                 [tip_r, width - ch], [tip_r - ch, width], [0, width]]));
        }
        // the band: flat cylinder, with the V added (+1, planet) or cut (-1, sun)
        rotate_extrude() polygon(concat(
            [[0, zc - band_h/2]],
            [for (z = [zc - band_h/2, zc - band_d, zc, zc + band_d, zc + band_h/2]) [flat_r + band_sign * vee(z), z]],
            [[0, zc + band_h/2]]));
    }
}

module sun() {
    difference() {
        external_part(sun_teeth, sun_shift, g_sun[3], sun_tip, sb_r, -1);
        down(eps) cyl(r=bore_r, h=width + 2*eps, chamfer=-ch, anchor=BOTTOM);
    }
}

module planet(i=0) {
    move(g_pl[4][i]) external_part(planet_teeth, pl_shift, g_pl[3][i], pl_tip, pb_r, +1);
}

module planets_all() { for (i = [0 : planets - 1]) planet(i); }

module ring() {
    difference() {
        union() {
            // BOSL2's ring gear outline pinches to a point at some tooth roots with this
            // much profile shift (non-manifold edges in the STL). Growing then shrinking
            // the 2D outline by 0.01 mm fills those points; the teeth are unchanged.
            linear_extrude(width) offset(r=-0.01) offset(r=0.01)
                ring_gear2d(mod=mod, teeth=ring_teeth, backlash=backlash, clearance=tip_clr,
                            profile_shift=ring_shift, or=od/2, gear_spin=g_ring[3]);
            // solid band ring (fills the tooth valleys in the band)
            rotate_extrude() polygon([[rb_r, zc - band_h/2], [od/2 - 0.5, zc - band_h/2],
                                      [od/2 - 0.5, zc + band_h/2], [rb_r, zc + band_h/2]]);
        }
        // cut: inside the band flat + groove, teeth trimmed 45 deg next to the band,
        // tooth tips opened at the top and bottom faces
        rotate_extrude() polygon([
            [0, -1], [ring_tip + ch + 1, -1], [ring_tip - eps, ch],
            [ring_tip - eps, zc - band_h/2 - (rb_r - ring_tip)],
            [rb_r, zc - band_h/2], [rb_r, zc - band_d], [rb_r + band_d, zc], [rb_r, zc + band_d],
            [rb_r, zc + band_h/2],
            [ring_tip - eps, zc + band_h/2 + (rb_r - ring_tip)],
            [ring_tip - eps, width - ch], [ring_tip + ch + 1, width + 1], [0, width + 1]]);
        // chamfer the outside edges
        difference() {
            down(1) cyl(r=od/2 + 1, h=width + 2, anchor=BOTTOM);
            cyl(r=od/2, h=width, chamfer=ch, anchor=BOTTOM);
        }
    }
}

module gear_bearing() { sun(); planets_all(); ring(); }

part = "bearing";  // [bearing, section, sun, planets, ring]
if (part == "bearing") gear_bearing();
else if (part == "section") difference() { gear_bearing(); cube([100, 100, 100], anchor=BACK); }
else if (part == "sun") sun();
else if (part == "planets") planets_all();
else if (part == "ring") ring();
