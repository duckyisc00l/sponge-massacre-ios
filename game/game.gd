# The level (FirstPersonExampleMap) and its logic, rebuilt from the decompiled blueprints:
#   FirstPersonCharacter (move, look, shoot, flashlight F, pause), BP_HealthComp, FirstPersonProjectile (20 damage),
#   SpongeBoB_AI* (see -> chase; touch -> laugh and vanish, or jumpscare -> EndingDead), Dissapier (piano jumpscare),
#   BP_KeyPart (krabby patties), BP_KeyDoor (needs 7), Key_BP (crowbar, press E), LockedDoor_BP (planks, needs crowbar),
#   and the level blueprint's triggers (door into the house, hint, invisible wall, lights off, Patrick, Plankton room,
#   end cutscene, ending 2).
extends Node3D

const SND := "res://assets/sounds/SpongeMassacre/Content/"
const WALK_SPEED := 6.0        # UE CharacterMovement default MaxWalkSpeed 600 cm/s
const JUMP := 4.2              # UE JumpZVelocity 420 cm/s
const AI_SPEED := 5.0
const EYE := 0.64              # FirstPersonCamera sits 64 cm above the capsule centre

var main
var level_scene: PackedScene = null
var data := {}
var level: Node3D
var objs := {}                 # actor name -> object entry from level.json
var player: CharacterBody3D
var cam: Camera3D
const FLASH := 2.0
var gun: Node3D
var flashlight: SpotLight3D
var touch                      # touch.gd overlay
var patties := 0
var has_key := false
var locked := false            # movement disabled (cutscene)
var fired := {}
var triggers := []
var ais := []
var shake := 0.0
var gun_kick := 0.0
var planks: Node3D = null
var door_msg_ready := true
var door_open := false
var door_away := 0.0
var t0 := 0

func _ready():
	t0 = Time.get_ticks_msec()
	data = JSON.parse_string(FileAccess.get_file_as_string("res://level.json"))
	for o in data["objects"]: objs[o["name"]] = o
	if level_scene == null: level_scene = load("res://level.tscn")
	level = level_scene.instantiate(); add_child(level)
	main.glog("game: level instanced")
	_environment()
	_player()
	_ambient()
	_ais()
	_triggers()
	for n in level.get_children():
		if n.name.begins_with("A_BP_KeyPart") or n.name.begins_with("A_Key_BP"): n.set_meta("spin", true)
	touch = load("res://touch.gd").new(); touch.game = self; add_child(touch)
	apply_quality(main.quality)
	t0 = Time.get_ticks_msec()   # lab timings count from when the level is ready
	main.glog("game: ready, player at %s" % player.global_position)
	_lab_setup()

# ---------- world ----------
# PostProcessVolume (unbound): film grain 0.5 and the default vignette 0.4, drawn as a screen overlay
func _post_overlay():
	var layer = CanvasLayer.new(); layer.layer = 5; add_child(layer)
	var r = ColorRect.new(); r.set_anchors_preset(Control.PRESET_FULL_RECT); r.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var sh = Shader.new(); sh.code = """
shader_type canvas_item;
uniform float grain = 0.5;
uniform float vignette = 0.4;
float h(vec2 p) { return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453); }
void fragment() {
	vec2 uv = SCREEN_UV - 0.5;
	float dark = clamp(dot(uv, uv) * vignette * 2.2, 0.0, 1.0) * 0.85;   // vignette: black towards the corners
	float g = grain * 0.08;                                             // grain: a faint flicker of grey noise
	float n = h(floor(FRAGCOORD.xy / 2.0) + fract(TIME * 7.13) * 100.0);
	float a = dark + g;
	COLOR = vec4(mix(vec3(0.0), vec3(n), g / max(a, 0.001)), a);
}
"""
	var m = ShaderMaterial.new(); m.shader = sh; r.material = m; layer.add_child(r)

func _environment():
	var env = WorldEnvironment.new(); var e = Environment.new()
	# BP_Sky_Sphere: night (sun height -0.59): dark zenith 33323F, reddish horizon A9665E
	var sky = Sky.new(); var sm = ProceduralSkyMaterial.new()
	sm.sky_top_color = Color.html("33323F"); sm.sky_horizon_color = Color.html("A9665E"); sm.sky_energy_multiplier = 0.35
	sm.ground_bottom_color = Color(0, 0, 0); sm.ground_horizon_color = Color.html("A9665E"); sm.sun_angle_max = 0.0
	sky.sky_material = sm; e.sky = sky
	e.background_mode = Environment.BG_COLOR; e.background_color = Color.BLACK   # the store screenshots show a black night sky
	# the original is lit by baked lightmaps, which don't carry over: a soft blue-grey fill light stands in for them
	e.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR; e.ambient_light_color = Color(0.62, 0.66, 0.75); e.ambient_light_energy = 1.0
	# ExponentialHeightFog: density 0.05, black inscattering (Unreal: exp2(-0.05/1000 per cm) = Godot exp(-0.0035 per m))
	e.fog_enabled = true; e.fog_light_color = Color(0, 0, 0); e.fog_density = 0.0035; e.fog_sky_affect = 0.9
	e.tonemap_mode = Environment.TONE_MAPPER_ACES   # Unreal 4 uses an ACES filmic curve
	e.tonemap_exposure = 1.0   # the post-process volume fixes the exposure (auto exposure min = max = 1)
	_post_overlay()
	if int(level.get_meta("lightmapped", 0)) > 100:
		# the walls and props carry Unreal's own baked lighting plus the level's live lights; a faint fill only lifts the characters
		e.ambient_light_energy = 0.18; e.ambient_light_color = Color(0.55, 0.58, 0.66)   # the stationary SkyLight: ceilings and walls stay faintly visible
	env.environment = e; add_child(env)
	if int(level.get_meta("lightmapped", 0)) <= 100:
		var sun = DirectionalLight3D.new(); sun.light_energy = 0.7; sun.light_color = Color(0.75, 0.82, 1.0)
		sun.rotation_degrees = Vector3(-55, -30, 0); add_child(sun)

