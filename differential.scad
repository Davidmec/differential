// Working open differential (demonstrator) for FDM printing (Bambu Lab P1S)
//
// Layout: like a car's rear axle. A drive shaft along Y (perpendicular to the
// axles) carries a bevel pinion that drives a bevel ring gear on the carrier.
// The drive shaft is an 8 x 100 mm aluminium rod (full length, uncut) running in
// two printed bushing posts; the pinion and the hand wheel clamp onto it.
// The carrier is open: the ring gear, its hub and two bosses with a half groove
// for the spider cross pin; two caps screw onto the bosses over the pin ends
// (like the shaft caps on the base). Each output: a printed axle sleeve keys into the
// side gear by a hex and clamps onto an 8 x 100 mm rod; the rod runs out to a
// bushing post and the output wheel clamps onto its end. Sleeve A turns inside
// the carrier hub; sleeve B runs straight in upright B, and its collar takes the
// side gear's thrust.
// Turn the hand wheel: both output wheels turn together. Hold one output wheel:
// the other turns twice as fast. Hold the hand wheel: the outputs counter-rotate.
//
// Axes (assembly): X = output axle, Z = up, carrier axis at height H.
//
// Hardware: 25x M2x10 screws (self-tapping into printed pilot holes), 3x 8x100 mm
//   aluminium rods. 4 hold the two cross-pin caps, 12 hold the six bearing caps,
//   6 are pinch bolts (pinion, hand wheel, 2 axle sleeves, 2 output wheels).
//   1x 8 mm aluminium rod, ~49.5 mm (half of an 8x100 rod), as the spider cross pin.
//
// Set `part` to render one part in its print orientation, "plate" for all
// moving parts, "plate_stand" for base + caps, or "assembly" / "exploded".
//
// Print notes (0.2 mm layers, PLA/PETG, 3 walls, 25-40% infill):
//   carrier: ring back on the bed, teeth and bosses up (no supports); hub spacer: standing up
//   cross-pin caps: groove up
//   bevel gears: flat back face down
//   pinion, axle sleeves, wheels: clamp hub / wheel down; base: as is;
//   bearing caps: flat top down
//
// Assembly: put side gear A in the carrier, drop the spiders onto the cross pin,
// lay it in the carrier's groove and screw on the two pin caps. Lay the carrier
// into upright A's cradle. Slide the pinion onto the
// rod (rod end 1.5 mm short of the pinion tip), lay the rod in the two posts,
// slide the hand wheel on flush with the rod end, push the pinion into mesh and
// tighten both pinch bolts. Push sleeve A through the carrier hub into side
// gear A; put side gear B on sleeve B and lay it in upright B, in mesh. Slide each output rod through its sleeve until it stops 1 mm
// short of the cross pin, lay it in its post, slide the wheel on flush with the
// rod end and tighten the sleeve and wheel pinch bolts. Screw on all caps (2 each).
// Grease the gear teeth and the cross pin lightly.

include <BOSL2/std.scad>
include <BOSL2/gears.scad>

part = "assembly"; // [assembly, exploded, plate, plate_stand, carrier, hub_spacer, pin_cap, side_gear, spider_gear, axle_sleeve, axle_sleeve_b, thrust_washer, output_wheel, pinion, pinion_hub, hand_wheel, drive_collar, base, bearing_cap, bearing_cap_b, post_cap, axle_cap]

/* [Gears] */
bevel_mod     = 2;     // module of the bevel gears
side_teeth    = 18;    // side (axle) bevel gears
spider_teeth  = 12;    // spider bevel gears
ring_mod      = 2;     // module of the ring + pinion (bevel)
ring_teeth    = 40;
pinion_teeth  = 13;    // 40:13 = 3.08:1, odd count spreads the wear
ring_face     = 8;     // face width of ring + pinion teeth
pinion_bottom = 3;     // pinion: pitch base to back face
backlash      = 0.15;  // per gear mesh
pa            = 20;    // pressure angle

/* [Fits] */
clr           = 0.25;  // radial clearance for rotating fits
hex_clr       = 0.3;   // across-flats clearance for hex sockets
thrust_gap    = 0.3;   // axial gap behind gears

/* [Shafts & pin] */
sleeve_d      = 13;    // axle sleeve, turns in the carrier hub
hex_af        = 11;    // hex key between axle sleeve and side gear (across flats)
pin_d         = 8;     // spider cross pin: 8 mm aluminium rod...
pin_len       = 49.5;  // ...half of an 8 x 100 mm rod (cut)
pin_len_max   = 51;    // longest rod the closed-end groove accepts
axle_stop     = 9.5;   // sleeve hex ends / output rods start this far from the carrier centre
hub_d         = 20;    // carrier bearing hubs

/* [Carrier] */
side_bottom   = 4;     // side gear: pitch base to back face
spider_bottom = 3;     // spider gear: pitch base to back face
end_wall      = 5;     // carrier end wall thickness
shell_r       = 30;    // carrier outer radius
pin_cap_w     = 19;        // cross-pin cap and boss width (across the pin)
boss_flare    = 1.5;       // pin boss width at the ring face, as a multiple of the cap width
boss_fillet   = pin_cap_w * (boss_flare - 1) / 2;  // fillet reach sideways, each side (4.75 mm)
boss_fillet_h = 0.75;      // fillet height, as a fraction of the boss height (elliptical sweep)

/* [Stand] */
upright_t     = 10;    // thickness of the bearing uprights (along X)
base_t        = 5;     // base plate thickness
cap_h         = 16;    // bearing cap height above shaft axis
H             = 50;    // shaft axis height above the base top
wheel_r       = 30;    // output wheel radius
handwheel_r   = 22;
wheel_t       = 5;
shaft_overhang = 40;   // the rods may hang this far past the edge of the base (saves plastic)
base_edge     = 10;    // base plate beyond the outer face of the outer posts

/* [Drive shaft: aluminium rod, used at full length] */
rod_d         = 8;
rod_len       = 100;
rod_bush      = rod_d + 0.5;   // printed bushing bore: slips on easily
rod_clamp     = rod_d + 0.3;   // clamp hub bore, closed by the pinch bolt
clamp_d       = 20;    // clamp hub diameter
clamp_len     = 10;    // clamp hub length
post_t        = 12;    // bushing post thickness (along Y)
post_w        = 24;    // bushing post width (along X)

/* [Lightening pockets (I-beam sections)] */
web_t         = 3;     // web left in the middle of the uprights
post_web_t    = 4;     // web left in the middle of the bushing posts
flange_w      = 6;     // flanges left at the edges of uprights and posts
pocket_floor  = 6;     // solid material above the base plate
pocket_roof   = 4;     // solid material below a bearing bore
web_border    = 3;     // web left around the window through each upright web (and above/below post windows)
post_web_border = 2;   // web left beside the window through each post web

