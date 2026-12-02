# Build res://level.tscn from the Unreal level exported by ue2godot (skill step X4).
# Run in CI: godot --headless --path game --script res://tools/build_level.gd -- res://level.json
# Every Unreal actor becomes a Node3D named "A_<actor name>" holding its models, lights and collision, so the
# game logic (game.gd) can show, hide, move or remove a whole actor the way the original level script does.
extends SceneTree

# actors whose parts never collide (pickups, characters, the player's own gun, effects)
const NO_COLLISION := ["BP_KeyPart", "Key_BP", "SpongeBoB_AI", "Dissapier", "FirstPersonCharacter", "Decal", "Blood"]
var cache := {}   # glb path -> [[mesh, transform relative to the glb root], ...]

func _init():
	var args = OS.get_cmdline_user_args()
	var data = JSON.parse_string(FileAccess.get_file_as_string(args[0]))
	var root = Node3D.new(); root.name = "Level"
	var actors := {}
	var placed := 0; var missing := {}; var shapes := 0
	for m in data["meshes"]:
		if m.has("light"):   # a Blueprint actor's own light (SpongeBob's glow, the patties' spotlights)
			var la = _actor_node(root, actors, str(m.get("actor", "none")))
			var lt: Light3D
			if str(m["light"]).contains("Spot"):
				var sp = SpotLight3D.new(); sp.spot_attenuation = 2.0; sp.spot_range = 6.0; sp.spot_angle = 35.0; lt = sp
			else:
				var om = OmniLight3D.new(); om.omni_range = 4.0; lt = om
			lt.light_energy = 1.5; lt.name = str(m["name"]).validate_node_name()
			var lx = _xf(m["xf"]); lt.transform = Transform3D(lx.basis.orthonormalized() * Basis(Vector3.UP, -PI / 2), lx.origin)
			lt.visible = bool(m.get("visible", true)); la.add_child(lt); lt.owner = root
			continue
		var path = "res://assets/meshes/" + str(m["mesh"]).trim_prefix("/")
		if not ResourceLoader.exists(path): missing[path] = true; continue
		var actor = str(m.get("actor", "none"))
		var an = _actor_node(root, actors, actor)
		var xf = m["xf"]
		var inst = Node3D.new(); inst.name = str(m["name"]).validate_node_name()
		inst.transform = _xf(xf)
		an.add_child(inst, true); inst.owner = root
		var visible = bool(m.get("visible", true))
		var skel = bool(m.get("skel", false))
		var collide = not skel and not _no_collision(actor)
		var mats = m.get("mats", [])
		var anim_name = m.get("anim")
		# the SpongeBob blueprints set their mesh's animation in the class defaults (the exporter only sees placed values)
		var act = str(m.get("actor", ""))
		if anim_name == null or str(anim_name) == "None":
			if act.begins_with("SpongeBoB_AI"): anim_name = "SpongeMassacre/Content/Models/SpongeBOB/Animations/Run.Run"
			elif act.begins_with("Dissapier"): anim_name = "SpongeMassacre/Content/Models/SpongeBOB/Animations/Idle_.Idle_"
		var anim_json = _anim_path(anim_name)
		if skel and anim_json != "":
			# a character playing its animation: the whole rigged model plus an AnimationPlayer looping it
			var ch = _animated(path, anim_json, root)
			if ch:
				inst.add_child(ch); ch.owner = root; _own(ch, root)
				for mi in ch.find_children("*", "MeshInstance3D", true, false): _materials(mi, mats)
				inst.visible = bool(m.get("visible", true)); inst.set_meta("skel", true); placed += 1
				continue
		for pair in _meshes(path):
			var mi = MeshInstance3D.new(); mi.mesh = pair[0]; mi.transform = pair[1]
			mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF if skel else GeometryInstance3D.SHADOW_CASTING_SETTING_ON
			inst.add_child(mi); mi.owner = root
			_materials(mi, mats)
			if not skel: _lightmap(mi, m.get("lm"))
			if collide:
				var body = StaticBody3D.new(); body.name = "Body"
				var cs = CollisionShape3D.new(); cs.shape = mi.mesh.create_trimesh_shape()
				body.add_child(cs); mi.add_child(body); body.owner = root; cs.owner = root; shapes += 1
				if not visible: body.collision_layer = 0   # hidden in game: no collision until the level script shows it
		inst.visible = visible
		if skel: inst.set_meta("skel", true)
		placed += 1
	# Unreal's terrain (landscape): one mesh, placed at the landscape actor, scaled to metres
	for l in data.get("landscapes", []):
		var p = "res://assets/meshes/" + str(l["path"]).split(":")[0].split(".")[0].trim_prefix("/") + "/" + str(l["path"]).split(".")[-1] + ".glb"
		p = p.replace("res://assets/meshes/" + str(l["path"]).split(".")[0], "")
		var found = _find("res://assets/meshes", "Landscape")
		if found == "": print("LANDSCAPE: glb not found"); continue
		var land = Node3D.new(); land.name = "A_Landscape"; root.add_child(land); land.owner = root
		var aabb := AABB()
		for pair in _meshes(found):
			var mi = MeshInstance3D.new(); mi.mesh = pair[0]; mi.transform = pair[1]
			land.add_child(mi); mi.owner = root
			aabb = aabb.merge(pair[1] * mi.mesh.get_aabb())
		var t = _xf(l)
		# the glb's size against the landscape's real size (components x quads x actor scale): scale it to fit
		var s = 1.0
		if aabb.size.x < 50.0: s = 100.0      # exported in hundredths
		elif aabb.size.x > 2000.0: s = 0.01   # exported in centimetres
		land.transform = Transform3D(t.basis.orthonormalized().scaled(Vector3(s, s, s)), t.origin)
		var sand = StandardMaterial3D.new(); sand.albedo_color = Color(0.86, 0.78, 0.55); sand.roughness = 1.0
		var lmats = l.get("mats", [])
		if lmats.size() > 0 and lmats[0] != null:
			var lt = lmats[0].get("tex")
			var tp = "res://assets/tex/" + str(lt).trim_prefix("/") + ".png" if lt != null else ""
			if tp != "" and ResourceLoader.exists(tp):
				# the landscape material tiles its texture over the world (about every 4 m here)
				sand.albedo_color = Color.WHITE; sand.albedo_texture = load(tp)
				sand.uv1_triplanar = true; sand.uv1_world_triplanar = true; sand.uv1_scale = Vector3.ONE / 3.0   # TexturesCom "3x3": a 3 m square of sand
				print("LANDSCAPE: material ", lmats[0].get("name"), " texture ", tp)
			elif lmats[0].get("col") != null:
				var lc = lmats[0]["col"]; sand.albedo_color = Color(lc[0], lc[1], lc[2]).linear_to_srgb()
		for mi in land.get_children():
			for i in mi.mesh.get_surface_count(): mi.set_surface_override_material(i, sand)
			var body = StaticBody3D.new(); var cs = CollisionShape3D.new(); cs.shape = mi.mesh.create_trimesh_shape()
			body.add_child(cs); mi.add_child(body); body.owner = root; cs.owner = root
		print("LANDSCAPE: %s aabb %s scale %s -> world %s" % [found, aabb, s, land.transform * aabb])
	# BSP brush geometry: the house's walls, floors and ceilings
	var bsp_root = Node3D.new(); bsp_root.name = "A_BSP"; root.add_child(bsp_root); bsp_root.owner = root
	var tris := 0; var bsp_flipped := 0
	for g in data.get("bsp", []):
		var p: Array = g["p"]; var uv: Array = g["uv"]; var nn: Array = g["n"]; var luv: Array = g.get("luv", [])
		if p.size() < 9: continue
		var st = SurfaceTool.new(); st.begin(Mesh.PRIMITIVE_TRIANGLES)
		# Godot's front faces wind clockwise; the axis swap from Unreal can leave a face wound backwards, and a
		# double-sided face seen from its "back" gets its normal flipped (lit from the wrong side: black ceilings)
		for t0 in range(0, p.size() / 3 - 2, 3):
			var ids = [t0, t0 + 1, t0 + 2]
			var a = Vector3(p[t0 * 3], p[t0 * 3 + 1], p[t0 * 3 + 2]); var b = Vector3(p[t0 * 3 + 3], p[t0 * 3 + 4], p[t0 * 3 + 5]); var c = Vector3(p[t0 * 3 + 6], p[t0 * 3 + 7], p[t0 * 3 + 8])
			if (c - a).cross(b - a).dot(Vector3(nn[t0 * 3], nn[t0 * 3 + 1], nn[t0 * 3 + 2])) < 0.0:
				ids = [t0, t0 + 2, t0 + 1]; bsp_flipped += 1
			for i in ids:
				st.set_normal(Vector3(nn[i * 3], nn[i * 3 + 1], nn[i * 3 + 2]))
				st.set_uv(Vector2(uv[i * 2], uv[i * 2 + 1]))
				if luv.size() > i * 2 + 1: st.set_uv2(Vector2(luv[i * 2], luv[i * 2 + 1]))
				st.add_vertex(Vector3(p[i * 3], p[i * 3 + 1], p[i * 3 + 2]))
		st.generate_tangents()
		var mi = MeshInstance3D.new(); mi.mesh = st.commit(); bsp_root.add_child(mi); mi.owner = root
		var info = g.get("mat")
		var mats = [info] if info != null else []
		_materials(mi, mats)
		if mi.get_surface_override_material(0) == null:
			var grey = StandardMaterial3D.new(); grey.albedo_color = Color(0.7, 0.68, 0.62); grey.cull_mode = BaseMaterial3D.CULL_DISABLED
			mi.set_surface_override_material(0, grey)
		_lightmap(mi, g.get("lm"))
		var body = StaticBody3D.new(); var cs = CollisionShape3D.new(); var shape = mi.mesh.create_trimesh_shape()
		shape.backface_collision = true; cs.shape = shape
		body.add_child(cs); mi.add_child(body); body.owner = root; cs.owner = root
		tris += p.size() / 9
	print("BSP: %d triangles in %d materials, %d triangles turned to face their normal" % [tris, bsp_root.get_child_count(), bsp_flipped])
	# invisible walls (BlockingVolume brushes are 2 m cubes scaled by the actor)
	for o in data.get("objects", []):
		if o["cls"] == "BlockingVolume":
			var an = _actor_node(root, actors, o["name"])
			var body = StaticBody3D.new(); body.name = "Wall"
			var cs = CollisionShape3D.new(); var box = BoxShape3D.new()
			var sc = o["scale"]; box.size = Vector3(abs(sc[0]), abs(sc[1]), abs(sc[2])) * 2.0
			cs.shape = box; body.add_child(cs)
			var q = o["rot"]; body.transform = Transform3D(Basis(Quaternion(q[0], q[1], q[2], q[3]).normalized()), _v(o["pos"]))
			an.add_child(body); body.owner = root; cs.owner = root
			if o["name"] == "BlockingVolume8_6": body.collision_layer = 0   # the level script turns this one on later
	# lights: Static ones are already in the lightmaps; Stationary/Movable ones light the scene live in Unreal too
	var nl := 0; var lit_live := []
	var baked = lm_stats["lit"] > 100
	for l in data.get("lights", []):
		if str(l.get("actor", "")).begins_with("FirstPersonCharacter"): continue   # the player's torch is rebuilt in game.gd
		var mob = str(l.get("mobility", "?"))
		if baked and mob.contains("Static"): light_stats["static_skipped"] += 1; continue
		lit_live.append(l)
	var cds = []
	for l in lit_live:
		if l["kind"] != "DirectionalLight": cds.append(_candela(l))
	cds.sort(); var med = cds[cds.size() / 2] if cds.size() > 0 else 1.0
	light_stats["median_cd"] = med
	for l in lit_live:
		var an = _actor_node(root, actors, str(l.get("actor", l["name"])))
		var lt = _make_light(l, med)
		if lt == null: continue
		an.add_child(lt); lt.owner = root; nl += 1
	print("LIGHTS: ", light_stats)
	root.set_meta("lightmapped", lm_stats["lit"])
	lm_stats["materials"] = lm_mats.size()
	# Unreal's auto exposure lifts its dark baked lighting; do the same once for the whole level
	lm_samples.sort()
	var lmmed = lm_samples[lm_samples.size() / 2] if lm_samples.size() > 0 else 0.0
	var gain = 1.0   # the post-process volume fixes Unreal's exposure at 1: show the baked light as it is
	for k in lm_mats: lm_mats[k].set_shader_parameter("lm_gain", gain)
	lm_stats["median"] = lmmed; lm_stats["gain"] = gain; lm_stats["samples"] = lm_samples.size()
	_decals(root, actors)
	var scene = PackedScene.new(); scene.pack(root)
	ResourceSaver.save(scene, "res://level.tscn")
	print("MATERIALS: ", mat_stats)
	print("LIGHTMAPS: ", lm_stats, " tiled materials: ", tiled_mats)
	print("ANIMATIONS: ", anim_stats)
	print("LEVEL BUILT: placed %d meshes, %d actors, %d collision shapes, %d lights, missing %d files" % [placed, actors.size(), shapes, nl, missing.size()])
	for k in missing.keys().slice(0, 10): print("  missing ", k)
	quit()