func _player():
	var o = objs.get("FirstPersonCharacter_C_1", {"pos": [-5.37, 2.05, 1.82], "rot": [0, 0, 0, 1]})
	player = CharacterBody3D.new(); player.name = "Player"
	var cs = CollisionShape3D.new(); var cap = CapsuleShape3D.new(); cap.radius = 0.42; cap.height = 1.92
	cs.shape = cap; player.add_child(cs)
	player.floor_snap_length = 0.3; player.floor_max_angle = deg_to_rad(50)
	add_child(player)
	player.global_position = _v(o["pos"])
	var fwd = Basis(_q(o["rot"])) * Vector3(1, 0, 0)    # UE actors face +X
	player.rotation.y = atan2(-fwd.x, -fwd.z)
	cam = Camera3D.new(); cam.position = Vector3(0, EYE, 0); cam.keep_aspect = Camera3D.KEEP_WIDTH; cam.fov = 90.0; cam.near = 0.05; cam.far = 300.0   # Unreal: 90 degrees across
	player.add_child(cam); cam.current = true
	flashlight = SpotLight3D.new(); flashlight.spot_range = 25.0; flashlight.spot_angle = 44.0; flashlight.spot_angle_attenuation = 2.0; flashlight.light_energy = FLASH   # the BP FlashLight: 44-degree cone, no inner cone (soft from the middle out)
	flashlight.shadow_enabled = true; flashlight.position = Vector3(0.15, -0.1, 0); flashlight.visible = false
	cam.add_child(flashlight)
	# the character's own pistol (Beretta parts placed with the player in the level) goes into the view
	gun = Node3D.new(); gun.name = "Gun"; cam.add_child(gun)
	var src = level.get_node_or_null("A_FirstPersonCharacter_C_1")
	if src:
		var cam_xf = Transform3D(player.global_transform.basis, player.global_position + Vector3(0, EYE, 0))
		for c in src.get_children():
			if c.has_meta("skel") or not c.name.begins_with("Beretta"): continue
			var g = c.global_transform; src.remove_child(c); gun.add_child(c)
			c.transform = cam_xf.affine_inverse() * g; c.visible = true
		src.queue_free()
	if gun.get_child_count() > 0:
		# in Unreal the pistol hangs off the arms' grip socket, which isn't exported: put it where a first-person pistol sits
		var box := AABB(); var first := true
		for mi in gun.find_children("*", "MeshInstance3D", true, false):
			var bb = (gun.global_transform.affine_inverse() * mi.global_transform) * mi.get_aabb()
			box = bb if first else box.merge(bb); first = false
		var holder = Node3D.new(); holder.name = "Hold"
		for c in gun.get_children(): gun.remove_child(c); holder.add_child(c)
		gun.add_child(holder)
		var sz = box.size
		var scale_fix = clampf(0.3 / max(max(sz.x, max(sz.y, sz.z)), 0.001), 0.2, 5.0)   # as big in view as the original's
		# the original's pistol is near-black gunmetal (store-page screenshots), and it moves, so no baked light on it
		var gm = StandardMaterial3D.new(); gm.albedo_color = Color(0.045, 0.045, 0.05); gm.metallic = 0.6; gm.roughness = 0.35
		for mi in holder.find_children("*", "MeshInstance3D", true, false):
			mi.material_override = gm
		# Orient by the pistol's own shape (the part names proved unreliable): in the main part's own frame the
		# longest side is the barrel and the next longest the height; the grip is the half of the height that covers
		# only part of the length (the slide runs the whole length), and the grip sits at the back of the barrel
		var ref: MeshInstance3D = null; var best_n = -1
		var all_mi = holder.find_children("*", "MeshInstance3D", true, false)
		for mi in all_mi:
			if mi.mesh == null: continue
			var nv = 0
			for si in mi.mesh.get_surface_count(): nv += mi.mesh.surface_get_arrays(si)[Mesh.ARRAY_VERTEX].size()
			if nv > best_n: best_n = nv; ref = mi
		var gi = gun.global_transform.affine_inverse()
		var t_ref: Transform3D = gi * ref.global_transform
		var pts := PackedVector3Array()
		for mi in all_mi:
			if mi.mesh == null: continue
			var t = t_ref.affine_inverse() * gi * mi.global_transform
			for si in mi.mesh.get_surface_count():
				for v in mi.mesh.surface_get_arrays(si)[Mesh.ARRAY_VERTEX]: pts.append(t * v)
		var lo = pts[0]; var hi = pts[0]
		for v in pts: lo = lo.min(v); hi = hi.max(v)
		var ext = hi - lo; var mid = (lo + hi) * 0.5
		var ax = [0, 1, 2]; ax.sort_custom(func(p, q): return ext[p] > ext[q])
		var la: int = ax[0]; var ha: int = ax[1]
		var span = [[1e9, -1e9], [1e9, -1e9]]; var cen = [0.0, 0.0]; var cnt = [0, 0]   # length covered by each half of the height
		for v in pts:
			var side = 0 if v[ha] < mid[ha] else 1
			span[side][0] = min(span[side][0], v[la]); span[side][1] = max(span[side][1], v[la]); cen[side] += v[la]; cnt[side] += 1
		var grip = 0 if span[0][1] - span[0][0] < span[1][1] - span[1][0] else 1
		var up_l = Vector3.ZERO; up_l[ha] = 1.0 if grip == 0 else -1.0
		var grip_c = cen[grip] / max(cnt[grip], 1)
		var fwd_l = Vector3.ZERO; fwd_l[la] = 1.0 if grip_c < mid[la] else -1.0   # the grip is at the back
		var f = (t_ref.basis * fwd_l).normalized(); var u = (t_ref.basis * up_l); u = (u - f * u.dot(f)).normalized()
		var bk = -f; var r = u.cross(bk).normalized()
		holder.basis = Basis(r, u, bk).inverse().orthonormalized().scaled(Vector3.ONE * scale_fix)
		print("SHOT gun axes: length %d height %d grip half %d, ext %s" % [la, ha, grip, ext])
		var centre = holder.transform * box.get_center()
		var at = Vector3(0.17, -0.15, -0.45)
		holder.position = at - centre
		# held like the original: bottom right, barrel pointing into the screen, angled in towards the middle
		var turn = Basis(Vector3.UP, deg_to_rad(12.0)) * Basis(Vector3.RIGHT, deg_to_rad(4.0))
		if main.lab.has("LAB_GUNROT"):   # lab: try a turn (degrees about x, y, z)
			var g = main.lab["LAB_GUNROT"].split(","); turn = Basis.from_euler(Vector3(deg_to_rad(float(g[0])), deg_to_rad(float(g[1])), deg_to_rad(float(g[2]))))
		holder.transform = Transform3D(turn, at) * Transform3D(Basis.IDENTITY, -at) * holder.transform
		print("SHOT gun: size %s, scale %.2f" % [sz, scale_fix])
	if gun.get_child_count() == 0:   # fallback position if the pistol parts are missing
		var b = MeshInstance3D.new(); var bm = BoxMesh.new(); bm.size = Vector3(0.05, 0.1, 0.22); b.mesh = bm
		b.position = Vector3(0.22, -0.2, -0.45); gun.add_child(b)
	for mi in gun.find_children("*", "MeshInstance3D", true, false): mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	for b in gun.find_children("*", "StaticBody3D", true, false): b.queue_free()

