# Differential

Working open differential demonstrator for FDM printing (Bambu Lab P1S), in
`differential.scad`. Units are mm. `part` selects the output (print orientation,
plates, `assembly`, `exploded`). STLs are exported only on request.

## Layout
- X = output axle, Z = up, carrier axis at height `H`. A side = +X (ring gear),
  B side = -X.
- **Open carrier** (user's choice; there is no carrier B and no shell): just
  the integral 40T bevel ring gear, a hub that runs in upright A, and two **pin
  bosses** with a half groove for the spider cross pin. Each boss is exactly the
  cap width (`pin_cap_w`) at the top and flares to `boss_flare` (1.5x) that
  width at the ring's flat inner face
  (`ring_face_z`, from BOSL2's flattop anchor, 12.44 mm from the open face) with
  elliptical concave fillets (`boss_fillet` sideways, `boss_fillet_h` of the
  boss height upward). Two **cross-pin caps** screw onto the bosses
  over the pin ends, like the shaft caps on the base; boss and cap inner faces
  are the seats behind the spider gears.
- **Hub spacer** (user split it off so the carrier prints without supports):
  the old carrier hub is a separate floating bushing tube, OD `hub_d` 20,
  bore 13.5, from the end wall's inner face (`cav_end`) to `hub_end`. It runs
  in upright A; the carrier's end wall (bore 20.5) rides on its outside;
  sleeve A turns inside. Axially it sits between side gear A's back and sleeve
  A's clamp hub. The carrier now prints ring back down, teeth and bosses up.
- **Pinion = gear + hub** (user's choice, like the side gears/axle sleeves): the
  bevel pinion is its own part with an 11 mm hex socket, printed flat on its
  back face (`bevel_skirt` with no hub). `pinion_hub` is the clamp hub on the
  drive rod plus an 8 mm hex into the pinion; its top face carries the pinion.
  This replaced the one-piece pinion whose hub-to-gear transition needed a
  frustum and produced slicer non-manifold slivers.
- Slicer non-manifold edges: OpenSCAD's output passes an exact edge count, but
  slicers merge nearly-equal vertices, so hairline slivers become
  non-manifold. Check exports with a tolerant weld (0.0001 and 0.001 mm; plate 1
  is clean at both). Sources fixed in `bevel_skirt`: tooth-extension walls on
  the tooth flanks (outline shrunk 0.1 mm: 0.05 was clean until BOSL2 Dec
  2026 changed the tooth mesh and left one sliver per tooth near the tip, 0.3 mm
  above the back cone, where the flank narrows inside the fill's top; 0.08 is
  the least that is clean), skirt pieces starting 0.01 mm below
  the back face (now exactly at it), and the core circle 0.07 mm from the
  skirt's start circle (core kept 0.2 mm inside r0).
- Printability details (plate report = split each plate STL into parts, check
  on-bed and overhang > 45 deg): clamp slits stop in a 2.2 mm capped-teardrop
  stress-relief hole at their closed end (`clamp_cuts(closed=)`: top for the
  sleeves and pinion hub, bottom for the wheels, none for the drive collar);
  cap/pin-cap screw counterbores end in a 45 deg step; no knurl bump in the
  wheel's marker notch (it printed as a loose peg); wheel lightening holes kept
  clear of the clamp hub; posts/uprights start 2 mm inside the base plate (their
  rounded bottom edges left undercut slivers). Sleeve B's collar is now a
  separate loose `thrust_washer` (user's choice), so sleeve B prints with no
  ledge; sleeve B's hex runs through the washer into side gear B. Stop collars
  (`drive_collar()` parts `stop_collar_a/b`) clamp on each output rod against
  the axle post's inner face, so neither rod+sleeve can be pulled outward. To
  fit them the axle posts moved out (`axle_post_x` = max of the overhang rule
  and room for the collar): base 152.6 wide, rods overhang ~34 mm. 25 screws then (13 now, see Hardware).
  Remaining known overhang: hex-socket chamfer slivers only.
- **Drive:** the drive shaft runs along -Y (perpendicular to the axles). It is
  an 8 x 100 mm aluminium rod at full length in two printed bushing posts. The
  13T bevel pinion and the hand wheel clamp onto it; their hubs against the
  posts take the thrust.
- **Outputs:** each is a printed axle sleeve (hex into the side gear, clamp hub
  on an 8 x 100 mm rod), the rod at full length into a bushing post on the base,
  and a clamp-on output wheel at the rod end. Sleeve A turns inside the hub
  spacer. Sleeve B runs straight in upright B (its cap has the smaller bore:
  `bearing_cap(-1)`), and its collar takes side gear B's thrust.
- Cross pin: half of an 8 x 100 mm aluminium rod (~49.5 mm after the cut,
  `pin_len`). Not printed. The groove is closed at both ends again (user
  asked) and sized for rods up to `pin_len_max` = 51 mm (+0.5 end play,
  `pin_slot` = 51.5). It is snug (`pin_groove` = 8.2): the caps clamp the pin,
  the spiders turn on their own 8.5 bores. Bosses are 42.6 mm apart (inner
  faces), 60 mm outer to outer.
- Lightening (user asked for I/W-beam style): the uprights and bushing posts
  have `pocket_45` pockets on both faces leaving a web (`web_t`, `post_web_t`)
  and edge flanges (`flange_w`); post gussets sit on the flanges. Each carrier
  boss has a small pocket in its outer face under the pin. All pocket ceilings
  slope 45 deg for support-free printing. Each web also has a through window
  (`web_window`, pointed 45 deg top) inset `web_border` / `post_web_border`
  inside its pocket (base 151 -> 147 cm3).
- Plastic saving (user asked): the rods may overhang the base by
  `shaft_overhang` = 40 mm. Axle posts sit at x = +/-54 (base 140 wide), the
  rear drive post sits 8 mm behind the front one. The hand wheel is at the rod
  end (user asked), so a clamp-on `drive_collar` against the rear post is the
  +Y thrust stop (the pinion hub on the front post stops -Y); 23 screws now.
  Output wheels stay at the rod ends (the sleeves hold the
  rods axially). Base 162 -> 151 cm3. Most remaining plastic is in the 50 mm
  tall posts/uprights.
- No windows beside the drive posts: with the short leg they left only 8 mm
  rails joining the leg to the axle band, and the user flagged that as too
  weak against cranking (side-to-side) torque. Keep the leg/band junction solid.
- The base plate is a frame (`plate_windows`): large rounded windows wherever
  nothing stands, an 8 mm rim (`plate_rim`) and solid pads under every post,
  upright and gusset.
- Bevel gears printed back-face down (drive pinion, spiders): BOSL2 gives them
  a conical underside (18 deg from horizontal on the pinion, 34 on the
  spiders), and the pinion's sat a hair above its hub (Bambu "floating
  cantilever"). `bevel_skirt()` (wraps the gear) extends each tooth straight
  down to a 45 deg skirt from the back face (the teeth's outline at their
  outer ends, extruded down, kept below the back cone), plus a solid core under
  the tooth roots. The gaps between teeth stay open: the mating gear's tooth
  ends dip ~0.8 mm behind the back cone there, and filling under the gaps
  sealed off tunnels inside the gear (genus jumped). Meshing checked incl. the
  pinion turned 5/9/16/23 deg and a spider against a turned side gear. Rotated
  pinion check: `up(H) yrot(a) down(H) placed("pinion")` against
  `up(H) xrot(a*13/40) down(H) placed("carrier")` must be empty; with
  xrot(-a*13/40) (wrong way) it must overlap, which proves the test works.
  Gotchas: the heel tips sit ABOVE the pitch base (+m sin d), the back cone
  rises outward; the (r,z) outline below the back cone must start where the
  cone crosses the bottom (through [0, -rp tan d] it self-crosses and loses the
  fill); the fill must overlap the tooth ends (0.3 mm), since a fill that only
  touches them doesn't fuse and BOSL2's faceted ends wander ~0.1 mm. Result:
  tooth undersides 154 -> 1.7 mm2 (spider), 167 -> 1.8 mm2 (pinion).
  BOSL2 has no parameter for that underside angle: it is the back cone,
  perpendicular to the pitch cone, fixed by the tooth counts.
- Horizontal holes (the M2 pinch bolts in every clamp hub) are BOSL2
  `teardrop()`s, point up in print orientation.
- Hardware: 13x M2x10 only (user rule: one bolt length per project): 4 in
  the cross-pin caps, 9 pinch bolts. Clearance 2.4, head counterbore 4.4.
  Receiving holes (`pilot_hole()`, and the pinch-bolt teardrops) taper
  `pilot_mouth` 1.9 -> `pilot_tip` 1.6 with a 0.4 mm 45 deg lead-in (user
  asked, for alignment and tapping).
- Caps (user asked): the six stand caps have no screws; each has two 3 mm
  pegs (`cap_peg()`, 3 mm long, chamfered tip) into `peg_hole()`s in the post
  tops at the old screw positions (`cap_peg_y`, `post_peg_x`, `axle_peg_y`),
  `peg_fit` 0.15 snug. Only the cross-pin caps on the carrier are screwed.
  The cross-pin caps have no pegs: the pin in the two groove halves locates
  them across, and there is no room for a peg with 1.2 mm walls between the
  screws, the groove and the boss edges. Risk to watch: cap A takes the
  ring's vertical mesh load in one crank direction and only the pegs hold it. Optional superglue in the peg holes (user asked) fixes the stand caps for good. No ball bearings: the rods don't fit
  the user's 8x16x5 bearings, so all bearings are printed.
- `placed(name)` puts each part in its assembled position. `assembly()` and the
  viewer both use it, so they always agree.
- Tooth phases (`spider_phase`, `side_b_phase`, `pinion_phase` = 90/pinion_teeth) were found by
  intersecting meshing pairs until the result was empty. Re-check them if tooth
  counts or the gear placement change. Bevel gears must keep `cutter_radius=0`
  (straight teeth); BOSL2's default zerol teeth need opposite-handed mates.

## Test bearings (standalone, not yet in the differential)
Print-in-place bearings for the 8 mm rods, to test before redesigning the
uprights/posts around them. STLs in `stl/` (user asked for them).
- `roller_bearing.scad`: 6 double-tapered rollers in V races, no cage (rollers
  can drift together and rub). 31.7 OD x 7.
- `gear_bearing.scad`: planetary "gear bearing": sun = inner ring, 6 planets,
  internal ring gear, herringbone teeth (planets stay spaced and captured).
  Tooth counts, profile shifts, planet positions and phases all come from
  BOSL2 `planetary_gears()`. v1 (17/7/31 at mod 0.8, backlash 0.35, tip_clr
  0.4, 2 mm wall, 37.2 OD): bore fit the rod, but the planets came loose
  between the rings. v2 (15/6/27 at mod 1.0, backlash 0.2, tip_clr 0.25, 3 mm
  wall, 42.7 OD x 8) for deeper, tighter engagement. BOSL2 treats
  `mod` as the normal module, so helical pitch radii are /cos(helix); planets
  take the opposite helix sign. 7-tooth planets need the profile shift:
  hand-picked 14/7/28 with no shift interfered at every phase.
- `gear_bearing_v3.scad` (user's idea): straight spur teeth above and below a
  middle band; each planet has a raised 45 deg V band, the sun and ring have a
  matching V groove. Band surfaces sit on the operating pitch circles
  (ring = sun + 2 planets, so both meshes share them) so the band rolls in
  step. The band holds the planets axially, the teeth only space them. Teeth
  are trimmed 45 deg next to the band. v3: 15/6/27 at mod 1, 38.8 OD x 17.3.
  v3b (user wanted bigger planets): max_ring_teeth 32 -> 17/7/31, 42.4 OD x
  17.3, in its own file `gear_bearing_v3b.scad` (user wanted it parametric);
  `gear_bearing_v3.scad` keeps 28. Next size up needs 5 planets (17/8/33,
  max_ring_teeth 33, planets 5).
  Non-manifold fix: BOSL2's `ring_gear()` / `ring_gear2d()` outline pinches to
  a point at some tooth roots with large profile shift (62 edges shared by 4
  faces in the v3b STL; the slicer flagged them). v3/v3b build the ring as
  `linear_extrude() offset(r=-0.01) offset(r=0.01) ring_gear2d(...)`, which
  fills the pinches. Check STLs with an edge count (every edge in exactly 2
  faces), not just OpenSCAD's "manifold" status. The herringbone v1/v2 STLs
  use 3D `ring_gear()` and were not re-checked.
  Gotchas: the gear body fills the band zone, so the groove must be part of
  the trim envelope too; ring tip radius = ring_r - mod*(1 - ring_shift)
  (positive shift moves internal teeth OUT).
- Checks: every pair intersected (clear), plus a negative test (a planet pushed
  0.6 mm in must overlap) so a failed render can't pass as "clear".

## 3D viewer
`tools/make_viewer.py` exports every `placed()` part and embeds them in
`tools/viewer_template.html` (three.js): sun with shadows, orbit, explode,
cutaway (hide carrier B), and a live drive animation with crank speed, a
Hold A / Hold B slider and a "hold carrier" mode, plus rpm readouts.
Explode (user-specified order, `EX` + `STAGE1` in the template): stage 1 drops
the base (and the floor) and lifts every bearing cap; stage 2 slides the pin
caps out along the cross pin (top up, bottom down) with the pin and spiders,
and takes each shaft line apart by hand-order: wheels slide off the rod ends,
rods pull out of the sleeves / pinion, sleeves pull out of the hub and side
gear B, the pinion backs off the ring. Side gear A is too big for the carrier
hub, so (user's choice) it stays put and the whole A side pulls off it in +X:
carrier +45, hub spacer +56, sleeve A +85, rod A +125, wheel A +150 (each
still clears its shaft). B side: side B -6, sleeve B -40, rod B -80, wheel B -100.
Offsets are sized so nothing still overlaps its shaft at full explode.
Kinematics: drive shaft turns about +Y, carrier = +crank * pinion/ring (sign
verified by rotating both in OpenSCAD and intersecting); A = c(1+s), B = c(1-s);
spiders spin -/+ (side/spider) * (A - carrier) about the pin.

```bash
python tools/make_viewer.py "$TEMP/diff_view"
python tools/make_viewer.py "$TEMP/diff_view" --parts side_a,side_b
```

- Pivots and tooth counts come from the `VIEWER` echo in the .scad.
- The Claude browser pane blocks file URLs: serve the folder with
  `python -m http.server 8767 --directory <dir>` (the `differential` config in
  `tesseract/.claude/launch.json`) and open `http://localhost:8767/view.html`.
- Parts are embedded as compact meshes (`compact_mesh()`: shared vertices,
  uint16 coords on a 0.01 mm grid), decoded in the template: 1.5 MB instead
  of 5.9 MB with STLs. The Claude app's file preview would not open the 5.9 MB
  page; the 1.6 MB one works (user confirmed). `OPENSCAD` env var overrides
  the Windows OpenSCAD path.
- `docs/` (user asked for them in the repo): `assembly.png`, `exploded.png`
  (3200x2000 screenshots of the viewer, panel hidden) and `viewer.html` (the
  viewer with three.js inlined so it works offline and in the app preview).
  Rebuild them after design changes:
  `python tools/make_viewer.py <dir> --three <unpacked three@0.128.0 npm package>`
  (`npm pack three@0.128.0` and untar), copy `view.html` to `docs/viewer.html`,
  screenshot `?still&stop` and `?still&stop&explode=100`.
- The control panel collapses to its title bar (Hide/Controls button or the H key).
- URL options: `?hide` (start collapsed), `?still`, `&stop`, `&bias=<-100..100>`, `&sun=`, `&el=`, `&lock`,
  `&explode=<0-100>`, `&anim`.