# The level gives many parts their own material (walls, floors, props on Unreal's basic cube): use the
# material's base colour texture (or colour) when the glTF's own material has no texture of its own.
var matcache := {}
var mat_stats := {"tex": 0, "col": 0, "kept": 0, "none": 0}
func _materials(mi: MeshInstance3D, mats: Array):
	for i in mi.mesh.get_surface_count():
		var info = mats[i] if i < mats.size() else null
		var own = mi.mesh.surface_get_material(i)
		var own_tex = own is BaseMaterial3D and own.albedo_texture != null
		if info == null:
			mat_stats["kept" if own_tex else "none"] += 1
			if own is BaseMaterial3D: mi.set_surface_override_material(i, _two_sided(own))
			continue
		# several packages reuse names such as "02_-_Default" (SpongeBob's and Squidward's houses): key on the looks too
		var key = "%s|%s|%s|%s" % [info.get("name", ""), info.get("tex"), info.get("col"), info.get("sc")]
		if not matcache.has(key):
			var m: StandardMaterial3D = null
			var t = info.get("tex")
			if t != null and t != "":
				var p = "res://assets/tex/" + str(t).trim_prefix("/") + ".png"
				if ResourceLoader.exists(p):
					m = StandardMaterial3D.new(); m.albedo_texture = load(p); m.resource_name = key
			if m == null and str(info.get("name", "")) == "WorldGridMaterial":
				m = StandardMaterial3D.new(); m.albedo_texture = _world_grid(); m.resource_name = key
			if m == null and info.get("col") != null:
				var c = info["col"]; m = StandardMaterial3D.new(); m.albedo_color = Color(c[0], c[1], c[2]).linear_to_srgb(); m.resource_name = key
			if m: m.roughness = 0.85; m.cull_mode = BaseMaterial3D.CULL_DISABLED   # Unreal draws these two-sided
			if m:
				var tl = _tiling(info)
				if tl != Vector2.ONE: m.uv1_scale = Vector3(tl.x, tl.y, 1.0); tiled_mats += 1
			matcache[key] = m
		var mm = matcache[key]
		if mm and (not own_tex or mm.albedo_texture != null):
			mi.set_surface_override_material(i, mm); mat_stats["tex" if mm.albedo_texture else "col"] += 1
		else:
			mat_stats["kept" if own_tex else "none"] += 1
			if own is BaseMaterial3D: mi.set_surface_override_material(i, _two_sided(own))