/* [Hardware: M2 x 10 everywhere] */
screw_len     = 10;
m2_pilot      = 1.7;   // self-tapping pilot hole
m2_free       = 2.4;
m2_head_d     = 4.4;
// Receiving (threaded) holes taper from the mouth to the bottom and start with a
// 45 deg lead-in, so the screw finds the hole and starts cutting straight.
pilot_mouth   = m2_pilot + 0.2;   // 1.9 at the mouth...
pilot_tip     = m2_pilot - 0.1;   // ...1.6 at the bottom
pilot_lead    = 0.4;              // 45 deg lead-in chamfer depth

/* [Cap alignment pegs] */
// Every cap sits on two pegs. Only the cross-pin caps on the carrier are
// screwed; the stand caps (uprights, posts) are held by the pegs alone.
peg_d         = 3;
peg_len       = 3;     // peg length below the cap's bottom face
peg_fit       = 0.15;  // hole = peg_d + peg_fit: snug, since the stand caps have no screws

$fa = 1; $fs = 0.4;
eps = 0.01;

// ---------- derived ----------
side_r    = pitch_radius(mod=bevel_mod, teeth=side_teeth);
spider_r  = pitch_radius(mod=bevel_mod, teeth=spider_teeth);
side_back = spider_r + side_bottom;          // x of side gear back face
spider_back = side_r + spider_bottom;        // z of spider back face
cav_end   = side_back + thrust_gap;          // inner face of carrier end wall
spider_seat = spider_back + thrust_gap;      // flat seat behind spiders
cav_r     = side_r + bevel_mod + 1.5;        // cavity radius for side gears
spider_cav_r = spider_r + bevel_mod + 1.5;   // cavity radius around spiders
half_len  = cav_end + end_wall;              // split plane to outer end face
up_in     = half_len + 0.5;                  // inner face of uprights
up_out    = up_in + upright_t;
hub_end   = up_out + 1;                      // carrier hub outer end
pin_groove = pin_d + 0.2;                    // pin groove: snug, the caps clamp the pin
pin_slot  = pin_len_max + 0.5;               // groove length, closed at both ends (0.5 mm end play at max)
assert(pin_len <= pin_len_max, "cross pin is longer than the groove");
assert(pin_slot/2 <= shell_r - 2, "groove would break out of the bosses");
// Ring + pinion: both pitch apexes at the carrier centre (pinion axis = assembly Y
// through x=0, z=H). The ring's back face is the end face of carrier A.
ring_r    = pitch_radius(mod=ring_mod, teeth=ring_teeth);
pinion_r  = pitch_radius(mod=ring_mod, teeth=pinion_teeth);
ring_bottom = half_len - pinion_r;           // ring pitch base sits at x = pinion_r
// drive shaft stations along assembly Y (pinion on -Y)
pin_back_y  = -ring_r - pinion_bottom;       // pinion back face
pin_hub_y   = pin_back_y - clamp_len;        // pinion clamp hub end (thrust face)
rod_front_y = -ring_r * (1 - ring_face / sqrt(ring_r^2 + pinion_r^2)) - 1.5; // 1.5 mm short of the pinion tip
rod_rear_y  = rod_front_y - rod_len;         // rear end of the drive rod
post_f_y    = pin_hub_y - 0.5;               // front face of the front post
// the base ends shaft_overhang short of the rod end; the rear post stands base_edge in from it
post_r_y    = rod_rear_y + shaft_overhang + base_edge;  // rear face of the rear post
hw_y0       = rod_rear_y;                    // hand wheel outer face, flush with the rod end
collar_y1   = post_r_y - 0.5;                // drive collar thrust face on the rear post (stops the rod
                                             // sliding toward the ring; the pinion hub stops the other way)

echo(str("Pitch radii: side ", side_r, ", spider ", spider_r, ", ring ", ring_r, ", pinion ", pinion_r,
         "; carrier length ", 2*hub_end, "; cross pin length ", pin_len,
         "; visible drive shaft between posts ", (post_f_y - post_t) - (post_r_y + post_t)));

// ---------- helpers ----------
// Threaded pilot hole, mouth at z=0, going down -Z
module pilot_hole(depth) {
    up(eps) cyl(d1=pilot_tip, d2=pilot_mouth, h=depth + eps, anchor=TOP);
    up(eps) cyl(d1=pilot_mouth, d2=pilot_mouth + 2*(pilot_lead + eps), h=pilot_lead + eps, anchor=TOP);
}
// Alignment peg hanging down from a cap face at z=0, and its hole (mouth at z=0)
module cap_peg() { up(eps) cyl(d=peg_d, h=peg_len + eps, anchor=TOP, chamfer1=0.4); }
module peg_hole() {
    up(eps) cyl(d=peg_d + peg_fit, h=peg_len + 0.5 + eps, anchor=TOP);
    up(eps) cyl(d1=peg_d + peg_fit, d2=peg_d + peg_fit + 2*(0.4 + eps), h=0.4 + eps, anchor=TOP);
}

module hex_prism(af, h) {
    linear_extrude(h) hexagon(id=af);
}

// Lightening pocket cut into a face: the face is the plane y=0, the pocket goes
// d deep into +Y, w wide (centred on X), from z0 to z1 at the face. Its ceiling
// slopes 45 deg down into the pocket so it prints without support.
module pocket_45(w, z0, z1, d) {
    hull() {
        translate([-w/2, -1, z0]) cube([w, 1 + eps, z1 - z0]);
        translate([-w/2, d - eps, z0]) cube([w, eps, max(eps, z1 - z0 - d)]);
    }
}

// ---------- gears ----------
// Side gear, in its natural position: apex at origin, axis +Z, back face at -Z.
module side_gear(phase=0) {
    difference() {
        bevel_gear(mod=bevel_mod, teeth=side_teeth, mate_teeth=spider_teeth,
                   bottom=side_bottom, spiral=0, cutter_radius=0, slices=1, backlash=backlash,
                   pressure_angle=pa, gear_spin=phase, anchor="pitchbase");
        down(side_bottom + 1) linear_extrude(50) hexagon(id=hex_af + hex_clr);
        // chamfer the hex socket entry
        down(side_bottom + eps) cyl(d1=hex_af/cos(30)+1.6, d2=hex_af/cos(30)-0.2, h=1.2, anchor=BOTTOM, $fn=6, spin=30);
    }
}

