"""Finishing pass that turns raw Blender shapes into one consistent game style.

Use inside Blender (Blender MCP, the Scripting tab, or `blender -b -P your_prop.py`):

    import sys; sys.path.insert(0, r"<this folder>")
    import prop_finish as pf
    pf.setup(r"<project>/studio/style.json", r"<project>/art")
    ... build shapes; give each one a color with pf.paint(obj, "wood") ...
    prop = pf.finish([obj1, obj2], name="Oil_Drum", budget=800)
    pf.contact_sheet([prop]); pf.export([prop])

Units: 1 Blender unit = 1 stud. A Roblox avatar is about 5 studs tall.
What it does, in order: join, clean, bevel, smooth with clean normals, map every
color to a vertical light-to-dark gradient (the trick behind most stylized
low-poly games), check, render, export FBX.
"""
import bpy, bmesh, colorsys, json, math, os
from mathutils import Vector

STYLE, OUT, ATLAS = {}, "", ""
SIZE = 256


def setup(style_json, out_dir):
    global STYLE, OUT, ATLAS
    with open(style_json, encoding="utf-8") as f:
        STYLE = json.load(f)
    OUT = out_dir
    os.makedirs(OUT, exist_ok=True)
    ATLAS = os.path.join(OUT, "palette.png")
    bpy.context.scene.unit_settings.system = "NONE"
    _make_atlas()


def _names():
    return list(STYLE["palette"])


def _shift(rgb, t):
    """t -1 (bottom) to +1 (top): shadows lean to the cool hue, lights to the warm one."""
    h, l, s = colorsys.rgb_to_hls(*rgb)
    target = 0.70 if t < 0 else 0.13
    d = ((target - h + 0.5) % 1.0) - 0.5
    h = (h + d * 0.16 * abs(t)) % 1.0
    l = min(0.96, max(0.05, l * (1 + (0.38 if t < 0 else 0.20) * t)))
    s = min(1.0, s * (1.0 + 0.10 * abs(t)))
    return colorsys.hls_to_rgb(h, l, s)


def _make_atlas():
    names = _names()
    cols = [tuple(int(STYLE["palette"][n].lstrip("#")[i:i + 2], 16) / 255 for i in (0, 2, 4)) for n in names]
    img = bpy.data.images.new("palette", SIZE, SIZE)
    px = [0.0] * (SIZE * SIZE * 4)
    w = SIZE / len(cols)
    ramps = []
    for c in cols:
        ramps.append([_shift(c, (y / (SIZE - 1)) * 2 - 1) for y in range(SIZE)])
    for y in range(SIZE):
        for x in range(SIZE):
            r = ramps[min(len(cols) - 1, int(x / w))][y]
            i = (y * SIZE + x) * 4
            px[i:i + 4] = [r[0], r[1], r[2], 1.0]
    img.pixels = px
    img.filepath_raw = ATLAS
    img.file_format = "PNG"
    img.save()


def paint(obj, color):
    """Give a whole object one palette color by name."""
    if color not in STYLE["palette"]:
        raise ValueError(f"'{color}' is not in the style sheet. Allowed: {', '.join(_names())}")
    m = bpy.data.materials.get("pal_" + color) or bpy.data.materials.new("pal_" + color)
    obj.data.materials.clear()
    obj.data.materials.append(m)
    return obj


def _select(objs, active=None):
    bpy.ops.object.select_all(action="DESELECT")
    for o in objs:
        o.select_set(True)
    bpy.context.view_layer.objects.active = active or objs[0]


def _atlas_material():
    m = bpy.data.materials.get("M_Palette")
    if m:
        return m
    m = bpy.data.materials.new("M_Palette")
    m.use_nodes = True
    nt = m.node_tree
    bsdf = next(n for n in nt.nodes if n.type == "BSDF_PRINCIPLED")
    tex = nt.nodes.new("ShaderNodeTexImage")
    tex.image = bpy.data.images.load(ATLAS, check_existing=True)
    nt.links.new(tex.outputs["Color"], bsdf.inputs["Base Color"])
    bsdf.inputs["Roughness"].default_value = STYLE.get("roughness", 0.55)
    return m


