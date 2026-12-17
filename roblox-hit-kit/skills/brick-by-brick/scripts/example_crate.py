"""Worked example: a loot crate in two pieces (base + lid) that share one origin,
so in Studio they snap together at the same CFrame and the lid can be hinged open.

    blender -b -P example_crate.py -- <project>/art        (or paste into Blender's Scripting tab)

Units: 1 Blender unit = 1 stud. A Roblox avatar is about 5 studs tall.
Every shape gets a palette color with pf.paint(); pf.finish() does the rest.
"""
import bpy, math, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import prop_finish as pf

OUT = sys.argv[-1] if sys.argv[-1].rstrip("/\\").endswith("art") else os.path.join(HERE, "art")
QUARTER = math.pi / 2
W, D, H = 4.0, 2.8, 2.2  # width, depth, height in studs: knee-to-waist on a 5-stud avatar


def box(size, loc, color, rot=(0, 0, 0)):
    bpy.ops.mesh.primitive_cube_add(size=1, location=loc, rotation=rot)
    o = bpy.context.object
    o.scale = size
    return pf.paint(o, color)


def rod(radius, length, loc, rot, color, verts=10):
    bpy.ops.mesh.primitive_cylinder_add(vertices=verts, radius=radius, depth=length, location=loc, rotation=rot)
    return pf.paint(bpy.context.object, color)


def base():
    parts = [box((W, D, H), (0, 0, H / 2), "wood")]
    for x in (-W / 2 + 0.18, W / 2 - 0.18):  # metal corner bands, slightly proud of the wood
        parts.append(box((0.22, D + 0.08, H + 0.04), (x, 0, H / 2), "steel"))
    parts.append(box((W + 0.08, 0.22, 0.3), (0, -D / 2 - 0.02, H * 0.35), "steel"))  # front strap
    for side in (1, -1):  # side handles, running front to back
        parts.append(rod(0.12, 1.0, (side * (W / 2 + 0.12), 0, H * 0.6), (QUARTER, 0, 0), "navy"))
    parts.append(box((0.7, 0.16, 0.8), (0, -D / 2 - 0.06, H - 0.25), "gold"))  # lock plate
    return parts


def lid():
    t = 0.5
    parts = [box((W + 0.16, D + 0.16, t), (0, 0, H + t / 2), "red")]
    parts.append(box((W - 0.6, D - 0.6, 0.14), (0, 0, H + t + 0.07), "cream"))  # raised panel
    parts.append(box((0.5, 0.2, 0.35), (0, -D / 2 - 0.1, H + 0.05), "gold"))  # hasp
    return parts


def build():
    bpy.ops.wm.read_factory_settings(use_empty=True)
    pf.setup(os.path.join(HERE, "style.example.json"), OUT)
    return [
        pf.finish(base(), "Crate_Base", budget=900),
        pf.finish(lid(), "Crate_Lid", budget=400),
    ]


if __name__ == "__main__":
    crate = build()
    pf.contact_sheet(crate, os.path.join(OUT, "Crate"))
    for piece in crate:
        pf.export([piece])