func _ambient():
	var map = {"Police_Siren": "Sound/Police_siren/Police_Siren_Sound_Effect", "Ambient1": "Sound/AmbientMusic/Ambient1",
		"clarinet": "Sound/Clarinet/clarinet", "Saw": "Sound/Saw/Saw", "planktons_death": "Sound/PlanktonsDeath/planktons_death"}
	for o in data["objects"]:
		if o["cls"] != "AmbientSound": continue
		for k in map:
			if o["name"].begins_with(k):
				var a = AudioStreamPlayer3D.new(); a.name = "Snd_" + o["name"]; a.stream = _snd(map[k], true)
				a.unit_size = 6.0; a.max_distance = 45.0; add_child(a); a.global_position = _v(o["pos"]); a.play()

func _ais():
	for o in data["objects"]:
		if not o["cls"].begins_with("SpongeBoB_AI"): continue
		var src = level.get_node_or_null("A_" + o["name"])
		if src == null: continue
		var killer = o["cls"] in ["SpongeBoB_AI2_C", "SpongeBoB_AI3_C", "SpongeBoB_AI5_C"]   # the ones with BP_HealthComp
		var body = CharacterBody3D.new(); body.name = "AI_" + o["name"]; body.collision_layer = 2; body.collision_mask = 1
		var cs = CollisionShape3D.new(); var cap = CapsuleShape3D.new(); cap.radius = 0.4; cap.height = 1.8; cs.shape = cap; body.add_child(cs)
		add_child(body); body.global_position = _v(o["pos"])
		body.rotation.y = Basis(_q(o["rot"])).get_euler().y   # the actor's own facing, so the mesh keeps its place relative to it
		for c in src.get_children():
			var g = c.global_transform; src.remove_child(c); body.add_child(c); c.global_transform = g
			c.visible = false   # PawnSensing shows the mesh and light when he sees you
		src.queue_free()
		var audio = AudioStreamPlayer3D.new(); audio.stream = _snd("Sound/ChaseMusic/SpongeBobChaseMusic", true)
		audio.unit_size = 10.0; audio.max_distance = 60.0; body.add_child(audio)
		ais.append({"body": body, "killer": killer, "health": 100.0, "sees": false, "lost": 0.0, "audio": audio, "next_look": 0.0, "dead": false})

# ---------- triggers (TriggerBox / TriggerVolume actors and the blueprint actors' boxes) ----------
func _triggers():
	_trig("EnterDoorTriggerBox", 1.2, _enter_house)
	_trig("HintBox1", 1.5, func(): main.show_message("Pro gamer hint: Turn on your flashlight with the f key", 4.0))
	_trig("PatrickTickOfVisable", 1.6, _patrick)
	_trig("invisibleWallTriggerBox", 1.2, _invisible_wall)
	_trig("LightsTurnOff", 1.2, _lights_off)
	_trig("TriggerBox2_3", 1.2, _plankton_room)
	_trig("CutsceneEndTrigger", 1.2, _end_cutscene)
	_trig("Ending2Trigger", 1.2, _ending2)
	_trig("Dissapier_2", 1.6, _dissapier)

func _trig(name, half, fn):
	if objs.has(name): triggers.append({"name": name, "pos": _v(objs[name]["pos"]), "half": half, "fn": fn})