# Decals (blood, the writing): the Compatibility renderer has no decals, so each becomes a thin textured card laid on the
# surface it projects onto, drawn a touch towards the camera so it never flickers into the wall or floor
func _decals(root: Node3D, actors: Dictionary):
	if not FileAccess.file_exists("res://decals.json"): return
	var list = JSON.parse_string(FileAccess.get_file_as_string("res://decals.json"))
	var sh = Shader.new(); sh.code = """
shader_type spatial;
render_mode cull_disabled, depth_draw_never;
uniform sampler2D tex : source_color, filter_linear_mipmap;
uniform vec4 col : source_color = vec4(1.0);
uniform bool use_tex = true;
void vertex() { POSITION = PROJECTION_MATRIX * (MODELVIEW_MATRIX * vec4(VERTEX, 1.0) + vec4(0.0, 0.0, 0.03, 0.0)); }
void fragment() {
	vec4 c = use_tex ? texture(tex, UV) * col : col;
	ALBEDO = c.rgb; ALPHA = c.a; ROUGHNESS = 0.6;
}
"""
	var n := 0
	for d in list:
		var info = d.get("mat"); var t = info.get("tex") if info else null
		var m = ShaderMaterial.new(); m.shader = sh
		var tp = "res://assets/tex/" + str(t).trim_prefix("/") + ".png" if t != null else ""
		if tp != "" and ResourceLoader.exists(tp): m.set_shader_parameter("tex", load(tp))
		else:
			m.set_shader_parameter("use_tex", false)
			if info and info.get("col") != null: m.set_shader_parameter("col", Color(info["col"][0], info["col"][1], info["col"][2]).linear_to_srgb())
		var xf = _xf({"pos": d["pos"], "rot": d["rot"], "scale": [1, 1, 1]})
		var sc = d["scale"]; var sz = d["size"]
		# the decal projects along its own X axis (Unreal); after the axis swap that is the node's X; the card spans Y and Z
		var q = MeshInstance3D.new(); var qm = QuadMesh.new()
		qm.size = Vector2(abs(sz[2] * sc[2]) * 2.0, abs(sz[1] * sc[1]) * 2.0); q.mesh = qm
		q.material_override = m; q.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		var an = _actor_node(root, actors, str(d.get("actor", "Decal")))
		an.add_child(q); q.owner = root
		q.transform = Transform3D(xf.basis.orthonormalized() * Basis(Vector3.UP, PI / 2), xf.origin)   # actor nodes sit at the origin
		q.visible = bool(d.get("visible", true)); n += 1
	print("DECALS: ", n)

