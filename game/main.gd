# Sponge Massacre for iPhone: the menus and game flow, rebuilt from the original widgets
# (ManeMenu, Story, Controlls, Settings, Credits, PauseMenu, EndingDead, Endingspongebobsuicide).
# Texts are the original game's own, word for word.
extends Node

const SND := "res://assets/sounds/SpongeMassacre/Content/"
const MENU_BG := "res://assets/tex/SpongeMassacre/Content/ManeMenu/Widgets/red_mist_spongebob_by_mewmarcy_ddi3n4o-350t.png"
const STORY := "Spongebob hasn't gone to work in a very long time. He's been acting suspicious, Bikini Bottom Police got a call from Mr Crab's. He reported strange noise coming from his home. The next day Patrick, Squidward and Sandy were reported missing. Bikini Bottom Police decided to raid SpongeBob's house.\n\nYou play as one of the police officers of the Bikini Bottom Police."
const ENDING_DEAD := "You were murdered 03/03/2021 and your body was found by officer Nancy 9 days later. 3 more people went missing and police decided not to interfere with the sponge."
const ENDING_TWO := "You left SpongeBob's house confused and scared. SpongeBob got what he deserved. He killed 9 people in 4 days. Never thought this would happen. I guess the demons got to him. SpongeBob's Patrick's and Squidward's houses were abandoned. Bikini bottom is traumatized."

var ui: CanvasLayer          # menus, messages, fades (above the touch controls)
var page: Control            # the current menu page
var fade_rect: ColorRect
var msg: Label
var music: AudioStreamPlayer
var click: AudioStreamPlayer
var title_font: Font
var font: Font
var game: Node = null        # the running level (game.gd)
var quality := "Medium"
var fps_cap := 0   # 0 = as fast as the screen allows (an iPhone addition: 30 / 60 / Max)
var lab := {}                # test hooks (lab only): LAB_* environment variables
var logf: FileAccess

# a small log file in the app's Documents (flushed every line), for crash reports and the Simulator test
func glog(msg: String):
	print(msg)
	if logf == null:
		logf = FileAccess.open("user://game-log.txt", FileAccess.WRITE)
	if logf:
		logf.store_line("%.1f %s" % [Time.get_ticks_msec() / 1000.0, msg]); logf.flush()

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS
	glog("Sponge Massacre starting: %s %s %s" % [OS.get_name(), RenderingServer.get_current_rendering_method(), DisplayServer.screen_get_size()])
	for k in ["LAB_AUTOSTART", "LAB_INSIDE", "LAB_AT", "LAB_SHOTS", "LAB_PAGE", "LAB_GOD", "LAB_PATTIES", "LAB_KEY", "LAB_ENDING", "LAB_LOOK", "LAB_LIGHT", "LAB_MOVE", "LAB_TOP", "LAB_SHOOT", "LAB_LMDEBUG", "LAB_CHARS", "LAB_JUMP", "LAB_TOUR", "LAB_GUNROT"]:
		if OS.get_environment(k) != "": lab[k] = OS.get_environment(k)
	for a in OS.get_cmdline_user_args() + OS.get_cmdline_args():   # iOS launch arguments: -LAB_AUTOSTART=1
		var kv = a.trim_prefix("-").split("=", true, 1)
		if kv.size() == 2 and kv[0].begins_with("LAB_"): lab[kv[0]] = kv[1]
	title_font = _font("Blackdeath"); font = _font("Krabby")
	ui = CanvasLayer.new(); ui.layer = 20; add_child(ui)
	music = AudioStreamPlayer.new(); add_child(music)
	click = AudioStreamPlayer.new(); click.stream = _snd("Sound/ManeMenu/ButtonClick"); add_child(click)
	var cfg = ConfigFile.new()
	if cfg.load("user://settings.cfg") == OK:
		quality = cfg.get_value("video", "quality", "Medium"); fps_cap = int(cfg.get_value("video", "fps", 0))
	Engine.max_fps = fps_cap
	msg = Label.new(); msg.set_anchors_and_offsets_preset(Control.PRESET_CENTER_BOTTOM)
	msg.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; msg.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	msg.offset_left = -520; msg.offset_right = 520; msg.offset_top = -230; msg.offset_bottom = -150
	_style(msg, 34); msg.modulate.a = 0.0; msg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ui.add_child(msg)
	fade_rect = ColorRect.new(); fade_rect.color = Color.BLACK; fade_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	fade_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE; fade_rect.modulate.a = 0.0; ui.add_child(fade_rect)
	if lab.has("LAB_SHOTS") and not lab.has("LAB_AUTOSTART"): _menu_shots()
	if lab.has("LAB_ENDING"): end_game(int(lab["LAB_ENDING"])); return
	if lab.has("LAB_AUTOSTART"): start_game(); return
	match lab.get("LAB_PAGE", ""):
		"story": show_story()
		"controls": show_controls()
		"settings": show_settings()
		"credits": show_credits()
		_: show_menu()