func _check_triggers():
	if lab.has("LAB_TOUR"): return   # the photo tour must not set off the story
	var p = player.global_position
	for t in triggers:
		if fired.has(t["name"]): continue
		var d = (p - t["pos"]).abs()
		if d.x < t["half"] and d.z < t["half"] and d.y < 2.2:
			fired[t["name"]] = true; t["fn"].call()

func _enter_house():   # MetalDoorOpen, then into the house; Objective1 2 s later
	main.glog("trigger: enter house")
	_play2d("Sound/DoorOpen/MetalDoorOpen")
	locked = true
	await main.fade(true, 0.5)
	_teleport(_ue(-11567.8525, 1233.7504, 179.0))
	locked = false
	main.fade(false, 1.0)
	await get_tree().create_timer(2.0).timeout
	main.show_message("Objective: Find 7 krabby patties to open the secret door in the kitchen", 5.0)

func _patrick():
	_play2d("Sound/Walk1/SpongeBobWalk1")
	_hide("Injured_Idle_14"); _hide("PointLight25"); _show("BloodDecal")   # Patrick's gone: only blood is left

func _invisible_wall():
	_show_collide("CubeInvisible")
	_free("BP_KeyPart5"); _show("Dontlookbehind")
	_play2d("Sound/PianoScare/Piano_jumpscare")
	await get_tree().create_timer(5.0).timeout
	_hide("CubeInvisible", true)

func _lights_off():
	_hide("SpotLight2_6"); _hide("PointLight30_3")
	_play2d("Sound/LightsBreak/LightBreak")
	var saw = get_node_or_null("Snd_Saw_5")
	if saw: saw.stop()

func _plankton_room():   # spawns the planked-up door (LockedDoor_BP) by the secret door
	_spawn_planks(_ue(-12133.714, 1699.3237, 235.96315))
	_show("Dont_Decal1_5")

func _end_cutscene():   # EndCutScene (12 s): you watch SpongeBob in his secret room
	locked = true; flashlight.light_energy = 0.0
	var sb = level.get_node_or_null("A_Sitting_Idle_5")
	if sb: _look_at(_centre(sb) + Vector3(0, 0.3, 0))
	_play2d("Sound/CreepyMusic/SpongeBob_Production_Music_Shock")
	await get_tree().create_timer(8.0).timeout
	_play2d("Sound/ShotgunSounds/Shotgun_Sound_Effects")
	await main.fade(true, 0.15)
	_hide("Sitting_Idle_5"); _show("spongebob_drunk_bind_Anim_8"); _show("Blood"); _hide("Shotgun_14")
	var bv = level.get_node_or_null("A_BlockingVolume8_6/Wall")
	if bv: bv.collision_layer = 1
	await get_tree().create_timer(3.0).timeout
	main.fade(false, 1.0)
	locked = false; flashlight.light_energy = FLASH

func _ending2():
	locked = true
	await main.fade(true, 1.5)
	main.end_game(2)

func _dissapier():
	_play2d("Sound/PianoScare/Piano_jumpscare")
	var n = level.get_node_or_null("A_Dissapier_2")
	if n:
		for c in n.get_children(): c.rotate_x(deg_to_rad(39))
	await get_tree().create_timer(0.2).timeout
	_free("Dissapier_2")

# ---------- frame ----------
var last_pos_log := 0.0
func _physics_process(dt):
	if player == null: return
	if _secs() - last_pos_log > 5.0: last_pos_log = _secs(); main.glog("pos %s move %s fps %d" % [player.global_position, touch.move if touch else Vector2.ZERO, Engine.get_frames_per_second()])
	var mv: Vector2 = touch.move if touch else Vector2.ZERO
	mv += Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if lab_move_until > 0 and _secs() < lab_move_until: mv = lab_move
	if locked: mv = Vector2.ZERO
	var dir = (player.transform.basis * Vector3(mv.x, 0, mv.y))
	dir = dir.normalized() * min(mv.length(), 1.0)
	player.velocity.x = dir.x * WALK_SPEED; player.velocity.z = dir.z * WALK_SPEED
	if not player.is_on_floor(): player.velocity.y -= 9.8 * dt
	elif player.velocity.y < 0.0: player.velocity.y = 0.0   # keep a jump that was just started
	player.move_and_slide()
	if player.global_position.y < -40: _teleport(_v(objs["FirstPersonCharacter_C_1"]["pos"]))   # fell out of the world
	_check_triggers()
	_pickups()
	_key_door()
	for a in ais: _ai(a, dt)

func _process(dt):
	for n in level.get_children():
		if n.has_meta("spin"):
			for c in n.get_children(): c.rotate_y(dt * 1.6)   # RotatingMovement
	if shake > 0:
		shake = max(0.0, shake - dt)
		cam.h_offset = randf_range(-1, 1) * shake * 0.12; cam.v_offset = randf_range(-1, 1) * shake * 0.12
	else: cam.h_offset = 0; cam.v_offset = 0
	gun_kick = max(0.0, gun_kick - dt * 6.0)
	gun.position = Vector3(0, 0, gun_kick * 0.06); gun.rotation.x = gun_kick * 0.25
	if touch: touch.can_use = _usable() != ""
	_cull_lights(dt)
	_lab_tick()

# ---------- input actions (touch buttons call these) ----------
func look(rel: Vector2):
	if locked: return
	player.rotate_y(-rel.x * 0.0045)
	cam.rotation.x = clamp(cam.rotation.x - rel.y * 0.0045, -1.45, 1.45)

func jump():
	if not locked and player.is_on_floor(): player.velocity.y = JUMP

func toggle_light():
	flashlight.visible = not flashlight.visible
	main.glog("flashlight %s" % flashlight.visible)

func pause():
	main.pause_menu()