# a material instance's tiling, from its scalar parameters (UTiling/VTiling, Tiling, UV Scale ...)
# tiling that lives inside a parent material's shader (not exported): measured against the store-page screenshots
const TILING_SEEN := {"WallRed_Mat_Inst": 4.0}
static func _tiling(info) -> Vector2:
	if info and TILING_SEEN.has(str(info.get("name", ""))): return Vector2.ONE * TILING_SEEN[str(info["name"])]
	var sc = info.get("sc") if info else null
	if sc == null: return Vector2.ONE
	var t = Vector2.ONE; var found = false
	for k in sc:
		var n = str(k).to_lower()
		if n.contains("normal") or n.contains("rough") or n.contains("spec") or n.contains("metal") or n.begins_with("#"): continue
		if not (n.contains("til") or n.contains("uv") or n.contains("repeat") or n == "scale" or n.contains("texture scale")): continue
		var v = float(sc[k])
		if v <= 0.0: continue
		if n.begins_with("u") and not n.begins_with("uv"): t.x = v
		elif n.begins_with("v"): t.y = v
		else: t = Vector2(v, v)
		found = true
	return t if found else Vector2.ONE

# Unreal's default grey grid (the floors in this game use it)
var _grid_tex: Texture2D
func _world_grid() -> Texture2D:
	if _grid_tex: return _grid_tex
	var n = 256; var img = Image.create(n, n, true, Image.FORMAT_RGB8)
	for y in n:
		for x in n:
			var v = 0.50
			if x % 32 == 0 or y % 32 == 0: v = 0.36
			if x < 3 or y < 3 or x >= n - 3 or y >= n - 3: v = 0.22
			img.set_pixel(x, y, Color(v, v, v))
	img.generate_mipmaps()
	_grid_tex = ImageTexture.create_from_image(img); return _grid_tex