def finish(objs, name, budget=1500, bevel=None, pivot=None):
    """Join, bevel, smooth and color. Returns one clean object. Raises if it breaks the rules."""
    for o in objs:
        _select([o])
        for mod in list(o.modifiers):
            bpy.ops.object.modifier_apply(modifier=mod.name)
        bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
        if not o.data.materials or not o.data.materials[0] or not o.data.materials[0].name.startswith("pal_"):
            raise ValueError(f"{o.name} has no palette color: call paint() first")
        # bevel every piece on its own, sized from its thinnest side, so thin parts survive
        # (set obj["no_bevel"] = True on rings and other round shapes)
        thin = min(d for d in o.dimensions if d > 1e-4)
        w = bevel if bevel is not None else STYLE.get("bevel_ratio", 0.10) * thin
        if not o.get("no_bevel"):
            b = o.modifiers.new("bevel", "BEVEL")
            b.width, b.limit_method, b.angle_limit = w, "ANGLE", math.radians(38)
            b.segments = STYLE.get("bevel_segments", 2) if max(o.dimensions) > 0.6 else 1
            bpy.ops.object.modifier_apply(modifier="bevel")
        # clean each closed piece while it is still alone
        bm = bmesh.new(); bm.from_mesh(o.data)
        bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=1e-4)
        bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
        if bm.calc_volume(signed=True) < 0:
            bmesh.ops.reverse_faces(bm, faces=bm.faces)
        bm.to_mesh(o.data); bm.free()
    _select(objs)
    if len(objs) > 1:
        bpy.ops.object.join()
    o = bpy.context.view_layer.objects.active
    o.name = o.data.name = name
    bpy.ops.object.shade_smooth()
    n = o.modifiers.new("wn", "WEIGHTED_NORMAL")
    n.keep_sharp = True
    bpy.ops.object.modifier_apply(modifier="wn")
    _gradient_uv(o)
    if pivot is not None:
        bpy.context.scene.cursor.location = pivot
        bpy.ops.object.origin_set(type="ORIGIN_CURSOR")
        o.location = (0, 0, 0)
    rep = report(o, budget)
    if rep["problems"]:
        raise RuntimeError(f"{name} failed: " + "; ".join(rep["problems"]))
    return o


def _gradient_uv(o):
    me, names = o.data, _names()
    col = {}
    for i, m in enumerate(me.materials):
        col[i] = names.index(m.name[4:]) if m and m.name.startswith("pal_") else 0
    while me.uv_layers:
        me.uv_layers.remove(me.uv_layers[0])
    uv = me.uv_layers.new(name="UVMap").data
    # gradient runs bottom to top inside each colored region, not over the whole prop
    lo, hi = {}, {}
    for p in me.polygons:
        c = col.get(p.material_index, 0)
        for vi in p.vertices:
            z = me.vertices[vi].co.z
            lo[c], hi[c] = min(lo.get(c, z), z), max(hi.get(c, z), z)
    k = len(names)
    for p in me.polygons:
        c = col.get(p.material_index, 0)
        span = max(1e-4, hi[c] - lo[c])
        for li in p.loop_indices:
            z = me.vertices[me.loops[li].vertex_index].co.z
            uv[li].uv = ((c + 0.5) / k, 0.06 + 0.88 * (z - lo[c]) / span)
    me.materials.clear()
    me.materials.append(_atlas_material())
    for p in me.polygons:
        p.material_index = 0


def report(o, budget=1500):
    me = o.data
    me.calc_loop_triangles()
    tris = len(me.loop_triangles)
    d = o.dimensions
    bm = bmesh.new(); bm.from_mesh(me)
    open_edges = sum(1 for e in bm.edges if not e.is_manifold)
    bm.free()
    problems = []
    if tris > budget:
        problems.append(f"{tris} triangles, budget {budget}")
    if tris > 20000:
        problems.append("over the 20,000 triangle limit for one Roblox mesh")
    if open_edges:
        problems.append(f"{open_edges} open edges (holes or inside-out faces will show in Studio)")
    if max(d) < 0.3 or max(d) > 200:
        problems.append(f"size {tuple(round(x, 2) for x in d)} studs looks wrong (avatar = 5 studs tall)")
    r = dict(name=o.name, triangles=tris, size_studs=tuple(round(x, 2) for x in d), problems=problems)
    print("PROP REPORT", json.dumps(r))
    return r