func shoot():
	if locked: return
	main.glog("shoot")
	_play2d("Sound/Weapons/9mm_shoot")
	shake = max(shake, 0.15); gun_kick = 1.0
	var from = cam.global_position; var to = from - cam.global_transform.basis.z * 120.0
	var q = PhysicsRayQueryParameters3D.create(from, to, 1 | 2, [player.get_rid()])
	var hit = get_world_3d().direct_space_state.intersect_ray(q)
	if hit and hit.collider:
		for a in ais:
			if a["body"] == hit.collider and a["killer"] and not a["dead"]:
				_play2d("Sound/Hitmarker/Hit_Marker_sound_effect")
				a["health"] -= 20.0                   # FirstPersonProjectile: ApplyDamage 20
				if a["health"] <= 0: a["dead"] = true; a["audio"].stop(); a["body"].queue_free()

func use():
	match _usable():
		"key":
			has_key = true
			var k = _first("Key_BP")
			_play3d("Sound/Pickup/FOLEY_TOWEL_DRY_PICK_UP_FLOOR_01", _centre(k)); k.queue_free()
			main.show_message("You pickd up a crowbar")
		"planks":
			if has_key: _break_planks()
			else: main.show_message("Looks like i need a crowbar")

func _usable() -> String:
	var k = _first("Key_BP")
	if k and _centre(k).distance_to(player.global_position) < 1.8: return "key"
	if planks and is_instance_valid(planks) and not planks.has_meta("broken") and planks.global_position.distance_to(player.global_position) < 2.4: return "planks"
	return ""

# ---------- pickups and doors ----------
func _pickups():
	for n in level.get_children():
		if not n.name.begins_with("A_BP_KeyPart") or n.is_queued_for_deletion(): continue
		var c = _centre(n); var pp = player.global_position
		if Vector2(c.x - pp.x, c.z - pp.z).length() < 1.25 and abs(c.y - pp.y) < 1.6:
			patties += 1; n.queue_free()
			main.show_message("You picked up a krabby patty", 2.5)

func _key_door():
	var d = _first("BP_KeyDoor")
	if d == null or door_open: return
	var near = _centre(d).distance_to(player.global_position) < 2.6
	if near and patties >= 7:
		door_open = true
		_play3d("Sound/DoorOpen/MetalDoorOpen", _centre(d))
		var panel: Node3D = d.get_node_or_null("DoorMesh")
		if panel == null: panel = d
		var t = create_tween(); t.tween_property(panel, "position", panel.position + Vector3(0, 2.6, 0), 2.0)
		main.show_message("You opened the secret door")
	elif near and door_msg_ready:
		door_msg_ready = false; door_away = 0.0
		main.show_message("You need 7 krabby patties to open this door")
	elif not near and not door_msg_ready:
		door_away += get_physics_process_delta_time()
		if door_away > 2.0: door_msg_ready = true   # DoOnce resets 2 s after you leave the door

func _spawn_planks(at: Vector3):
	if planks: return
	planks = Node3D.new(); planks.name = "LockedDoor"; add_child(planks); planks.global_position = at
	var wood = StandardMaterial3D.new(); wood.albedo_color = Color(0.45, 0.3, 0.16); wood.roughness = 1.0
	for i in 3:
		var b = StaticBody3D.new(); var m = MeshInstance3D.new(); var bm = BoxMesh.new(); bm.size = Vector3(1.6, 0.18, 0.06); bm.material = wood
		m.mesh = bm; b.add_child(m); var cs = CollisionShape3D.new(); var sh = BoxShape3D.new(); sh.size = bm.size; cs.shape = sh; b.add_child(cs)
		b.position = Vector3(0, -0.7 + i * 0.6, 0); b.rotation.z = [0.12, -0.1, 0.08][i]
		planks.add_child(b)

func _break_planks():   # LockedDoor_BP: the planks fall (physics) with the wood sound
	planks.set_meta("broken", true)
	_play3d("Sound/RemovePlanks/Wood_Bouncing_on_Wood_Planks", planks.global_position)
	for b in planks.get_children():
		var g = b.global_transform; var rb = RigidBody3D.new(); rb.global_transform = g
		for c in b.get_children(): b.remove_child(c); rb.add_child(c)
		planks.add_child(rb); rb.global_transform = g; b.queue_free()
		rb.apply_impulse(Vector3(randf_range(-1, 1), 0.5, randf_range(-1, 1)))

# ---------- SpongeBob AI ----------
func _ai(a, dt):
	if lab.has("LAB_TOUR"): return
	if a["dead"] or not is_instance_valid(a["body"]): return
	var b: CharacterBody3D = a["body"]
	var to_p = player.global_position - b.global_position
	var dist = to_p.length()
	# PawnSensing (sight 50 m, half-angle 90°, line of sight), checked a few times a second
	a["next_look"] -= dt
	if a["next_look"] <= 0:
		a["next_look"] = 0.25
		var seen = dist < 50.0 and _line_of_sight(b.global_position + Vector3(0, 0.6, 0), cam.global_position, b)
		if seen:
			if not a["sees"]:
				a["sees"] = true
				for c in b.get_children():
					if c is Node3D: c.visible = true
				if a["killer"]: _play2d("Sound/SpongeBobDialog/Hi_How_Are_Ya")
				if not a["audio"].playing: a["audio"].volume_db = 0; a["audio"].play()
			a["lost"] = 0.0
		elif a["sees"]:
			a["lost"] += 0.25
			if a["lost"] >= 0.6:   # RetriggerableDelay 0.6: can't see, chase music fades out over 3 s
				a["sees"] = false
				var t = create_tween(); t.tween_property(a["audio"], "volume_db", -60.0, 3.0); t.tween_callback(a["audio"].stop)
	if a["sees"] and not locked:
		var flat = Vector3(to_p.x, 0, to_p.z)
		if flat.length() > 0.1:
			b.rotation.y = atan2(-flat.z, flat.x)   # Unreal actors face their +X: turn that towards the player
			var v = flat.normalized() * AI_SPEED
			b.velocity.x = v.x; b.velocity.z = v.z
	else:
		b.velocity.x = 0; b.velocity.z = 0
	b.velocity.y = 0.0 if b.is_on_floor() else b.velocity.y - 9.8 * dt
	b.move_and_slide()
	if dist < 1.1 and not lab.has("LAB_GOD"):
		if a["killer"]: _caught(a)
		else:   # SpongeBoB_AI: laugh, jumpscare shake, gone
			a["dead"] = true; a["audio"].stop(); b.queue_free()
			_play2d("Sound/Laugh/SpongeBobLaughing"); shake = 1.0