# ---- Unreal lights -> Godot lights ----
var light_stats := {"static_skipped": 0, "omni": 0, "spot": 0, "sun": 0, "median_cd": 0.0, "mobility": {}}
static func _candela(l) -> float:
	var i = float(l.get("intensity", 5000.0)); var u = str(l.get("units", "Unitless"))
	if u.contains("Candela"): return i
	if u.contains("Lumen"): return i / (4.0 * PI)
	return i / 625.0   # Unreal's unitless point/spot intensity

func _make_light(l, med_cd: float) -> Light3D:
	var mob = str(l.get("mobility", "?")); light_stats["mobility"][mob] = light_stats["mobility"].get(mob, 0) + 1
	var lt: Light3D
	var c = l.get("color", [1, 1, 1])
	match l["kind"]:
		"PointLight":
			var o = OmniLight3D.new(); o.omni_attenuation = 2.0; o.omni_range = clampf(float(l.get("radius", 10.0)), 0.5, 60.0); lt = o
			lt.light_energy = clampf(_candela(l) / max(med_cd, 0.001) * 1.0, 0.05, 6.0); light_stats["omni"] += 1
		"SpotLight":
			var sp = SpotLight3D.new(); sp.spot_attenuation = 2.0; sp.spot_range = clampf(float(l.get("radius", 10.0)), 0.5, 60.0)
			sp.spot_angle = clampf(float(l.get("outer", 44.0)), 1.0, 89.0)
			var inner = float(l.get("inner", 0.0)); sp.spot_angle_attenuation = 0.5 if inner > 0.0 else 1.0
			lt = sp; lt.light_energy = clampf(_candela(l) / max(med_cd, 0.001) * 1.0, 0.05, 6.0); light_stats["spot"] += 1
		"DirectionalLight":
			var d = DirectionalLight3D.new(); lt = d; lt.light_energy = clampf(float(l.get("intensity", 3.14)) / PI, 0.0, 2.0); light_stats["sun"] += 1
		_: return null
	lt.light_color = Color(float(c[0]), float(c[1]), float(c[2]))
	lt.shadow_enabled = false; lt.set_meta("ue_shadow", bool(l.get("shadows", true)))
	lt.name = str(l["name"]).validate_node_name()
	var t = _xf(l["xf"])
	lt.transform = Transform3D(t.basis.orthonormalized() * Basis(Vector3.UP, -PI / 2), t.origin)
	return lt