# ---------- menus ----------
func _page() -> Control:
	if page: page.queue_free()
	page = Control.new(); page.set_anchors_preset(Control.PRESET_FULL_RECT); ui.add_child(page)
	ui.move_child(page, 0)
	var black = ColorRect.new(); black.color = Color.BLACK; black.set_anchors_preset(Control.PRESET_FULL_RECT); page.add_child(black)
	var bg = TextureRect.new(); bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	bg.expand_mode = TextureRect.EXPAND_IGNORE_SIZE; bg.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	if ResourceLoader.exists(MENU_BG): bg.texture = load(MENU_BG)
	var dark = ColorRect.new(); dark.color = Color(0, 0, 0, 0.35); dark.set_anchors_preset(Control.PRESET_FULL_RECT)
	page.add_child(bg); page.add_child(dark)
	return page

func _menu_music():
	var s = _snd("Sound/ManeMenuMUsic/SpongeBob_Production_Music_House_of_Horror")
	if music.stream != s or not music.playing:
		music.stream = s; _loop(s); music.play()

func show_menu():
	_menu_music()
	var p = _page()
	var title = Label.new(); title.text = "Sponge Massacre"; _style(title, 96, title_font, Color(0.75, 0.0, 0.0))
	title.set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP); title.offset_left = -600; title.offset_right = 600; title.offset_top = 60; title.offset_bottom = 190
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; p.add_child(title)
	var box = _column(p, 230)
	_button(box, "Start", show_story)
	_button(box, "Settings", show_settings)
	_button(box, "Credits", show_credits)
	# the original's Quit button is left out: iPhone apps don't close themselves

func show_story():
	var p = _page()
	_heading(p, "Bikini Bottom Police")
	_body(p, STORY)
	var row = _row(p)
	_button(row, "Back", show_menu); _button(row, "Continue", show_controls)

func show_controls():
	var p = _page()
	_heading(p, "Controls")
	_body(p, "F to turn off/on your flashlight\nLeft click to shoot\nWASD to move\nWalk over or press E on items to pick them up\n\nOn iPhone: move with the stick, drag the right side to look,\nand use the SHOOT, LIGHT (F), USE (E) and JUMP buttons.")
	var row = _row(p)
	_button(row, "Start", start_game)

func show_settings():
	var p = _page()
	_heading(p, "Settings")
	var box = _column(p, 230)
	for q in ["Low", "Medium", "Epic"]:
		var b = _button(box, q + ("  ✓" if q == quality else ""), func(): _set_quality(q))
	var names = {30: "30", 60: "60", 0: "Max"}
	_button(box, "Frame rate: " + names.get(fps_cap, "Max"), _next_fps)
	var row = _row(p); _button(row, "Back", show_menu)

func _next_fps():
	fps_cap = {30: 60, 60: 0, 0: 30}.get(fps_cap, 0)
	Engine.max_fps = fps_cap
	_save_settings(); show_settings()