func _caught(a):   # SpongeBobJumpdcare sequence, 3 s, EndingDead
	a["dead"] = true; locked = true
	var b: CharacterBody3D = a["body"]
	var fwd = -cam.global_transform.basis.z; fwd.y = 0; fwd = fwd.normalized()
	b.global_position = player.global_position + fwd * 0.9
	b.rotation.y = atan2(-fwd.x, -fwd.z) + PI / 2   # face the player
	_play2d("Sound/Laugh/SpongeBobLaughing_LOUD"); shake = 3.0
	await get_tree().create_timer(3.0).timeout
	main.end_game(1)

func _line_of_sight(from, to, exclude) -> bool:
	var q = PhysicsRayQueryParameters3D.create(from, to, 1, [exclude.get_rid(), player.get_rid()])
	return get_world_3d().direct_space_state.intersect_ray(q).is_empty()

# ---------- settings ----------
func apply_quality(q):
	# phones run hot at 120 Hz with dozens of lights: cap the frame rate and draw at a lower resolution, then scale up
	var vp = get_viewport()
	match q:
		"Low": vp.scaling_3d_scale = 0.55; vp.msaa_3d = Viewport.MSAA_DISABLED; flashlight.shadow_enabled = false; cam.far = 60.0; max_lights = 4; max_shadows = 0
		"Medium": vp.scaling_3d_scale = 0.7; vp.msaa_3d = Viewport.MSAA_DISABLED; flashlight.shadow_enabled = true; cam.far = 120.0; max_lights = 6; max_shadows = 1
		_: vp.scaling_3d_scale = 0.85; vp.msaa_3d = Viewport.MSAA_2X; flashlight.shadow_enabled = true; cam.far = 300.0; max_lights = 8; max_shadows = 2

# Only the lamps nearest the player are switched on (each extra light is another drawing pass on a phone)
var max_lights := 8
var max_shadows := 2
var light_t := 0.0
var level_lights := []
func _cull_lights(dt):
	light_t -= dt
	if light_t > 0.0: return
	light_t = 0.4
	if level_lights.is_empty():
		for l in level.find_children("*", "Light3D", true, false): level_lights.append(l)
	var p = player.global_position; var cand = []
	for l in level_lights:
		if not is_instance_valid(l): continue
		if l.has_meta("off"): l.visible = false; continue   # switched off by the story
		var r = l.omni_range if l is OmniLight3D else (l.spot_range if l is SpotLight3D else 1e9)
		var d = l.global_position.distance_to(p)
		if d < r + 4.0: cand.append([d, l])
		else: l.visible = false
	cand.sort_custom(func(x, y): return x[0] < y[0])
	for i in cand.size():
		cand[i][1].visible = i < max_lights
		# Unreal's stationary lamps cast shadows; on a phone only the nearest ones do
		cand[i][1].shadow_enabled = i < max_shadows and cand[i][1].get_meta("ue_shadow", false)

# ---------- helpers ----------
static func _v(a): return Vector3(a[0], a[1], a[2])
static func _q(a): return Quaternion(a[0], a[1], a[2], a[3]).normalized()
static func _ue(x, y, z): return Vector3(x, z, y) * 0.01   # Unreal cm -> metres, Y/Z swapped like the exported meshes

func _teleport(p: Vector3):
	player.global_position = p; player.velocity = Vector3.ZERO

func _look_at(p: Vector3):
	var d = p - cam.global_position
	player.rotation.y = atan2(-d.x, -d.z)
	cam.rotation.x = atan2(d.y, Vector2(d.x, d.z).length())

func _first(prefix: String) -> Node3D:
	for n in level.get_children():
		if n.name.begins_with("A_" + prefix) and not n.is_queued_for_deletion(): return n
	return null

func _centre(n: Node3D) -> Vector3:
	var box := AABB(); var any = false
	for mi in n.find_children("*", "MeshInstance3D", true, false):
		var bb = mi.global_transform * mi.get_aabb()
		box = bb if not any else box.merge(bb); any = true
	return box.get_center() if any else n.global_position

func _hide(actor, no_collide := false):
	var n = level.get_node_or_null("A_" + actor)
	if n == null: return
	for c in n.get_children():
		if c is Node3D: c.visible = false
		if c is Light3D: c.set_meta("off", true)
	if no_collide:
		for b in n.find_children("*", "StaticBody3D", true, false): b.collision_layer = 0

func _show(actor):
	var n = level.get_node_or_null("A_" + actor)
	if n == null: return
	for c in n.get_children():
		if c is Node3D: c.visible = true
		if c is Light3D: c.remove_meta("off")