# ---- character animations (exported per bone by ue2godot) ----
var anim_stats := {"characters": 0, "tracks": 0, "missing_bones": 0}
static func _anim_path(a) -> String:
	if a == null or str(a) == "" or str(a) == "None": return ""
	var t = str(a)
	if t.contains("'"): t = t.split("'")[1]
	t = t.split(".")[0]
	var p = "res://assets/anims/" + t + ".json"
	return p if FileAccess.file_exists(p) else ""

func _own(n: Node, root: Node):
	for c in n.get_children():
		c.owner = root; _own(c, root)

func _animated(glb: String, anim_json: String, root: Node) -> Node3D:
	var inst: Node3D = (load(glb) as PackedScene).instantiate()
	inst.scene_file_path = ""
	var sks = inst.find_children("*", "Skeleton3D", true, false)
	if sks.is_empty(): inst.free(); return null
	var sk: Skeleton3D = sks[0]
	var a = make_animation(JSON.parse_string(FileAccess.get_file_as_string(anim_json)), sk, inst)
	var ap = AnimationPlayer.new(); ap.name = "Anim"
	var lib = AnimationLibrary.new(); lib.add_animation("play", a); ap.add_animation_library("", lib)
	ap.autoplay = "play"; inst.add_child(ap)
	anim_stats["characters"] += 1
	return inst