module spider_gear() {
    difference() {
        bevel_skirt(bevel_mod, spider_teeth, side_teeth, spider_bottom)
            bevel_gear(mod=bevel_mod, teeth=spider_teeth, mate_teeth=side_teeth,
                       bottom=spider_bottom, spiral=0, cutter_radius=0, slices=1, backlash=backlash,
                       pressure_angle=pa, anchor="pitchbase");
        cyl(d=pin_d + 2*clr, h=100, anchor=CENTER);
    }
}

// Bevel gears printed back-face down: BOSL2 gives them a conical underside that
// rises from a small flat centre out to the teeth at a shallow angle (34 deg from
// horizontal on the spiders, 18 deg on the drive pinion). That is all overhang,
// and Bambu Studio flags it as a "floating cantilever". This skirt fills under
// it with a 45 deg cone from the back face up to the tips at the tooth heels.
// Each tooth is extended straight down to the skirt, so it blends in with no
// step; the gaps between the teeth stay open, because the mating gear's tooth
// ends dip into them (~0.8 mm behind the back cone).
// Child: the bevel gear, pitch-base frame (bevel_gear(anchor="pitchbase")),
// back face at -bottom. The back cone (where the tooth ends lie) runs through the
// pitch circle perpendicular to the pitch cone, so it rises outward:
// z = (r - rp) * tan(d); heel tips at +m*sin(d), heel roots at -1.25*m*sin(d).
// hub_r: radius of a hub the gear sits on (0 = none, back face on the bed). The
// 45 deg line starts at r0 (> hub_r) at the back face, which would leave a flat
// ledge over the hub; a frustum carries the same 45 deg line on down until it
// meets the hub's surface, below the back face (inside the hub's height).
module bevel_skirt(m, teeth, mate, bottom, hub_r=0) {
    d    = atan(teeth / mate);                                  // pitch cone angle
    rp   = pitch_radius(mod=m, teeth=teeth);
    tip  = rp + m * cos(d);                                     // tip radius at the heel
    ztip = m * sin(d);                                          // tip height at the heel
    r0   = tip - (bottom + ztip);                               // 45 deg from the back face to the tips
    // region below the back cone, as an (r, z) outline. Near the axis the cone
    // dips below the back face, so start where it crosses z = -bottom - 1
    // (a polygon through [0, -rp*tan(d)] would cross itself and lose the fill).
    // Raised 0.3 mm into the teeth: a fill that only touches the tooth ends
    // doesn't fuse with them (their 56/72 deg undersides stay in the mesh), and
    // BOSL2's faceted tooth ends wander up to ~0.1 mm off the ideal cone.
    zb   = -bottom - 1;
    up_  = 0.3 / cos(d);
    rc   = rp + (zb - up_) / tan(d);                            // back cone meets z = zb here
    below_back_cone = rc > 0
        ? [[rc, zb], [tip + 1, zb], [tip + 1, (tip + 1 - rp) * tan(d) + up_]]
        : [[0, zb], [tip + 1, zb], [tip + 1, (tip + 1 - rp) * tan(d) + up_], [0, -rp * tan(d) + up_]];
    children();
    intersection() {
        // the teeth (and core) as seen at their outer ends, extruded down to the back
        // face. Shrunk 0.1 mm: walls on or near the tooth flanks fuse into hairline
        // slivers, which slicers report as non-manifold edges. 0.05 was enough until
        // BOSL2 (Dec 2026) changed the tooth mesh: near the tip the flank then
        // narrows inside the fill's top (0.3 mm into the teeth) and left one sliver
        // per tooth. 0.08 is the least that is clean; the 0.1 mm ledge left on each
        // flank is far narrower than an extrusion line.
        down(bottom) linear_extrude(bottom + ztip + 0.01)
            offset(delta=-0.1) projection() intersection() {
                children();
                down(1.25 * m * sin(d) + 0.2) cyl(r=tip + 1, h=(2.25 * m * sin(d) + 0.2), anchor=BOTTOM);
            }
        // ...kept below the teeth's back cone
        rotate_extrude() polygon(below_back_cone);
        // ...and above the 45 deg skirt line
        down(bottom) cyl(r1=r0, r2=r0 + 50, h=50, anchor=BOTTOM);
    }
    // solid core under the tooth roots (the gaps between teeth stay open: filling
    // under them as well sealed off small tunnels inside the gear)
    intersection() {
        // kept 0.2 mm inside the skirt's start (r0): two circles ~0.07 mm apart on
        // the back face fused into slivers
        down(bottom) cyl(r=min(rp - 1.25 * m * cos(d) - 0.3, r0 - 0.2), h=bottom, anchor=BOTTOM);
        down(bottom) cyl(r1=r0, r2=r0 + 50, h=50, anchor=BOTTOM);
    }
    // transition frustum: the same 45 deg line from the hub's surface up to r0 at
    // the back face, so hub, frustum and skirt form one continuous 45 deg surface
    if (hub_r > 0 && r0 > hub_r)
        down(bottom + (r0 - hub_r)) cyl(r1=hub_r, r2=r0 + 0.01, h=(r0 - hub_r) + 0.01, anchor=BOTTOM);
}

// The aluminium cross pin (not printed; for the assembly view)
module cross_pin() {
    cyl(d=pin_d, h=pin_len, chamfer=0.3, anchor=BOTTOM);
}

// ---------- carrier ----------
// Open carrier: open face (where the cross pin lies) on z=0, axle along +Z.
// Just the ring gear, its hub and two pin bosses; no shell.
pin_cap_t  = pin_d/2 + clr + 3;               // cap thickness below the open face
pin_scr    = [(spider_seat + shell_r)/2 + 0.5, pin_d/2 + clr + 2.3];  // cap screw (x along pin, y)
// z of the ring gear's flat inner face (its flattop), where the bosses stand
_ring_anc  = bevel_gear(mod=ring_mod, teeth=ring_teeth, mate_teeth=pinion_teeth, face_width=ring_face,
                        bottom=ring_bottom, spiral=0, cutter_radius=0, slices=1, anchor=CENTER,
                        _return_anchors=true)[1];
function _anc(name) = [for (a = _ring_anc) if (a[0] == name) a[1]][0];
ring_face_z = pinion_r - (_anc("flattop").z - _anc("pitchbase").z);

// Boss cross-section (Y across, Z up from the open face): cap width, with
// concave fillets into the ring face.
module boss_profile() {
    w = pin_cap_w/2; R = boss_fillet; z1 = ring_face_z; Rv = boss_fillet_h * z1;
    translate([-w, 0]) square([2*w, z1 + 1]);
    for (sy = [-1, 1]) difference() {
        translate([sy > 0 ? w - eps : -w - R + eps, z1 - Rv]) square([R + eps, Rv + 1]);
        translate([sy * (w + R), z1 - Rv]) scale([R, Rv]) circle(r=1, $fn=96);
    }
}