func _show_collide(actor):
	_show(actor)
	var n = level.get_node_or_null("A_" + actor)
	if n == null: return
	for b in n.find_children("*", "StaticBody3D", true, false): b.collision_layer = 1

func _free(actor):
	var n = level.get_node_or_null("A_" + actor)
	if n: n.queue_free()

func _snd(rel: String, loop := false):
	for ext in [".ogg", ".wav"]:
		if ResourceLoader.exists(SND + rel + ext):
			var s = load(SND + rel + ext)
			if loop and s is AudioStreamOggVorbis: s = s.duplicate(); s.loop = true
			return s
	return null

func _play2d(rel):
	var a = AudioStreamPlayer.new(); a.stream = _snd(rel); add_child(a); a.play(); a.finished.connect(a.queue_free)

func _play3d(rel, at):
	var a = AudioStreamPlayer3D.new(); a.stream = _snd(rel); a.unit_size = 6.0; add_child(a); a.global_position = at; a.play(); a.finished.connect(a.queue_free)

func _secs() -> float: return (Time.get_ticks_msec() - t0) / 1000.0

# ---------- lab hooks (only used by the automatic tests) ----------
var lab := {}
var lab_move := Vector2.ZERO
var lab_move_until := 0.0
var shots := []

func _lab_setup():
	lab = main.lab
	if lab.has("LAB_PATTIES"): patties = int(lab["LAB_PATTIES"])
	if lab.has("LAB_KEY"): has_key = true
	if lab.has("LAB_INSIDE"): fired["EnterDoorTriggerBox"] = true; _teleport(_ue(-11567.8525, 1233.7504, 179.0))
	if lab.has("LAB_AT"):
		var p = lab["LAB_AT"].split(","); fired["EnterDoorTriggerBox"] = true
		_teleport(Vector3(float(p[0]), float(p[1]), float(p[2])))
		if p.size() > 3: player.rotation.y = deg_to_rad(float(p[3]))
	if lab.has("LAB_LOOK"):
		var l = lab["LAB_LOOK"].split(","); player.rotation.y = deg_to_rad(float(l[0])); cam.rotation.x = deg_to_rad(float(l[1]))
	if lab.has("LAB_LIGHT"): flashlight.visible = true
	if lab.has("LAB_JUMP"):   # press JUMP like the touch button does, and log the height
		get_tree().create_timer(float(lab["LAB_JUMP"])).timeout.connect(func():
			var y0 = player.global_position.y; jump()
			get_tree().create_timer(0.35).timeout.connect(func(): print("SHOT jump test: rose %.2f m" % (player.global_position.y - y0))))
	if lab.has("LAB_CHARS"):
		for n in level.find_children("*", "Node3D", true, false):
			if not n.has_meta("skel"): continue
			var ap = n.find_child("Anim", true, false); var sk = n.find_child("*", true, false)
			var sks = n.find_children("*", "Skeleton3D", true, false); var mis = n.find_children("*", "MeshInstance3D", true, false)
			var txt = "CHAR %s vis=%s pos=%s scale=%s meshes=%d" % [n.name, n.is_visible_in_tree(), n.global_position, n.global_transform.basis.get_scale(), mis.size()]
			if mis.size() > 0: txt += " aabb=%s skin=%s" % [mis[0].global_transform * mis[0].get_aabb(), mis[0].skin != null]
			if sks.size() > 0: txt += " hips=%s" % [sks[0].global_transform * sks[0].get_bone_global_pose(0).origin]
			if ap: txt += " playing=%s" % [ap.is_playing()]
			print(txt)
	if lab.has("LAB_LMDEBUG"):   # show only the baked lighting (white surfaces, no ambient or sun)
		var kinds = {}
		for mi in level.find_children("*", "MeshInstance3D", true, false):
			for i in mi.get_surface_override_material_count():
				var m = mi.get_surface_override_material(i)
				var k = m.get_class() if m else "null"
				if m is ShaderMaterial: k += ":" + (m.shader.resource_path if m.shader else "noshader")
				kinds[k] = kinds.get(k, 0) + 1
				if m is ShaderMaterial:
					m.set_shader_parameter("use_tex", false); m.set_shader_parameter("albedo_color", Color.WHITE)
			if mi.material_override: kinds["material_override"] = kinds.get("material_override", 0) + 1
		print("LMDEBUG materials: ", kinds)
		var seen = 0
		for mi in level.find_children("*", "MeshInstance3D", true, false):
			var m = mi.get_surface_override_material(0) if mi.get_surface_override_material_count() > 0 else null
			if not (m is ShaderMaterial) or seen >= 4: continue
			if mi.global_position.distance_to(player.global_position) > 15.0: continue
			seen += 1
			var t: Texture2D = m.get_shader_parameter("lightmap_tex"); var img = t.get_image() if t else null
			var sb: Vector4 = m.get_shader_parameter("lm_sb")
			var txt = "LMDEBUG %s sb=%s s0=%s a0=%s s1=%s a1=%s" % [mi.get_parent().name, sb, m.get_shader_parameter("lm_s0"), m.get_shader_parameter("lm_a0"), m.get_shader_parameter("lm_s1"), m.get_shader_parameter("lm_a1")]
			if img:
				if img.is_compressed(): img.decompress()
				var cx = clampi(int((0.5 * sb.x + sb.z) * img.get_width()), 0, img.get_width() - 1)
				var cy = clampi(int((0.5 * sb.y + sb.w) * 0.5 * img.get_height()), 0, img.get_height() / 2 - 1)
				txt += " img=%dx%d %s top=%s bottom=%s" % [img.get_width(), img.get_height(), img.get_format(), img.get_pixel(cx, cy), img.get_pixel(cx, cy + img.get_height() / 2)]
			print(txt)
		for w in find_children("*", "WorldEnvironment", true, false): w.environment.ambient_light_energy = 0.0
		for l in find_children("*", "DirectionalLight3D", true, false): l.visible = false
	if lab.has("LAB_MOVE"):   # "x,y,seconds": hold the stick that way for that long
		var m = lab["LAB_MOVE"].split(","); lab_move = Vector2(float(m[0]), float(m[1])); lab_move_until = float(m[2])
	if lab.has("LAB_TOP"):   # "x,z,size": a top-down map of the level from high above, for checking the layout
		var tp = lab["LAB_TOP"].split(","); var top = Camera3D.new(); top.projection = Camera3D.PROJECTION_ORTHOGONAL
		top.size = float(tp[2]); top.far = 500.0; add_child(top); top.global_position = Vector3(float(tp[0]), 120, float(tp[1]))
		top.rotation_degrees = Vector3(-90, 0, 0); top.current = true; touch.visible = false
		for a in ais:
			for c in a["body"].get_children():
				if c is Node3D: c.visible = true
	if lab.has("LAB_SHOTS"):   # "seconds:name,seconds:name" -> SHOT_DIR/name.png, then quit
		for s in lab["LAB_SHOTS"].split(","):
			var kv = s.split(":"); shots.append([float(kv[0]), kv[1]])