def contact_sheet(objs, path=None, px=420, samples=24):
    """Four renders (3/4, side, top, black silhouette). Look at them before exporting."""
    sc = bpy.context.scene
    path = path or os.path.join(OUT, objs[0].name)
    pts = [o.matrix_world @ Vector(c) for o in objs for c in o.bound_box]
    mid = sum(pts, Vector()) / len(pts)
    rad = max((p - mid).length for p in pts) or 1
    made = []
    cam = bpy.data.objects.new("cs_cam", bpy.data.cameras.new("cs_cam")); sc.collection.objects.link(cam); made.append(cam)
    cam.data.type = "ORTHO"; cam.data.ortho_scale = rad * 2.15
    sun = bpy.data.objects.new("cs_sun", bpy.data.lights.new("cs_sun", "SUN")); sc.collection.objects.link(sun); made.append(sun)
    sun.data.energy = 3.2; sun.data.angle = 0.25; sun.rotation_euler = (math.radians(48), 0, math.radians(35))
    w = sc.world or bpy.data.worlds.new("w"); sc.world = w; w.use_nodes = True
    bg = next(n for n in w.node_tree.nodes if n.type == "BACKGROUND")
    bg.inputs[0].default_value = (0.62, 0.74, 0.86, 1); bg.inputs[1].default_value = 0.75
    sc.render.engine = "CYCLES"; sc.cycles.samples = samples; sc.cycles.use_denoising = False
    sc.view_settings.view_transform = "Standard"
    sc.render.resolution_x = sc.render.resolution_y = px
    sc.camera = cam
    hidden = [o for o in sc.objects if o.type == "MESH" and o not in objs and not o.hide_render]
    for o in hidden: o.hide_render = True
    files = []
    for tag, v in (("a_34", (1, -1.2, 0.8)), ("b_side", (0.0001, -1, 0)), ("c_top", (0.0001, -0.0001, 1)), ("d_silhouette", (1, -1.2, 0.8))):
        dirv = Vector(v).normalized()
        cam.location = mid + dirv * rad * 4
        cam.rotation_euler = (-dirv).to_track_quat("-Z", "Y").to_euler()
        sc.view_layers[0].material_override = None
        if tag == "d_silhouette":
            blk = bpy.data.materials.get("cs_black") or bpy.data.materials.new("cs_black")
            blk.use_nodes = True
            b = next(n for n in blk.node_tree.nodes if n.type == "BSDF_PRINCIPLED")
            b.inputs["Base Color"].default_value = (0, 0, 0, 1)
            b.inputs["Roughness"].default_value = 1
            sc.view_layers[0].material_override = blk
        f = f"{path}_{tag}.png"; sc.render.filepath = f
        bpy.ops.render.render(write_still=True); files.append(f)
    sc.view_layers[0].material_override = None
    for o in hidden: o.hide_render = False
    for o in made: bpy.data.objects.remove(o, do_unlink=True)
    print("CONTACT SHEET", files)
    return files


def export(objs, path=None):
    path = path or os.path.join(OUT, objs[0].name + ".fbx")
    _select(objs)
    bpy.ops.export_scene.fbx(filepath=path, use_selection=True, object_types={"MESH"}, global_scale=1.0,
        apply_unit_scale=True, apply_scale_options="FBX_SCALE_UNITS", axis_forward="-Z", axis_up="Y",
        bake_space_transform=True, use_mesh_modifiers=True, mesh_smooth_type="FACE", path_mode="COPY", embed_textures=True)
    print("EXPORTED", path, os.path.getsize(path), "bytes. Import in Studio: File > Import 3D, Scale Unit = Studs.")
    return path