module carrier_body() {
    difference() {
        union() {
            // bevel ring, teeth facing the open face, back = end face
            up(pinion_r) xrot(180) ring_gear();
            // pin bosses, from the cap seat out to shell_r
            for (mx = [0, 1]) mirror([mx, 0, 0]) intersection() {
                rot([90, 0, 90]) up(spider_seat) linear_extrude(shell_r - spider_seat + 3) boss_profile();
                cyl(r=shell_r, h=50, anchor=BOTTOM);
            }
        }
        // side gear room
        down(eps) cyl(r=cav_r, h=cav_end + eps, anchor=BOTTOM);
        // spider room, flat seat at spider_seat
        yrot(90) cyl(r=spider_cav_r, h=2*spider_seat, anchor=CENTER);
        // end wall bore: the carrier rides on the hub spacer
        cyl(d=hub_d + 2*clr, h=3*hub_end, anchor=CENTER);
        // cross-pin groove (the caps hold the other half)
        yrot(90) cyl(d=pin_groove, h=pin_slot, anchor=CENTER);
        // pin cap screws
        for (mx = [-1, 1], my = [-1, 1]) translate([mx * pin_scr[0], my * pin_scr[1], 0])
            mirror([0, 0, 1]) pilot_hole(screw_len - 3);
        // lightening pocket in the outer face of each boss: between the screws,
        // under the pin groove. The carrier prints open
        // face up, so its "ceiling" is the pin side: mirror the 45 deg slope.
        for (mx = [0, 1]) mirror([mx, 0, 0])
            translate([shell_r + 1, 0, ring_face_z - 1]) zrot(90) mirror([0, 0, 1])
                pocket_45(2*(pin_scr[1] - m2_pilot/2 - 1.2),
                          0, ring_face_z - 1 - (pin_d/2 + clr + 1.5), shell_r + 1 - (pin_scr[0] + 0.35));
    }
}

// Cross-pin cap over the +X end of the pin, carrier frame (sits below z=0).
// Its inner face is the seat behind that spider gear.
module pin_cap_local() {
    difference() {
        intersection() {
            translate([spider_seat, 0, -pin_cap_t])
                cuboid([shell_r - spider_seat, pin_cap_w, pin_cap_t], anchor=BOTTOM+LEFT, chamfer=0.5, except=TOP);
            cyl(r=shell_r, h=50, anchor=CENTER);
        }
        yrot(90) cyl(d=pin_groove, h=pin_slot, anchor=CENTER);
        for (my = [-1, 1]) translate([pin_scr[0], my * pin_scr[1], 0]) {
            cyl(d=m2_free, h=30, anchor=CENTER);
            down(screw_len - 6) cyl(d=m2_head_d, h=20, anchor=TOP);   // 4 mm in the cap, 6 in the carrier
            // 45 deg step from the head pocket to the shank hole (it is a ceiling as printed)
            down(screw_len - 6 + eps) cyl(d1=m2_head_d, d2=m2_free, h=(m2_head_d - m2_free)/2, anchor=BOTTOM);
        }
    }
}

module ring_gear() {
    bevel_gear(mod=ring_mod, teeth=ring_teeth, mate_teeth=pinion_teeth, face_width=ring_face,
               bottom=ring_bottom, spiral=0, cutter_radius=0, slices=1, backlash=backlash,
               pressure_angle=pa, anchor="pitchbase");
}
// print orientations
module carrier() { up(half_len) xrot(180) carrier_body(); }  // ring back on the bed, teeth and bosses up

// Hub spacer: a separate, floating bushing tube (carrier frame: along +Z from the
// end wall's inner face to the old hub end). It runs in upright A, the carrier's
// end wall rides on its outside and sleeve A turns inside it. Axially it sits
// between side gear A's back and sleeve A's clamp hub.
spacer_z0 = cav_end;                           // = side gear A back face + thrust gap
module hub_spacer_local() {
    up(spacer_z0) tube(od=hub_d, id=sleeve_d + 2*clr, h=hub_end - spacer_z0, anchor=BOTTOM,
                       ochamfer=0.6, ichamfer=0.4);
}
module hub_spacer() { down(spacer_z0) hub_spacer_local(); }   // print standing up
module pin_cap() { up(pin_cap_t) left(spider_seat) pin_cap_local(); }   // groove up

// ---------- shafts ----------
module wheel_disc(r, marker=true) {
    difference() {
        cyl(r=r, h=wheel_t, anchor=BOTTOM, chamfer=0.8);
        // lightening/grip holes
        // lightening holes, kept clear of the clamp hub above (it would bridge over them)
        hole_r = min(r * 0.2, (r - clamp_d/2) / 2 - 1.5);
        for (a = [0:60:359]) zrot(a + 30) right((r + clamp_d/2) / 2) down(1) cyl(r=hole_r, h=wheel_t + 2, anchor=BOTTOM);
        // position marker notch
        if (marker) right(r) down(1) cyl(d=6, h=wheel_t + 2, anchor=BOTTOM);
    }
    // knurled grip rim
    // (none in the marker notch: it would be cut loose and print as a separate peg)
    for (a = [10:10:359]) zrot(a) right(r) cyl(d=2, h=wheel_t, anchor=BOTTOM, chamfer=0.4, $fn=12);
}

// Axle sleeve: clamp hub on the bed, round journal (turns in the carrier hub),
// hex on top keys into the side gear. Assembly: clamp hub starts 0.5 mm past
// the carrier hub end.
out_round_len = (hub_end + 0.5) - (half_len - 1);      // round part, ends 1 mm inside the end wall
out_hex_len   = (half_len - 1) - axle_stop;             // hex runs to axle_stop
axle_rod_in   = axle_stop + 0.5;                        // output rod inner end (x), clear of the cross pin
module axle_sleeve() {
    difference() {
        union() {
            cyl(d=clamp_d, h=clamp_len, anchor=BOTTOM, chamfer1=0.6);
            up(clamp_len - eps) cyl(d=sleeve_d, h=out_round_len + eps, anchor=BOTTOM);
            up(clamp_len + out_round_len - eps) {
                hex_prism(hex_af, out_hex_len - 1);
                up(out_hex_len - 1 - eps) cyl(d1=hex_af, d2=hex_af - 2, h=1, $fn=6, spin=30, anchor=BOTTOM);
            }
        }
        clamp_cuts(closed="top");
        up(clamp_len) cyl(d=rod_bush, h=100, anchor=BOTTOM);   // slip fit past the clamp
    }
}