func _save_settings():
	var cfg = ConfigFile.new(); cfg.set_value("video", "quality", quality); cfg.set_value("video", "fps", fps_cap); cfg.save("user://settings.cfg")

func _set_quality(q):
	quality = q
	_save_settings()
	if game: game.apply_quality(q)
	show_settings(); show_message("Graphics settings successfully applied", 2.0)

func show_credits():
	var p = _page()
	_heading(p, "Credits")
	_body(p, "Game made by\nHaris")
	var row = _row(p); _button(row, "Back", show_menu)

# ---------- game ----------
func start_game():
	glog("start_game: begin")
	music.stop()
	await fade(true, 0.4)
	glog("start_game: faded")
	if page: page.queue_free(); page = null
	if game: game.queue_free()
	# the level is big: load it in the background and show progress, so the app never looks frozen
	var loading = Label.new(); _style(loading, 40); loading.text = "Loading..."
	loading.set_anchors_and_offsets_preset(Control.PRESET_CENTER); loading.offset_left = -300; loading.offset_right = 300
	loading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; ui.add_child(loading)
	var t_load = Time.get_ticks_msec()
	ResourceLoader.load_threaded_request("res://level.tscn")
	var progress = []
	var last_pc = -1
	while true:
		var st = ResourceLoader.load_threaded_get_status("res://level.tscn", progress)
		if st != ResourceLoader.THREAD_LOAD_IN_PROGRESS: break
		var pc = int(progress[0] * 100 if progress.size() > 0 else 0)
		if pc != last_pc: last_pc = pc; glog("loading %d%%" % pc)
		loading.text = "Loading... %d%%" % pc
		await get_tree().process_frame
	var packed = ResourceLoader.load_threaded_get("res://level.tscn")
	glog("start_game: level loaded in %d ms (%s)" % [Time.get_ticks_msec() - t_load, packed])
	loading.queue_free()
	game = load("res://game.gd").new()
	game.main = self; game.level_scene = packed
	add_child(game)
	glog("start_game: game ready")
	fade(false, 1.5)   # the level's FadeIn sequence

func pause_menu():
	get_tree().paused = true
	var p = Control.new(); p.set_anchors_preset(Control.PRESET_FULL_RECT); p.process_mode = Node.PROCESS_MODE_ALWAYS
	var dim = ColorRect.new(); dim.color = Color(0, 0, 0, 0.6); dim.set_anchors_preset(Control.PRESET_FULL_RECT); p.add_child(dim)
	ui.add_child(p); page = p
	_heading(p, "Pause Menu")
	var box = _column(p, 260)
	_button(box, "Resume", func(): get_tree().paused = false; p.queue_free(); page = null)
	_button(box, "Quit game", func(): get_tree().paused = false; to_menu())

func to_menu():
	if game: game.queue_free(); game = null
	show_menu(); fade(false, 0.3)

func end_game(which: int):
	if game: game.queue_free(); game = null
	music.stop()
	var p = Control.new(); p.set_anchors_preset(Control.PRESET_FULL_RECT)
	var bg = ColorRect.new(); bg.color = Color.BLACK; bg.set_anchors_preset(Control.PRESET_FULL_RECT); p.add_child(bg)
	if page: page.queue_free()
	page = p; ui.add_child(p); ui.move_child(p, 0)
	_heading(p, "Ending one of two" if which == 1 else "Ending two of two")
	_body(p, ENDING_DEAD if which == 1 else ENDING_TWO)
	var row = _row(p); _button(row, "Quit game", to_menu)
	fade(false, 1.0)

func show_message(text: String, secs := 3.0):
	msg.text = text
	var t = create_tween(); t.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	t.tween_property(msg, "modulate:a", 1.0, 0.25); t.tween_interval(secs); t.tween_property(msg, "modulate:a", 0.0, 0.6)