# Build a looping Animation from the exported bone keyframes for a skeleton inside `base`
func make_animation(d: Dictionary, sk: Skeleton3D, base: Node) -> Animation:
	var a = Animation.new(); a.resource_name = str(d.get("name", "")); var fps = max(1.0, float(d["fps"])); var n = int(d["frames"])
	a.length = max(0.1, (n - 1) / fps) if n > 1 else 0.1
	a.loop_mode = Animation.LOOP_LINEAR
	var skp = str(base.get_path_to(sk))
	# Godot's importer can rescale the skeleton, so positions are applied as offsets from the rest pose, scaled to match
	var ratios = []
	for bone in d["tracks"]:
		var bi = sk.find_bone(bone)
		if bi < 0 or not d["tracks"][bone].has("rp"): continue
		var rp = d["tracks"][bone]["rp"]; var ue = Vector3(rp[0], rp[1], rp[2]).length(); var gd = sk.get_bone_rest(bi).origin.length()
		if ue > 1e-4 and gd > 1e-6: ratios.append(gd / ue)
	ratios.sort(); var k = ratios[ratios.size() / 2] if ratios.size() > 0 else 1.0
	if anim_stats["characters"] < 3: print("ANIM ", a.resource_name, " scale ratio ", k, " bones ", ratios.size())
	var first = true
	for bone in d["tracks"]:
		var bi = sk.find_bone(bone)
		if bi < 0: bi = sk.find_bone(str(bone).validate_node_name())
		if bi < 0: anim_stats["missing_bones"] += 1; continue
		var tr = d["tracks"][bone]; var path = NodePath(skp + ":" + sk.get_bone_name(bi))
		var rest: Transform3D = sk.get_bone_rest(bi)
		var rp = Vector3(tr["rp"][0], tr["rp"][1], tr["rp"][2]) if tr.has("rp") else Vector3.ZERO
		var rq = Quaternion(tr["rq"][0], tr["rq"][1], tr["rq"][2], tr["rq"][3]).normalized() if tr.has("rq") else Quaternion.IDENTITY
		var gq = rest.basis.get_rotation_quaternion()
		var pb = sk.get_bone_parent(bi)
		var in_place = pb < 0 or (sk.get_bone_parent(pb) < 0 and not d["tracks"].has(sk.get_bone_name(pb)))
		if first and anim_stats["characters"] < 3:
			print("  rest check ", bone, " godot ", rest.origin, " ", gq, " | unreal ", rp * k, " ", rq); first = false
		var tp = a.add_track(Animation.TYPE_POSITION_3D); a.track_set_path(tp, path)
		var trr = a.add_track(Animation.TYPE_ROTATION_3D); a.track_set_path(trr, path)
		var P = tr["p"]; var R = tr["r"]
		for f in range(min(n, R.size() / 4)):
			var t = f / fps
			var pos = Vector3(P[f * 3], P[f * 3 + 1], P[f * 3 + 2])
			var off = (pos - rp) * k
			if in_place: off = Vector3(0, off.y, 0)   # in-place: the blueprint moves the actor, not the animation
			a.position_track_insert_key(tp, t, rest.origin + off)
			var q = Quaternion(R[f * 4], R[f * 4 + 1], R[f * 4 + 2], R[f * 4 + 3]).normalized()
			a.rotation_track_insert_key(trr, t, (gq * rq.inverse() * q).normalized())
		anim_stats["tracks"] += 1
	return a

# ---- baked lighting (Unreal lightmaps) ----
var lm_shader: Shader = null
var lm_mats := {}
var tiled_mats := 0
var lm_samples := []
var lm_images := {}
# Unreal's baked brightness at the middle of a mesh's lightmap area (UE4 HQ decode, facing up), for the exposure
func _lm_sample(tex: Texture2D, sc, bi, sv, av) -> float:
	if not lm_images.has(tex):
		var im = tex.get_image()
		if im and im.is_compressed(): im.decompress()
		lm_images[tex] = im
	var img: Image = lm_images[tex]
	if img == null: return 0.0
	var tot := 0.0
	for j in 9:
		var u = (0.2 + 0.3 * (j % 3)) * float(sc[0]) + float(bi[0]); var w = (0.2 + 0.3 * (j / 3)) * float(sc[1]) + float(bi[1])
		var x = clampi(int(u * img.get_width()), 0, img.get_width() - 1); var y = clampi(int(w * 0.5 * img.get_height()), 0, img.get_height() / 2 - 1)
		var l0 = img.get_pixel(x, y); var l1 = img.get_pixel(x, y + img.get_height() / 2)
		var logl = (l0.a + l1.a / 255.0 - 0.5 / 255.0) * float(sv[0][3]) + float(av[0][3])
		var lum = pow(2.0, logl) - 0.01858136
		var uvw = Vector3(l0.r * l0.r * float(sv[0][0]) + float(av[0][0]), l0.g * l0.g * float(sv[0][1]) + float(av[0][1]), l0.b * l0.b * float(sv[0][2]) + float(av[0][2]))
		var shw = max(0.0, l1.a * float(sv[1][3]) + float(av[1][3]) + (l1.g * float(sv[1][1]) + float(av[1][1])))
		tot += max(0.0, lum) * (uvw.x * 0.3 + uvw.y * 0.59 + uvw.z * 0.11) * shw
	return tot / 9.0