// Clamp hub on the rod: slit on +X, M2 pinch bolt across the slit (along Y).
// Local z 0..clamp_len. Subtract clamp_cuts() from the part that holds the hub.
// closed = which end of the slit stays joined to the rest of the part ("top",
// "bottom" or "none"). The slit stops there in a round stress-relief hole, so
// the bending load spreads out instead of cracking from a sharp slit end.
relief_d = 2.2;                                   // stress-relief hole at the slit's closed end
module clamp_cuts(closed="none") {
    bx = rod_clamp/2 + 2.4;                       // bolt axis offset from the rod
    rz = closed == "top"    ? clamp_len - relief_d/2 - 0.9    // relief hole centre (clear of the top chamfer)
       : closed == "bottom" ? relief_d/2 + 0.3 : undef;
    z0 = closed == "bottom" ? rz : -1;            // slit runs from z0 to z1
    z1 = closed == "top"    ? rz : clamp_len + 1;
    down(1) cyl(d=rod_clamp, h=200, anchor=BOTTOM);
    translate([clamp_d/4, 0, (z0 + z1)/2]) cuboid([clamp_d/2 + 1, 1.2, z1 - z0]);
    // relief hole along the slit's closed edge (horizontal when printed: teardrop)
    if (closed != "none")
        translate([clamp_d/4, 0, rz]) zrot(90) teardrop(d=relief_d, l=clamp_d/2 + 1, cap_h=relief_d/2 + 0.2, anchor=CENTER);
    // the bolt lies horizontal when printed (clamp hub axis vertical): teardrop
    // holes, point up, so their tops print without support
    translate([bx, 0, clamp_len/2]) {
        teardrop(d=m2_free, l=8, anchor=BACK);         // clearance side, 4 mm to the slit...
        fwd(4) teardrop(d=m2_head_d, l=10, anchor=BACK);
        // ...6 mm threaded: tapered, with a lead-in at the slit face
        teardrop(d1=pilot_mouth, d2=pilot_tip, l=screw_len - 3, anchor=FRONT);
        back(0.6 - eps) teardrop(d1=pilot_mouth + 2*pilot_lead, d2=pilot_mouth, l=pilot_lead + eps, anchor=FRONT);
    }
}

// Pinion: a bevel gear with a hex socket, like the side gears. It prints flat
// on its back face, teeth up. The pinion hub's hex plugs into the socket.
pinion_hex_len = 8;                           // hex engagement into the pinion
module pinion() {
    difference() {
        up(pinion_bottom) bevel_skirt(ring_mod, pinion_teeth, ring_teeth, pinion_bottom)
            bevel_gear(mod=ring_mod, teeth=pinion_teeth, mate_teeth=ring_teeth, face_width=ring_face,
                       bottom=pinion_bottom, spiral=0, cutter_radius=0, slices=1, backlash=backlash,
                       pressure_angle=pa, gear_spin=pinion_phase, anchor="pitchbase");
        down(1) linear_extrude(50) hexagon(id=hex_af + hex_clr);
        // chamfer the hex socket entry
        down(eps) cyl(d1=hex_af/cos(30)+1.6, d2=hex_af/cos(30)-0.2, h=1.2, anchor=BOTTOM, $fn=6, spin=30);
    }
}

// Pinion hub: clamp hub on the drive rod (on the bed when printed), hex up into
// the pinion's socket, like the axle sleeves. Its top face carries the pinion.
module pinion_hub() {
    difference() {
        union() {
            cyl(d=clamp_d, h=clamp_len, anchor=BOTTOM, chamfer1=0.6, chamfer2=0.6);
            up(clamp_len - eps) {
                hex_prism(hex_af, pinion_hex_len - 1);
                up(pinion_hex_len - 1 - eps) cyl(d1=hex_af, d2=hex_af - 2, h=1, $fn=6, spin=30, anchor=BOTTOM);
            }
        }
        clamp_cuts(closed="top");
        up(clamp_len) cyl(d=rod_bush, h=100, anchor=BOTTOM);   // slip fit past the clamp
    }
}

// Axle sleeve B: like sleeve A, but its journal runs straight in upright B, and
// its hex runs on through a separate thrust washer into side gear B. (The washer
// used to be a collar on the sleeve; split off, both print with no overhang.)
sb_journal = (up_out + 0.5) - (up_in - 0.5);   // through upright B, 0.5 mm gaps
sb_collar  = (up_in - 0.5) - cav_end;          // thrust washer, ends 0.3 mm behind side gear B
sb_hex     = sb_collar + cav_end - axle_stop;  // hex through the washer and into the gear
module axle_sleeve_b() {
    difference() {
        union() {
            cyl(d=clamp_d, h=clamp_len, anchor=BOTTOM, chamfer1=0.6);
            up(clamp_len - eps) cyl(d=sleeve_d, h=sb_journal + eps, anchor=BOTTOM);
            up(clamp_len + sb_journal - eps) {
                hex_prism(hex_af, sb_hex - 1);
                up(sb_hex - 1 - eps) cyl(d1=hex_af, d2=hex_af - 2, h=1, $fn=6, spin=30, anchor=BOTTOM);
            }
        }
        clamp_cuts(closed="top");
        up(clamp_len) cyl(d=rod_bush, h=100, anchor=BOTTOM);
    }
}

// Thrust washer between upright B and side gear B's back face. Loose on sleeve
// B's hex (round bore clear of the hex corners), prints flat.
module thrust_washer() {
    tube(od=clamp_d, id=hex_af / cos(30) + 2*clr, h=sb_collar, anchor=BOTTOM, ochamfer=0.4, ichamfer=0.4);
}

// Hand wheel / output wheels: wheel on the bed, clamp hub up.
module hand_wheel() { clamp_wheel(handwheel_r); }

// Clamp collar on the drive rod, against the rear post (print flat, either way up)
module drive_collar() {
    difference() {
        cyl(d=clamp_d, h=clamp_len, anchor=BOTTOM, chamfer=0.6);
        clamp_cuts();
    }
}
module output_wheel() { clamp_wheel(wheel_r); }
module clamp_wheel(r) {
    difference() {
        union() {
            wheel_disc(r);
            up(wheel_t - eps) cyl(d=clamp_d, h=clamp_len + eps, anchor=BOTTOM, chamfer2=0.6);
        }
        up(wheel_t) clamp_cuts(closed="bottom");
        down(1) cyl(d=rod_clamp, h=50, anchor=BOTTOM);
    }
}

// The aluminium rod (not printed; for the assembly view)
module drive_rod() { cyl(d=rod_d, h=rod_len, anchor=BOTTOM, chamfer=0.3); }

