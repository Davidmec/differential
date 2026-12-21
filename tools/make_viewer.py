"""Build a lit, rotating, animated 3D viewer page for the differential.

Exports every part in its assembled position (placed(name) in differential.scad,
at preview resolution) with the OpenSCAD CLI into OUT_DIR, then embeds them in
viewer_template.html and writes OUT_DIR/view.html. STLs and the page stay in
OUT_DIR, not in the project.

    python tools/make_viewer.py OUT_DIR [--parts side_a,side_b]

--parts re-renders only those parts; the other STLs already in OUT_DIR are reused.
"""
import argparse
import base64
import json
import os
import re
import subprocess
import sys

OPENSCAD = r"C:\Program Files\OpenSCAD (Nightly)\openscad.com"
HERE = os.path.dirname(os.path.abspath(__file__))
SCAD = os.path.join(os.path.dirname(HERE), "differential.scad")
PREVIEW_RES = ["-D", "$fa=2", "-D", "$fs=0.6"]
ALL_PARTS = ["carrier", "hub_spacer", "pin_cap_top", "pin_cap_bottom", "side_a", "side_b", "spider_top", "spider_bottom",
             "cross_pin", "sleeve_a", "sleeve_b", "thrust_washer", "rod_a", "rod_b", "stop_collar_a", "stop_collar_b", "wheel_a", "wheel_b",
             "drive_rod", "pinion", "pinion_hub", "hand_wheel", "drive_collar",
             "base", "cap_a", "cap_b", "post_cap_front", "post_cap_rear", "axle_cap_a", "axle_cap_b"]


def wrapper(out_dir, name, body):
    path = os.path.join(out_dir, name + "_placed.scad")
    with open(path, "w") as f:
        f.write('include <%s>\npart = "none";\n%s\n' % (SCAD.replace("\\", "/"), body))
    return path


def export(part, out_dir):
    stl = os.path.join(out_dir, part + ".stl")
    cmd = [OPENSCAD, "--export-format", "binstl", "-o", stl] + PREVIEW_RES + \
          [wrapper(out_dir, part, 'placed("%s");' % part)]
    print("rendering", part, "...", flush=True)
    res = subprocess.run(cmd, capture_output=True, text=True)
    log = res.stdout + res.stderr
    status = [l.strip() for l in log.splitlines() if "Status" in l or "Genus" in l or "ERROR" in l]
    print("  " + " | ".join(status))
    if res.returncode != 0 or not os.path.exists(stl):
        sys.exit("OpenSCAD failed on %s:\n%s" % (part, log[-2000:]))


def model_params(out_dir):
    """Pivot heights and tooth counts, read from the VIEWER echo in the .scad."""
    echo = os.path.join(out_dir, "params.echo")
    subprocess.run([OPENSCAD, "-o", echo, wrapper(out_dir, "params", "")], capture_output=True)
    with open(echo) as f:
        m = re.search(r"VIEWER = \[([^\]]*)\]", f.read())
    if not m:
        sys.exit("no VIEWER echo found in differential.scad")
    H, ring, pinion, side, spider, side_r = (float(v) for v in m.group(1).split(","))
    return dict(H=H, ring=ring, pinion=pinion, side=side, spider=spider, sideR=side_r)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("out_dir")
    ap.add_argument("--parts", default=",".join(ALL_PARTS))
    args = ap.parse_args()
    os.makedirs(args.out_dir, exist_ok=True)

    for part in [p for p in args.parts.split(",") if p]:
        export(part, args.out_dir)

    data = {}
    for part in ALL_PARTS:
        with open(os.path.join(args.out_dir, part + ".stl"), "rb") as f:
            data[part] = base64.b64encode(f.read()).decode()
    with open(os.path.join(HERE, "viewer_template.html"), encoding="utf-8") as f:
        page = f.read().replace("__DATA__", json.dumps(data)) \
                       .replace("__PARAMS__", json.dumps(model_params(args.out_dir)))
    out = os.path.join(args.out_dir, "view.html")
    with open(out, "w", encoding="utf-8") as f:
        f.write(page)
    print("wrote", out)


if __name__ == "__main__":
    main()