func fade(to_black: bool, secs: float):
	if lab.has("LAB_SHOTS"): secs = 0.01   # tests: no fades in the screenshots
	var t = create_tween(); t.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	t.tween_property(fade_rect, "modulate:a", 1.0 if to_black else 0.0, secs)
	await t.finished

# lab only: screenshots of menu pages and endings ("seconds:name,..." into SHOT_DIR), then quit
func _menu_shots():
	for spec in lab["LAB_SHOTS"].split(","):
		var kv = spec.split(":")
		await get_tree().create_timer(float(kv[0]) - 0.0).timeout
		var dir = OS.get_environment("SHOT_DIR")
		if dir == "": dir = "user://"
		get_viewport().get_texture().get_image().save_png(dir + "/" + kv[1] + ".png"); print("SHOT ", kv[1])
	get_tree().quit()

# ---------- helpers ----------
func _font(part: String) -> Font:
	# in the exported app only the ".import" entries are listed, so match those too
	for f in DirAccess.get_files_at("res://assets/fonts"):
		var n = f.trim_suffix(".import")
		if n.contains(part) and (n.ends_with(".ttf") or n.ends_with(".otf")) and ResourceLoader.exists("res://assets/fonts/" + n):
			return load("res://assets/fonts/" + n)
	push_error("font not found: " + part)
	return ThemeDB.fallback_font

func _style(l: Label, size: int, f: Font = null, col := Color.WHITE):
	l.add_theme_font_override("font", f if f else font)
	l.add_theme_font_size_override("font_size", size)
	l.add_theme_color_override("font_color", col)
	l.add_theme_color_override("font_outline_color", Color.BLACK)
	l.add_theme_constant_override("outline_size", 10)

func _heading(p, text):
	var l = Label.new(); l.text = text; _style(l, 64, title_font, Color(0.75, 0.0, 0.0))
	l.set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP); l.offset_left = -600; l.offset_right = 600; l.offset_top = 40; l.offset_bottom = 130
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; p.add_child(l)

func _body(p, text):
	var l = Label.new(); l.text = text; _style(l, 28)
	l.set_anchors_and_offsets_preset(Control.PRESET_CENTER); l.offset_left = -520; l.offset_right = 520; l.offset_top = -200; l.offset_bottom = 170
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; p.add_child(l)

func _column(p, top) -> VBoxContainer:
	var b = VBoxContainer.new(); b.set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP)
	b.offset_left = -200; b.offset_right = 200; b.offset_top = top; b.offset_bottom = top + 400
	b.add_theme_constant_override("separation", 18); p.add_child(b); return b

func _row(p) -> HBoxContainer:
	var b = HBoxContainer.new(); b.set_anchors_and_offsets_preset(Control.PRESET_CENTER_BOTTOM)
	b.offset_left = -400; b.offset_right = 400; b.offset_top = -140; b.offset_bottom = -50
	b.alignment = BoxContainer.ALIGNMENT_CENTER; b.add_theme_constant_override("separation", 60); p.add_child(b); return b

func _button(parent, text, cb) -> Button:
	var b = Button.new(); b.text = text; b.flat = true; b.focus_mode = Control.FOCUS_NONE
	b.custom_minimum_size = Vector2(260, 72)
	b.add_theme_font_override("font", font); b.add_theme_font_size_override("font_size", 44)
	b.add_theme_color_override("font_color", Color(1, 0.92, 0.2))
	b.add_theme_color_override("font_hover_color", Color(1, 0.3, 0.2))
	b.add_theme_color_override("font_pressed_color", Color(1, 0.3, 0.2))
	b.add_theme_color_override("font_outline_color", Color.BLACK); b.add_theme_constant_override("outline_size", 10)
	b.pressed.connect(func(): click.play(); cb.call())
	parent.add_child(b); return b

func _snd(rel: String):
	for ext in [".ogg", ".wav"]:
		if ResourceLoader.exists(SND + rel + ext): return load(SND + rel + ext)
	return null

static func _loop(s):
	if s is AudioStreamOggVorbis: s.loop = true