// ---------- stand ----------
up_y0 = -(hub_d/2 + 14);
up_y1 = -up_y0;
cap_peg_y = [-(hub_d/2 + clr + 3.5), hub_d/2 + clr + 3.5];
post_peg_x = [-(rod_bush/2 + 3.5), rod_bush/2 + 3.5];
post_ys = [post_f_y - post_t, post_r_y];      // front edge (min Y) of each post
// output axle posts (on +X and -X): rod from axle_rod_in to axle_rod_in + rod_len
axle_rod_out = axle_rod_in + rod_len;          // = output wheel outer face
// Post centre: the base ends shaft_overhang short of the rod end, but the post
// also leaves room for a stop collar (clamp_len) between sleeve A's clamp and the
// post, 0.5 mm gaps. The collar, clamped on the rod against the post's inner face,
// stops the rod and sleeve being pulled outward.
stop_x0      = hub_end + 0.5 + clamp_len + 0.5;                    // stop collar inner end (|x|)
axle_post_x  = max(axle_rod_out - shaft_overhang - base_edge - post_t/2,
                   stop_x0 + clamp_len + 0.5 + post_t/2);
axle_peg_y = post_peg_x;

// bushing post block in assembly coords (y0 = its min-Y face)
module post_blank(y0, h0, h1) {
    translate([0, y0, h0]) cuboid([post_w, post_t, h1 - h0], anchor=BOTTOM+FRONT, rounding=1.5, edges="Y");
}

// output axle post block in assembly coords, on the side xs = +1 / -1
module axle_post_blank(xs, h0, h1) {
    translate([xs * axle_post_x, 0, h0]) cuboid([post_t, post_w, h1 - h0], anchor=BOTTOM, rounding=1.5, edges="X");
}

module upright_blank(h0, h1) {
    // block in assembly coords, x from up_in to up_out
    translate([up_in, up_y0, h0]) cuboid([upright_t, up_y1 - up_y0, h1 - h0], anchor=BOTTOM+LEFT+FRONT, rounding=1.5, edges="X");
}

module bearing_bores() {
    up(H) {
        xcyl(d=hub_d + 2*clr, l=hub_end + 1, anchor=LEFT);  // carrier hub (+X)
        xcyl(d=sleeve_d + 2*clr, l=2*hub_end + 2);  // sleeve B journal (-X)
        xcyl(d=rod_bush, l=400);                    // output rods
        ycyl(d=rod_bush, l=400);                    // drive rod
    }
}

module base() {
    bx = 2*up_out + 16;
    by0 = post_r_y - base_edge; by1 = up_y1 + 12;
    difference() {
        union() {
            // T-shaped plate: a band along the axles, a leg under the drive shaft
            translate([0, by0, -base_t])
                cuboid([bx, by1 - by0, base_t], anchor=BOTTOM+FRONT, rounding=6, edges="Z");
            translate([0, 0, -base_t])
                cuboid([2*(axle_post_x + post_t/2 + base_edge), 2*by1, base_t], anchor=BOTTOM, rounding=6, edges="Z");
            for (xs = [-1, 1]) {
                axle_post_blank(xs, -2, H);   // sunk into the plate: buries the rounded bottom edges
                for (f = [[xs * (axle_post_x + post_t/2) - xs*eps, xs > 0 ? 0 : 180],
                          [xs * (axle_post_x - post_t/2) + xs*eps, xs > 0 ? 180 : 0]], g = [-1, 1])
                    translate([f[0], g * gusset_off, 0]) zrot(f[1])
                        prismoid([10, 4], [0, 4], h=H*0.5, shift=[-5, 0], anchor=BOTTOM+LEFT);
            }
            for (y0 = post_ys) {
                post_blank(y0, -2, H);
                // gussets on both faces of each post, on the flanges
                for (f = [[y0 + post_t - eps, 90], [y0 + eps, -90]], g = [-1, 1])
                    translate([g * gusset_off, f[0], 0]) zrot(f[1])
                        prismoid([10, 4], [0, 4], h=H*0.5, shift=[-5, 0], anchor=BOTTOM+LEFT);
            }
            for (s = [-1, 1]) mirror([s < 0 ? 1 : 0, 0, 0]) {
                upright_blank(-2, H);
                // gussets
                for (y = [up_y0 + 4, up_y1 - 4])
                    translate([up_out - eps, y, 0]) yrot(0)
                        prismoid([8, 4], [0, 4], h=H*0.5, shift=[-4, 0], anchor=BOTTOM+LEFT);
            }
        }
        bearing_bores();
        // alignment peg holes for the caps
        for (s = [-1, 1]) for (y = cap_peg_y) translate([s * (up_in + upright_t/2), y, H]) peg_hole();
        for (y0 = post_ys, x = post_peg_x) translate([x, y0 + post_t/2, H]) peg_hole();
        for (xs = [-1, 1], y = axle_peg_y) translate([xs * axle_post_x, y, H]) peg_hole();
        plate_windows();
        stand_pockets();
    }
}

// Windows through the base plate wherever nothing stands, leaving a rim of at
// least plate_rim and solid pads under every post, upright and gusset.
plate_rim = 8;
module plate_windows() {
    band_y = up_y1 + 12;                                   // half-depth of the axle band
    leg_x  = up_out + 8;                                   // half-width of the drive-shaft leg
    up_g   = up_out + 8 + 4;                               // past the upright gussets
    ax_g   = axle_post_x - post_t/2 - 10 - 2;              // short of the axle post gussets
    fp_g   = post_ys[0] - 10 - 2;                          // short of the front post gussets (-Y side)
    rp_g   = post_ys[1] + post_t + 10 + 2;                 // short of the rear post gussets (+Y side)
    post_x = post_w/2 + 4;                                 // clear of the drive posts
    leg_y0 = post_r_y - base_edge + plate_rim;             // end of the drive-shaft leg, less the rim
    wins = [
        // [x0, x1, y0, y1]
        [-(up_in - 4), up_in - 4, -(band_y - plate_rim), band_y - plate_rim],   // between the uprights
        [up_g, ax_g, -(band_y - plate_rim), band_y - plate_rim],                // upright A .. axle post A
        [-ax_g, -up_g, -(band_y - plate_rim), band_y - plate_rim],              // upright B .. axle post B
        [-(leg_x - plate_rim), leg_x - plate_rim, rp_g, fp_g]                   // between the drive posts
        // no windows beside the drive posts: with the short leg they left only thin
        // rails joining the leg to the axle band, too weak against cranking torque
    ];
    // posts that sit close together leave no room for some windows: skip those
    for (w = wins) if (w[1] - w[0] >= 12 && w[3] - w[2] >= 12)
        translate([(w[0] + w[1])/2, (w[2] + w[3])/2, 0])
            cuboid([w[1] - w[0], w[3] - w[2], 3*base_t], rounding=4, edges="Z");
}

