// Print-in-place gear bearing for an 8 mm shaft (test part for the differential)
//
// A planetary gear set used as a bearing: the inner ring is a sun gear, the
// rollers are planet gears and the outer ring is an internal ring gear. The
// teeth keep every planet locked in its slot, so the rollers can't bunch up
// or rub on each other, and the herringbone (V) teeth hold the planets in
// place axially. Everything prints together, already assembled, flat on the
// bed, with no supports (the V is `helix` degrees from vertical).
//
// After printing: hold the inner ring and twist the outer ring firmly to break
// any first-layer bond, then spin it a few dozen turns to run it in.
// Tuning: if it fused, raise `backlash` / `tip_clr`; if it is sloppy, lower them.

include <BOSL2/std.scad>
include <BOSL2/gears.scad>

/* [Shaft] */
shaft_d   = 8;      // aluminium rod
bore_clr  = 0.4;    // bore = shaft_d + bore_clr: slips on easily

/* [Gears] */
// v2 (after the first print): planets came loose between the rings with
// mod 0.8 / backlash 0.35 / tip_clr 0.4 / 2 mm wall. Bigger teeth engage
// deeper, smaller gaps leave less play, a thicker ring flexes less.
mod       = 1.0;    // gear module (normal module of the helical teeth)
max_ring_teeth = 28; // planetary_gears() picks sun 15 / planet 6 / ring 27 from this
planets   = 6;      // (sun + ring teeth) must divide evenly by this
width     = 8;      // bearing width
helix     = 30;     // herringbone angle from vertical (<= 45 for printing)
backlash  = 0.2;    // per gear: thins every tooth for a print-in-place gap
tip_clr   = 0.25;   // gap between tooth tips and the roots they face
outer_wall = 3;     // ring gear wall behind its tooth roots
ch        = 0.5;    // chamfers (first layer + edges)

$fa = 1; $fs = 0.3;
eps = 0.01;

// ---------- derived ----------
// BOSL2's planetary_gears() works out the profile shifts (needed for gears this
// small), the planet positions and the tooth phases. It chooses the tooth
// counts too (the sun/ring ratio of ~2 only steers which set it picks).
gd = planetary_gears(n=planets, max_teeth=max_ring_teeth, sun_ring=2, mod=mod, helical=helix);
g_sun = gd[0]; g_ring = gd[1]; g_pl = gd[2];
sun_teeth = g_sun[1]; ring_teeth = g_ring[1]; planet_teeth = g_pl[1];
assert((sun_teeth + ring_teeth) % planets == 0, "planets would not be evenly spaced; try another max_ring_teeth");
sun_shift = g_sun[2]; ring_shift = g_ring[2]; pl_shift = g_pl[2];

bore_r   = (shaft_d + bore_clr) / 2;
// helical gears: BOSL2 treats mod as the normal module, so pitch radii grow by 1/cos(helix)
sun_r    = pitch_radius(mod=mod, teeth=sun_teeth, helical=helix);
planet_r = pitch_radius(mod=mod, teeth=planet_teeth, helical=helix);
ring_r   = pitch_radius(mod=mod, teeth=ring_teeth, helical=helix);
orbit_r  = norm(g_pl[4][0]);                       // planet centres (with profile shift)
sun_tip  = outer_radius(mod=mod, teeth=sun_teeth, helical=helix, profile_shift=sun_shift);
pl_tip   = outer_radius(mod=mod, teeth=planet_teeth, helical=helix, profile_shift=pl_shift);
sun_root = sun_r - mod * (1.25 - sun_shift) - tip_clr;
ring_tip = ring_r - mod * (1 + abs(ring_shift));   // inner tips of the ring teeth (conservative)
od       = 2 * (ring_r + mod * (1.25 + abs(ring_shift)) + tip_clr + outer_wall);
assert(2 * orbit_r * sin(180/planets) > 2 * pl_tip + 0.8, "planets would touch each other");
assert(sun_root - bore_r >= 1.2, "inner ring too thin around the bore");

echo(str("Gear bearing: bore ", 2*bore_r, ", OD ", od, ", width ", width, ", ",
         planets, " planets of ", planet_teeth, " teeth (", 2*pl_tip, " mm); profile shifts sun ",
         sun_shift, ", planet ", pl_shift, ", ring ", ring_shift));

// External gear chamfered top and bottom (keeps the first layer clear)
module chamfered(tip_r) {
    intersection() {
        children();
        cyl(r=tip_r, h=width, chamfer=ch, anchor=BOTTOM);
    }
}

module sun() {
    difference() {
        chamfered(sun_tip)
            spur_gear(mod=mod, teeth=sun_teeth, thickness=width, helical=helix, herringbone=true,
                      backlash=backlash, clearance=tip_clr, profile_shift=sun_shift, slices=12,
                      gear_spin=g_sun[3], anchor=BOTTOM);
        down(eps) cyl(r=bore_r, h=width + 2*eps, chamfer=-ch, anchor=BOTTOM);
    }
}

// planet i in place (planets get the opposite helix)
module planet(i=0) {
    move(g_pl[4][i]) chamfered(pl_tip)
        spur_gear(mod=mod, teeth=planet_teeth, thickness=width, helical=-helix, herringbone=true,
                  backlash=backlash, clearance=tip_clr, profile_shift=pl_shift, slices=12,
                  gear_spin=g_pl[3][i], anchor=BOTTOM);
}

module planets_all() { for (i = [0 : planets - 1]) planet(i); }

module ring() {
    difference() {
        ring_gear(mod=mod, teeth=ring_teeth, thickness=width, helical=helix, herringbone=true,
                  backlash=backlash, clearance=tip_clr, profile_shift=ring_shift, slices=12, or=od/2,
                  gear_spin=g_ring[3], anchor=BOTTOM);
        // open the tooth tips at top and bottom (first layer), chamfer the outside edge
        for (z = [0, width]) up(z) cyl(r1=ring_tip + ch, r2=ring_tip - eps, h=2*ch, anchor=CENTER);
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
