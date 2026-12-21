# Open differential

A working, hand-cranked open differential, laid out like a car's rear axle and
designed for printing on a Bambu Lab P1S. Turn the hand wheel and both output
wheels turn together; hold one output wheel and the other turns twice as fast;
hold the carrier and the outputs turn in opposite directions.

![Assembly](docs/assembly.png)

![Exploded view](docs/exploded.png)

Interactive 3D viewer (orbit, explode, working drive animation; download and
open in a browser, works offline; GitHub shows it only as source):
[`docs/viewer.html`](docs/viewer.html).

Model: `differential.scad` (OpenSCAD + BOSL2). Set `part` to render one part,
`plate` / `plate_stand` for the print plates, or `assembly` / `exploded` to view it.

## Bill of materials

### Screws

All screws are the same size: **M2 x 10 mm**, self-tapping into printed pilot holes.
The pilot holes taper (1.9 mm at the mouth to 1.6 mm at the bottom) and start
with a small 45 deg lead-in, so the screw finds the hole and cuts straight.

| Qty | Where |
|----:|-------|
| 4   | Cross-pin caps on the carrier (2 per cap) |
| 9   | Pinch bolts: pinion hub, hand wheel, drive collar, 2 output-rod stop collars, axle sleeve A, axle sleeve B, output wheel A, output wheel B |
| **13** | **Total M2 x 10** |

The six stand caps (uprights, drive posts, axle posts) have no screws: each
sits on two 3 mm alignment pegs that push snugly into holes in the post tops.

### Shafts

All shafts are **8 mm aluminium rod**. Buy four 100 mm rods.

| Qty | Size | Use |
|----:|------|-----|
| 1 | 8 x 100 mm, uncut | Drive shaft (pinion + hand wheel) |
| 2 | 8 x 100 mm, uncut | Output half-shafts A and B |
| 1 | 8 mm x **46-51 mm** (half of an 8 x 100 rod) | Spider cross pin |
| **4** | **8 x 100 mm rods** | (one is cut in half for the cross pin; the other half is spare) |

Cross pin length: the bosses are 42.6 mm apart and the closed groove takes up
to 51 mm. 46 mm is the shortest that still reaches the bosses (about 1.7 mm
each side); 48-51 mm grips better.

No ball bearings are used: every bearing is printed (the rods do not fit the
8x16x5 bearings on hand).

### Printed parts

| Qty | Part (`part =`) | Print orientation |
|----:|------|-------------------|
| 1 | Carrier with bevel ring gear (`carrier`) | Ring back on the bed, teeth and bosses up |
| 1 | Hub spacer, floating bushing tube (`hub_spacer`) | Standing up |
| 2 | Cross-pin caps (`pin_cap`) | Groove up |
| 2 | Side gears (`side_gear`) | Flat back down |
| 2 | Spider gears (`spider_gear`) | Flat back down |
| 1 | Axle sleeve A (`axle_sleeve`) | Clamp hub down |
| 1 | Axle sleeve B (`axle_sleeve_b`) | Clamp hub down |
| 1 | Thrust washer for side gear B (`thrust_washer`) | Flat |
| 1 | Bevel pinion, hex socket (`pinion`) | Flat back face down |
| 1 | Pinion hub, clamp + hex (`pinion_hub`) | Clamp hub down |
| 1 | Hand wheel (`hand_wheel`) | Wheel down |
| 3 | Clamp collars (`drive_collar`): drive-shaft thrust stop + 2 output-rod stop collars | Either end down |
| 2 | Output wheels (`output_wheel`) | Wheel down |
| 1 | Base with uprights and posts (`base`) | As is (209 x 164 mm, fits the P1S) |
| 1 | Bearing cap A, carrier hub (`bearing_cap`) | Flat top down |
| 1 | Bearing cap B, sleeve B (`bearing_cap_b`) | Flat top down |
| 2 | Drive-shaft post caps (`post_cap`) | Flat top down |
| 2 | Output-axle post caps (`axle_cap`) | Flat top down |

`plate` holds all the moving parts; `plate_stand` holds the base and all six caps.
PLA or PETG, 0.2 mm layers, 3 walls, 25-40 % infill.

No supports are needed on either plate. (The carrier's hub is a separate,
floating spacer tube, so the carrier prints flat on its ring back.)

### Optional

- A little grease on the gear teeth and the cross pin.
- Superglue (cyanoacrylate) to fix the six stand caps for good: a small drop
  in each peg hole, kept out of the bearing bores. Glued caps can't come off.

## Assembly

1. Put side gear A into the carrier (ring-gear side). Slide the spider gears
   onto the cross pin, lay the pin in the carrier's groove and screw on the two
   cross-pin caps (2 screws each).
2. Build the whole output shaft line in your hand before it goes on the base.
   Slide the hub spacer into the carrier's back bore, against the side gear,
   and push axle sleeve A through it into the side gear. Put the thrust washer
   and then the second side gear onto axle sleeve B's hex and put the gear in
   mesh with the spiders. Slide each output rod through its sleeve until it
   stops short of the cross pin and tighten the sleeve pinch bolts. Slide a
   stop collar onto each rod (loose), then the output wheels onto the rod ends,
   flush, and tighten them.
3. Lower the shaft line onto the base: the hub spacer into upright A, sleeve B
   into upright B (washer between the upright and the gear), the rods into
   their posts. Push each stop collar against its post's inner face and
   tighten it.
4. Build the drive shaft in your hand: pinion hub onto the drive rod, hex
   first, pinion onto its hex (the rod end sits 1.5 mm short of the pinion
   tip), drive collar on loose, hand wheel on the rod end, flush, tightened.
   Lay it in the two drive posts with the collar behind the rear post, push the
   pinion into mesh with the ring gear and tighten the pinion-hub and collar
   pinch bolts against the posts.
5. Press the six stand caps onto their pegs (the cross-pin caps are the only
   screwed caps). Optionally, once everything turns freely, lift each cap,
   put a small drop of superglue in each peg hole (not in the bearing bores)
   and press it back down. Glued caps can't come off again.

## 3D viewer

`python tools/make_viewer.py <out_dir>` builds an interactive page (orbit,
explode, cutaway and a working drive animation). See `CLAUDE.md` for details.