// I-beam pockets: both faces of each upright and of each bushing post, leaving
// a central web and full-height flanges at the edges.
gusset_off = post_w/2 - flange_w/2 - 0.5;     // post gussets sit on the flanges
module stand_pockets() {
    // uprights (faces along X): pocket depth leaves a web_t web
    ud = (upright_t - web_t)/2;
    uz1 = H - (hub_d/2 + clr) - pocket_roof;
    for (s = [-1, 1]) {
        translate([s * up_in, 0, 0]) zrot(s > 0 ? -90 : 90)
            pocket_45(up_y1 - up_y0 - 2*flange_w - 2*4, pocket_floor, uz1, ud);   // inner face
        translate([s * up_out, 0, 0]) zrot(s > 0 ? 90 : -90)
            pocket_45(up_y1 - up_y0 - 2*flange_w - 2*4, pocket_floor, uz1, ud);   // outer face (clear of the gussets)
    }
    // bushing posts: pockets on the two wide faces
    pd = (post_t - post_web_t)/2;
    pz1 = H - rod_bush/2 - pocket_roof - 2;      // stays clear of the cap screw pilots
    pw = post_w - 2*flange_w - 1;
    for (y0 = post_ys) {
        translate([0, y0, 0]) pocket_45(pw, pocket_floor, pz1, pd);
        translate([0, y0 + post_t, 0]) zrot(180) pocket_45(pw, pocket_floor, pz1, pd);
    }
    for (xs = [-1, 1]) {
        translate([xs * axle_post_x - post_t/2, 0, 0]) zrot(-90) pocket_45(pw, pocket_floor, pz1, pd);
        translate([xs * axle_post_x + post_t/2, 0, 0]) zrot(90) pocket_45(pw, pocket_floor, pz1, pd);
    }

    // windows through the webs, inset web_border inside each pocket (the pocket
    // ceiling is lowest at the web: z1 - depth)
    uw = up_y1 - up_y0 - 2*flange_w - 2*4 - 2*web_border;
    for (s = [-1, 1]) translate([s * (up_in + upright_t/2), 0, 0]) zrot(90)
        web_window(uw, pocket_floor + web_border, uz1 - ud - web_border, upright_t);
    ww = pw - 2*post_web_border;
    for (y0 = post_ys) translate([0, y0 + post_t/2, 0])
        web_window(ww, pocket_floor + web_border, pz1 - pd - web_border, post_t);
    for (xs = [-1, 1]) translate([xs * axle_post_x, 0, 0]) zrot(90)
        web_window(ww, pocket_floor + web_border, pz1 - pd - web_border, post_t);
}

// Window through a web lying in the XZ plane: w wide, from z0 up to a 45 deg
// pointed top at z1 (prints without support), cut t thick through Y.
module web_window(w, z0, z1, t) {
    xrot(90) linear_extrude(t + 2, center=true)
        polygon([[-w/2, z0], [w/2, z0], [w/2, max(z0, z1 - w/2)], [0, z1], [-w/2, max(z0, z1 - w/2)]]);
}

// Bearing cap in assembly position on the +X upright
module bearing_cap_assy(xs=1) {
    difference() {
        union() {
            mirror([xs < 0 ? 1 : 0, 0, 0]) upright_blank(H + 0.2, H + cap_h);
            for (y = cap_peg_y) translate([xs * (up_in + upright_t/2), y, H + 0.2]) cap_peg();
        }
        bearing_bores();
    }
}
// print orientation: flat top on bed
// xs = 1: cap A (carrier hub bore), xs = -1: cap B (sleeve B bore)
module bearing_cap(xs=1) {
    up(H + cap_h) xrot(180) translate([-xs * (up_in + upright_t/2), 0, 0]) bearing_cap_assy(xs);
}
// Bushing post cap in assembly position (i = 0 front, 1 rear)
module post_cap_assy(i) {
    y0 = post_ys[i];
    difference() {
        union() {
            post_blank(y0, H + 0.2, H + cap_h);
            for (x = post_peg_x) translate([x, y0 + post_t/2, H + 0.2]) cap_peg();
        }
        bearing_bores();
    }
}
module post_cap() {
    up(H + cap_h) xrot(180) fwd(post_ys[0] + post_t/2) post_cap_assy(0);
}
// Output axle post cap in assembly position
module axle_cap_assy(xs) {
    difference() {
        union() {
            axle_post_blank(xs, H + 0.2, H + cap_h);
            for (y = axle_peg_y) translate([xs * axle_post_x, y, H + 0.2]) cap_peg();
        }
        bearing_bores();
    }
}
module axle_cap() {
    up(H + cap_h) xrot(180) left(axle_post_x) axle_cap_assy(1);
}

// ---------- assembly ----------
// tooth phasing so the gears mesh in the assembly view (found by interference check)
spider_phase = 0;
side_b_phase = 0;
pinion_phase = 90/pinion_teeth;

// Every part in its assembled position. tools/make_viewer.py exports these one by one.
// carrier A (ring gear) + output A are on +X, carrier B + output B on -X;
// the drive shaft comes in along -Y.
assy_parts = ["carrier", "hub_spacer", "pin_cap_top", "pin_cap_bottom", "side_a", "side_b", "spider_top", "spider_bottom",
              "cross_pin", "sleeve_a", "sleeve_b", "thrust_washer", "rod_a", "rod_b", "stop_collar_a", "stop_collar_b", "wheel_a", "wheel_b",
              "drive_rod", "pinion", "pinion_hub", "hand_wheel", "drive_collar",
              "base", "cap_a", "cap_b", "post_cap_front", "post_cap_rear", "axle_cap_a", "axle_cap_b"];