var lab_shot_t := 0.0
var tour := []; var tour_i := 0; var tour_t := 0.0; var tour_placed := false
# LAB_TOUR="x0,z0,x1,z1,step": stand at every walkable spot on a grid over that area and photograph both ways
func _tour_points(spec: String):
	var a = spec.split(","); var space = get_world_3d().direct_space_state
	var x = float(a[0])
	while x <= float(a[2]):
		var z = float(a[1])
		while z <= float(a[3]):
			var q = PhysicsRayQueryParameters3D.create(Vector3(x, 2.1, z), Vector3(x, -2.0, z)); q.collision_mask = 1
			var hit = space.intersect_ray(q)
			if hit and hit.position.y > -1.0 and hit.position.y < 2.0:
				tour.append([Vector3(x, hit.position.y + 0.97, z), 0.0]); tour.append([Vector3(x, hit.position.y + 0.97, z), 180.0])
			z += float(a[4])
		x += float(a[4])
	if tour.size() < 6:
		# no floor found by rays: stand under every lamp in the area instead (every room has one), at the player's height
		tour.clear()
		var y = player.global_position.y
		for l in data["lights"]:
			var lp = _v(l["xf"]["pos"])
			if lp.x >= float(a[0]) and lp.x <= float(a[2]) and lp.z >= float(a[1]) and lp.z <= float(a[3]):
				tour.append([Vector3(lp.x, y, lp.z), 0.0]); tour.append([Vector3(lp.x, y, lp.z), 90.0]); tour.append([Vector3(lp.x, y, lp.z), 180.0]); tour.append([Vector3(lp.x, y, lp.z), 270.0])
	print("SHOT tour points: ", tour.size())

func _lab_tick():
	if lab.has("LAB_TOUR"):
		if tour.is_empty() and tour_i == 0 and _secs() > 3.0:
			_tour_points(lab["LAB_TOUR"]); tour_t = _secs()
			if tour.is_empty(): get_tree().quit()
		if tour_i < tour.size() and _secs() - tour_t > 0.0:
			var tp = tour[tour_i]
			if not tour_placed:
				player.global_position = tp[0]; player.velocity = Vector3.ZERO; player.rotation_degrees.y = tp[1]; cam.rotation.x = 0.0
				tour_placed = true; tour_t = _secs() + 0.45
			else:
				var img = get_viewport().get_texture().get_image(); var dir = OS.get_environment("SHOT_DIR")
				var pre = lab["LAB_TOUR"].split(",")[5] if lab["LAB_TOUR"].split(",").size() > 5 else "tour"
				img.save_png(dir + "/%s_%03d.png" % [pre, tour_i])
				print("SHOT %s_%03d at %s yaw %d" % [pre, tour_i, tp[0], tp[1]]); tour_i += 1; tour_t = _secs(); tour_placed = false
				if tour_i >= tour.size(): get_tree().quit()
		return
	if lab.has("LAB_SHOOT") and _secs() > 3.0 and _secs() - lab_shot_t > 0.4:   # keep firing at whatever is in front
		lab_shot_t = _secs(); shoot()
	if shots.is_empty(): return
	if _secs() >= shots[0][0]:
		var s = shots.pop_front()
		var img = get_viewport().get_texture().get_image()
		var dir = OS.get_environment("SHOT_DIR")
		if dir == "": dir = "user://"
		img.save_png(dir + "/" + s[1] + ".png")
		print("SHOT %s t=%.1f pos=%s patties=%d key=%s door_open=%s locked=%s" % [s[1], _secs(), player.global_position, patties, has_key, door_open, locked])
		for a in ais:
			if is_instance_valid(a["body"]):
				var mis = a["body"].find_children("*", "MeshInstance3D", true, false)
				var vis = "%d meshes" % mis.size()
				if mis.size() > 0: vis += " visible=%s aabb=%s" % [mis[0].is_visible_in_tree(), mis[0].global_transform * mis[0].get_aabb()]
				print("  AI %s at %s sees=%s killer=%s dist=%.1f health=%d dead=%s %s" % [a["body"].name, a["body"].global_position, a["sees"], a["killer"], a["body"].global_position.distance_to(player.global_position), a["health"], a["dead"], vis])
			else: print("  AI gone (dead=%s)" % a["dead"])
		if shots.is_empty(): get_tree().quit()
