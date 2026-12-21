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

1. Put side gear A in the carrier, slide the spiders onto the cross pin, lay
   the pin in the carrier's groove and screw on the two pin caps.
2. Slide the hub spacer into the carrier's end-wall bore (from the back, against
   side gear A) and lay the spacer in upright A's cradle.
3. Slide the pinion hub onto the drive rod, hex first, push the pinion onto
   its hex (rod end 1.5 mm short of the pinion tip), lay the rod in the two drive posts, slide the drive collar on against
   the rear post, push the pinion into mesh and tighten the pinion and collar
   pinch bolts (the pinion hub and the collar keep the rod from sliding either
   way). Slide the hand wheel on flush with the rod end and tighten it.
4. Push sleeve A through the carrier hub into side gear A. Put the thrust
   washer, then side gear B, on sleeve B's hex and lay it in upright B, in mesh
   with the spiders (the washer sits between the upright and the gear).
5. Slide each output rod through its sleeve until it stops short of the cross
   pin, lay it in its post, slide the output wheel on flush with the rod end
   and tighten the sleeve and wheel pinch bolts. Slide a stop collar onto each
   output rod before laying it in its post, push it against the post's inner
   face and tighten it: it stops the rod and sleeve being pulled outward.
6. Press the six stand caps onto their pegs (the cross-pin caps are the only
   screwed caps). Optionally, once everything turns freely, glue them: a small
   drop of superglue in each peg hole, none in the bearing bores.

## 3D viewer

`python tools/make_viewer.py <out_dir>` builds an interactive page (orbit,
explode, cutaway and a working drive animation). See `CLAUDE.md` for details.