module placed(name) {
    // carrier frame -> assembly: up(H) yrot(90) (carrier +Z -> +X, carrier +X -> -Z)
    if (name == "carrier")       up(H) yrot(90) carrier_body();
    if (name == "hub_spacer")    up(H) yrot(90) hub_spacer_local();
    if (name == "pin_cap_top")   up(H) yrot(90) mirror([1, 0, 0]) pin_cap_local();
    if (name == "pin_cap_bottom") up(H) yrot(90) pin_cap_local();
    // side gears: apex at the carrier centre, teeth facing it
    if (name == "side_a")        up(H) right(spider_r) yrot(-90) side_gear();
    if (name == "side_b")        up(H) left(spider_r) yrot(90) side_gear(side_b_phase);
    // spiders on the Z cross pin
    if (name == "spider_top")    up(H + side_r) xrot(180) zrot(spider_phase) spider_gear();
    if (name == "spider_bottom") up(H - side_r) zrot(spider_phase) spider_gear();
    if (name == "cross_pin")     up(H - pin_len/2) cross_pin();
    // outputs: local +Z of sleeves and wheels points at the carrier
    if (name == "sleeve_a")      up(H) right(hub_end + 0.5 + clamp_len) yrot(-90) axle_sleeve();
    if (name == "thrust_washer") translate([-(up_in - 0.5), 0, H]) yrot(90) thrust_washer();
    if (name == "sleeve_b")      up(H) left(up_out + 0.5 + clamp_len) yrot(90) axle_sleeve_b();
    if (name == "rod_a")         up(H) right(axle_rod_in) yrot(90) drive_rod();
    if (name == "rod_b")         up(H) left(axle_rod_in) yrot(-90) drive_rod();
    if (name == "wheel_a")       up(H) right(axle_rod_out) yrot(-90) output_wheel();
    if (name == "wheel_b")       up(H) left(axle_rod_out) yrot(90) output_wheel();
    // drive line along +Y: local +Z of these parts points at the carrier
    if (name == "drive_rod")     translate([0, rod_rear_y, H]) xrot(-90) drive_rod();
    if (name == "pinion")        translate([0, pin_back_y, H]) xrot(-90) pinion();
    if (name == "pinion_hub")    translate([0, pin_hub_y, H]) xrot(-90) pinion_hub();
    if (name == "hand_wheel")    translate([0, hw_y0, H]) xrot(-90) hand_wheel();
    if (name == "drive_collar")  translate([0, collar_y1 - clamp_len, H]) xrot(-90) drive_collar();
    // stop collars on the output rods, against the axle posts' inner faces
    if (name == "stop_collar_a") up(H) right(stop_x0) yrot(90) drive_collar();
    if (name == "stop_collar_b") up(H) left(stop_x0) yrot(-90) drive_collar();
    if (name == "base")          base();
    if (name == "cap_a")         bearing_cap_assy(1);
    if (name == "cap_b")         bearing_cap_assy(-1);
    if (name == "post_cap_front") post_cap_assy(0);
    if (name == "post_cap_rear") post_cap_assy(1);
    if (name == "axle_cap_a")    axle_cap_assy(1);
    if (name == "axle_cap_b")    axle_cap_assy(-1);
}
// For the viewer: pivot heights and tooth counts
echo(VIEWER=[H, ring_teeth, pinion_teeth, side_teeth, spider_teeth, side_r]);

assy_colors = ["SteelBlue", "SteelBlue", "LightSteelBlue", "LightSteelBlue", "Orange", "Orange",
               "Gold", "Gold", "Silver", "Orange", "Orange", "Orange", "Silver", "Silver",
               "Firebrick", "Firebrick", "ForestGreen", "ForestGreen", "Silver", "Firebrick",
               "Firebrick", "Firebrick", "Firebrick", "DimGray", "Gray", "Gray", "Gray", "Gray",
               "Gray", "Gray"];
// explode direction per part (multiplied by ex)
assy_explode = [[0,0,0], [1.5,0,0], [-1,0,1.2], [-1,0,-1.2], [0.6,0,0], [-0.6,0,0], [0,0,0.3],
                [0,0,-0.3], [0,0,0.3], [1.2,0,0], [-1.2,0,0], [-1.6,0,0], [2,0,0], [-2,0,0],
                [1.4,0,0], [-1.4,0,0], [3,0,0], [-3,0,0], [0,-1.5,0], [0,-0.6,0], [0,-1.2,0],
                [0,-2.5,0], [0,-2.2,0], [0,0,0], [0,0,1], [0,0,1], [0,0,1], [0,0,1], [0,0,1],
                [0,0,1]];
module assembly(ex=0) {
    for (i = idx(assy_parts))
        translate(assy_explode[i] * ex) color(assy_colors[i]) placed(assy_parts[i]);
}

// ---------- print plate ----------
module plate() {
    carrier();
    translate([140, 30, 0]) hub_spacer();
    for (y = [-18, 8]) translate([50, y, 0]) pin_cap();
    translate([80, -15, 0]) axle_sleeve();
    translate([80, 10, 0]) axle_sleeve_b();
    translate([150, 58, 0]) thrust_washer();
    for (y = [-30, -55]) translate([150, y, 0]) drive_collar();   // the two output-rod stop collars
    translate([115, 0, 0]) pinion();
    translate([145, 0, 0]) pinion_hub();
    for (x = [-15, 27]) translate([x, 70, 0]) side_gear_print();
    for (x = [62, 92]) translate([x, 68, 0]) spider_print();
    for (x = [-5, 62]) translate([x, -80, 0]) output_wheel();
    translate([122, -80, 0]) hand_wheel();
    translate([118, 68, 0]) drive_collar();
}
module plate_stand() {
    up(base_t) base();
    // caps in the free corners beside the drive-shaft leg of the base
    for (i = [0, 1]) translate([75, -50 - i*14, 0]) zrot(90) bearing_cap(i == 0 ? 1 : -1);
    for (i = [0, 1]) translate([62 + i*30, -88, 0]) post_cap();
    for (i = [0, 1]) translate([62 + i*30, -110, 0]) zrot(90) axle_cap();
}
// reprint of the plate-1 parts that failed (small footprints came loose)
module plate_reprint() {
    pinion();
    translate([35, 0, 0]) pinion_hub();
    translate([0, 35, 0]) hub_spacer();
    translate([35, 35, 0]) thrust_washer();
}
module side_gear_print()   up(side_bottom) side_gear();
module spider_print()      up(spider_bottom) spider_gear();

if (part == "assembly")      assembly(0);
else if (part == "exploded") assembly(25);
else if (part == "plate")    plate();
else if (part == "plate_stand") plate_stand();
else if (part == "plate_reprint") plate_reprint();
else if (part == "carrier")      carrier();
else if (part == "pin_cap")      pin_cap();
else if (part == "hub_spacer")   hub_spacer();
else if (part == "side_gear")    side_gear_print();
else if (part == "spider_gear")  spider_print();
else if (part == "axle_sleeve")  axle_sleeve();
else if (part == "axle_sleeve_b") axle_sleeve_b();
else if (part == "thrust_washer") thrust_washer();
else if (part == "output_wheel") output_wheel();
else if (part == "axle_cap")     axle_cap();
else if (part == "pinion")       pinion();
else if (part == "pinion_hub")   pinion_hub();
else if (part == "hand_wheel")   hand_wheel();
else if (part == "drive_collar") drive_collar();
else if (part == "base")         up(base_t) base();
else if (part == "bearing_cap")  bearing_cap(1);
else if (part == "bearing_cap_b") bearing_cap(-1);
else if (part == "post_cap")     post_cap();