var lm_stats := {"lit": 0, "no_uv2": 0, "no_tex": 0}
func _lightmap(mi: MeshInstance3D, lm) -> bool:
	if lm == null: return false
	var p = "res://assets/tex/" + str(lm["tex"]).trim_prefix("/") + ".png"
	if not ResourceLoader.exists(p): lm_stats["no_tex"] += 1; return false
	for i in mi.mesh.get_surface_count():
		if not (mi.mesh.surface_get_format(i) & Mesh.ARRAY_FORMAT_TEX_UV2): lm_stats["no_uv2"] += 1; return false
	if lm_shader == null: lm_shader = load("res://shaders/lightmapped.gdshader")
	for i in mi.mesh.get_surface_count():
		var src = mi.get_surface_override_material(i)
		if src == null: src = mi.mesh.surface_get_material(i)
		var tex: Texture2D = null; var col = Color.WHITE
		var uvs = Vector2.ONE
		if src is BaseMaterial3D: tex = src.albedo_texture; col = src.albedo_color; uvs = Vector2(src.uv1_scale.x, src.uv1_scale.y)
		var sc = lm["scale"]; var bi = lm["bias"]; var sv = lm["sv"]; var av = lm["av"]
		var key = "%s|%s|%s|%s|%s|%s|%s|%s" % [tex.resource_path if tex else "", col, p, sc, bi, sv, av, uvs]
		if not lm_mats.has(key):
			var m = ShaderMaterial.new(); m.shader = lm_shader
			m.set_shader_parameter("albedo_color", col); m.set_shader_parameter("use_tex", tex != null); m.set_shader_parameter("uv_scale", uvs)
			if tex: m.set_shader_parameter("albedo_tex", tex)
			m.set_shader_parameter("lightmap_tex", load(p))
			m.set_shader_parameter("lm_sb", Vector4(sc[0], sc[1], bi[0], bi[1]))
			m.set_shader_parameter("lm_s0", Vector4(sv[0][0], sv[0][1], sv[0][2], sv[0][3]))
			m.set_shader_parameter("lm_a0", Vector4(av[0][0], av[0][1], av[0][2], av[0][3]))
			m.set_shader_parameter("lm_s1", Vector4(sv[1][0], sv[1][1], sv[1][2], sv[1][3]))
			m.set_shader_parameter("lm_a1", Vector4(av[1][0], av[1][1], av[1][2], av[1][3]))
			lm_mats[key] = m
			var v = _lm_sample(load(p), sc, bi, sv, av)
			if v > 0.0: lm_samples.append(v)
		mi.set_surface_override_material(i, lm_mats[key])
	lm_stats["lit"] += 1
	return true

var two := {}
func _two_sided(m: BaseMaterial3D) -> BaseMaterial3D:
	if not two.has(m):
		var d = m.duplicate(); d.cull_mode = BaseMaterial3D.CULL_DISABLED; two[m] = d
	return two[m]

func _actor_node(root, actors, actor):
	if actors.has(actor): return actors[actor]
	var n = Node3D.new(); n.name = ("A_" + actor).validate_node_name()
	root.add_child(n); n.owner = root; actors[actor] = n
	return n

func _no_collision(actor):
	for p in NO_COLLISION:
		if actor.begins_with(p): return true
	return false

func _meshes(path):
	if cache.has(path): return cache[path]
	var src = (load(path) as PackedScene).instantiate()
	var out = []
	for mi in src.find_children("*", "MeshInstance3D", true, false):
		var t = Transform3D.IDENTITY; var n = mi
		while n != null and n != src: t = n.transform * t; n = n.get_parent()
		out.append([mi.mesh, t])
	src.free()
	cache[path] = out
	return out

func _find(dir, name_part):
	for f in DirAccess.get_files_at(dir):
		if f.ends_with(".glb") and f.contains(name_part): return dir + "/" + f
	for d in DirAccess.get_directories_at(dir):
		var r = _find(dir + "/" + d, name_part)
		if r != "": return r
	return ""

static func _v(a): return Vector3(a[0], a[1], a[2])
static func _xf(x):
	var r = x["rot"]; var s = x["scale"]
	return Transform3D(Basis(Quaternion(r[0], r[1], r[2], r[3]).normalized()).scaled_local(Vector3(s[0], s[1], s[2])), _v(x["pos"]))
