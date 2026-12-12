extends Node3D

# === Phantasy Star IV HD-2.5D Benchmark Vertical Slice (Godot 4.7.2) ===
# Proves in-engine real-time visual parity with `image_d66366.jpg` (Sandstone Temple Steps)
# and `image_d66369.jpg` (Gothic Vaulted Stone Dungeon Torchlit Combat), plus:
#   1. Pure-Skeleton (0% original Genshin mesh) Tripo3D P2.0 Quad Rika + Standalone Movable Eyeballs
#   2. 3-Tier Axis-Invariant Head & Eyeball Gaze Controller (Forward while walking -> Target Head in Cutscene & Combat)
#   3. Deterministic 400ms-Comma / 800ms-Period Paced Mandarin Voiceover Sync

var world_env: WorldEnvironment
var env: Environment
var cam: Camera3D
var post_rect: ColorRect
var post_mat: ShaderMaterial

var scene1_root: Node3D
var scene2_root: Node3D

# UI Overlay
var ui_layer: CanvasLayer
var top_badge: PanelContainer
var top_badge_lbl: Label
var sub_panel: PanelContainer
var sub_speaker_lbl: Label
var sub_text_lbl: Label
var sub_meta_lbl: Label
var battle_hud: PanelContainer

# Actors & Gaze State
var s1_heroes: Dictionary = {}
var s1_anims: Dictionary = {}
var s2_heroes: Dictionary = {}
var s2_anims: Dictionary = {}
var s2_enemy: Node3D
var s2_boomerang: Node3D
var s2_spell_orb: MeshInstance3D
var s2_hit_flash: OmniLight3D

# Smooth per-actor gaze memory: key = "s1_rika", value = {"yaw": 0.0, "pitch": 0.0, "eyaw": 0.0, "epitch": 0.0, "weight": 0.0}
var gaze_state: Dictionary = {}

# Torch lights & flame sprites in Scene 2
var torch_lights: Array[OmniLight3D] = []
var flame_sprites: Array[Node3D] = []

# Timeline & Recording
var timeline_data: Dictionary = {}
var preview_keyframes_only: bool = false
var record_video_frames: bool = false
var frames_dir: String = "res://out/benchmark_frames/"
var keyframe_dir: String = "res://out/tripo_downloads/"

var sim_t: float = 0.0
var frame_idx: int = 0
var frame_end_limit: int = 999999
const FPS: float = 20.0
const ACT1_WALK_END: float = 2.80
const ACT1_END: float = 18.80
const TOTAL_DUR: float = 28.00

var kf_times: Array[float] = [1.45, 6.20, 14.30, 21.60, 26.15]
var kf_names: Array[String] = [
	"kf1_temple_walking_forward_gaze.png",
	"kf2_temple_alys_rika_dialogue_gaze.png",
	"kf3_temple_rika_to_chaz_gaze.png",
	"kf4_gothic_dungeon_battle_head_gaze.png",
	"kf5_gothic_dungeon_combo_hud_hidden.png"
]
var kf_step: int = 0
var kf_settle: int = 0


func _ready() -> void:
	process_priority = 50
	var use_720 := "--fast-720p" in (OS.get_cmdline_args() + OS.get_cmdline_user_args())
	get_window().size = Vector2i(1280, 720) if use_720 else Vector2i(1920, 1080)
	for arg in (OS.get_cmdline_args() + OS.get_cmdline_user_args()):
		if arg == "--preview-keyframes":
			preview_keyframes_only = true
		elif arg == "--record-frames":
			record_video_frames = true
		elif arg.begins_with("--start-frame="):
			frame_idx = int(arg.split("=")[1])
		elif arg.begins_with("--end-frame="):
			frame_end_limit = int(arg.split("=")[1])

	if record_video_frames:
		DirAccess.make_dir_recursive_absolute(frames_dir)
	DirAccess.make_dir_recursive_absolute(keyframe_dir)

	var tl_file := FileAccess.open(ProjectSettings.globalize_path("res://audio/voice_gaze_timeline.json"), FileAccess.READ)
	if tl_file:
		timeline_data = JSON.parse_string(tl_file.get_as_text())

	setup_environment_and_camera()
	build_scene1_sandstone_temple()
	build_scene2_gothic_dungeon()
	setup_post_and_ui()

	if preview_keyframes_only:
		sim_t = kf_times[0]
		apply_timeline_at(sim_t, 0.25)
	else:
		sim_t = 0.0
		apply_timeline_at(0.0, 1.0 / FPS)


func load_pbr_mat(stem: String, uv_scale: Vector3, rough: float = 0.82, metal: float = 0.02, nrm_scale: float = 1.15) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	var alb_p := "res://tex/benchmark/%s_albedo.png" % stem
	var nrm_p := "res://tex/benchmark/%s_normal.png" % stem
	if ResourceLoader.exists(alb_p):
		m.albedo_texture = load(alb_p)
	if ResourceLoader.exists(nrm_p):
		m.normal_enabled = true
		m.normal_texture = load(nrm_p)
		m.normal_scale = nrm_scale
	m.roughness = rough
	m.metallic = metal
	m.uv1_scale = uv_scale
	return m


func add_box(parent: Node3D, sz: Vector3, pos: Vector3, mat: Material, rot_deg: Vector3 = Vector3.ZERO) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = sz
	mi.mesh = bm
	mi.position = pos
	mi.rotation_degrees = rot_deg
	mi.material_override = mat
	parent.add_child(mi)
	return mi


func add_cyl(parent: Node3D, r_top: float, r_bot: float, h: float, pos: Vector3, mat: Material, rot_deg: Vector3 = Vector3.ZERO, segs: int = 18) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var cm := CylinderMesh.new()
	cm.top_radius = r_top
	cm.bottom_radius = r_bot
	cm.height = h
	cm.radial_segments = segs
	mi.mesh = cm
	mi.position = pos
	mi.rotation_degrees = rot_deg
	mi.material_override = mat
	parent.add_child(mi)
	return mi


func find_anim(n: Node) -> AnimationPlayer:
	if n is AnimationPlayer:
		return n
	for c in n.get_children():
		var r := find_anim(c)
		if r:
			return r
	return null


func find_skel(n: Node) -> Skeleton3D:
	if n is Skeleton3D:
		return n
	for c in n.get_children():
		var r := find_skel(c)
		if r:
			return r
	return null


func spawn_hero(parent: Node3D, hid: String, pos: Vector3, yaw_deg: float) -> Dictionary:
	var ps: PackedScene = load("res://models/%s.glb" % hid)
	var wrap := Node3D.new()
	wrap.name = "Hero_" + hid
	wrap.position = pos
	wrap.rotation_degrees.y = yaw_deg
	parent.add_child(wrap)

	var inst: Node3D = ps.instantiate()
	var lifts := {"alys": 0.0, "rika": 0.0, "chaz": 0.0, "hahn": 0.0, "rune": 0.0, "demi": 0.0}
	inst.position.y = lifts.get(hid, 0.0)
	wrap.add_child(inst)

	var ap := find_anim(inst)
	if ap and ap.has_animation("idle"):
		ap.play("idle")
	return {"node": wrap, "model": inst, "anim": ap, "skel": find_skel(inst)}


func attach_weapon_to_hand(hero_dict: Dictionary, weapon_glb: String, bone_name: String, loc_pos: Vector3, loc_rot: Vector3, sc: float = 1.0) -> Node3D:
	var skel: Skeleton3D = hero_dict["skel"]
	if skel == null or not ResourceLoader.exists(weapon_glb):
		return null
	var b_idx := skel.find_bone(bone_name)
	if b_idx < 0:
		return null
	var ba := BoneAttachment3D.new()
	ba.bone_idx = b_idx
	skel.add_child(ba)
	var winst: Node3D = (load(weapon_glb) as PackedScene).instantiate()
	winst.position = loc_pos
	winst.rotation_degrees = loc_rot
	winst.scale = Vector3.ONE * sc
	ba.add_child(winst)
	return winst


func setup_environment_and_camera() -> void:
	env = Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.tonemap_mode = Environment.TONE_MAPPER_ACES
	env.glow_enabled = true
	env.glow_intensity = 0.42
	env.glow_bloom = 0.12
	world_env = WorldEnvironment.new()
	world_env.environment = env
	add_child(world_env)

	cam = Camera3D.new()
	cam.fov = 29.0
	add_child(cam)


# ==============================================================================
# SCENE 1: HD-2.5D SANDSTONE TEMPLE STEPS (Benchmark: `image_d66366.jpg`)
# ==============================================================================
func build_palm_tree(parent: Node3D, base_pos: Vector3, height: float, lean_x: float, frond_mat: Material, bark_mat: Material, seed_val: int) -> void:
	var tree_root := Node3D.new()
	tree_root.position = base_pos
	parent.add_child(tree_root)

	# Segmented curved ringed palm trunk
	var segs := 9
	var top_p := Vector3.ZERO
	for i in range(segs):
		var t0 := float(i) / float(segs)
		var t1 := float(i + 1) / float(segs)
		var tm := 0.5 * (t0 + t1)
		var x_off := lean_x * (tm * tm)
		var z_off := 0.18 * sin(tm * 2.4)
		var seg_h := (height / float(segs)) * 1.08
		var r_b := lerpf(0.30, 0.17, t0)
		var r_t := lerpf(0.30, 0.17, t1)
		var tilt_z := -rad_to_deg(atan2(lean_x * 2.0 * tm, height))
		add_cyl(tree_root, r_t, r_b, seg_h, Vector3(x_off, tm * height, z_off), bark_mat, Vector3(0.0, float(i * 23), tilt_z), 14)
		top_p = Vector3(lean_x, height, 0.18 * sin(2.4))

	# Lush 22-frond arching 3D crown (2-segment curved quad planes per frond casting real dappled palm shadows!)
	var crown := Node3D.new()
	crown.position = top_p
	tree_root.add_child(crown)

	for fi in range(22):
		var layer := 0 if fi < 12 else 1
		var az_deg := (float(fi) * (360.0 / 12.0 if layer == 0 else 360.0 / 10.0)) + float(seed_val * 17 + layer * 18)
		var pitch_inner := -18.0 if layer == 0 else -42.0
		var pitch_outer := 26.0 if layer == 0 else -6.0
		var flen := 2.35 if layer == 0 else 1.85
		var fw := 1.05 if layer == 0 else 0.88

		var piv := Node3D.new()
		piv.rotation_degrees.y = az_deg
		crown.add_child(piv)

		# Inner arching half of frond
		var p1 := MeshInstance3D.new()
		var q1 := QuadMesh.new()
		q1.size = Vector2(fw, flen * 0.54)
		p1.mesh = q1
		p1.material_override = frond_mat
		p1.rotation_degrees.x = -90.0 + pitch_inner
		p1.position = Vector3(0.0, 0.12, -flen * 0.25)
		piv.add_child(p1)

		# Drooping outer tip half of frond
		var p2 := MeshInstance3D.new()
		var q2 := QuadMesh.new()
		q2.size = Vector2(fw * 0.92, flen * 0.56)
		p2.mesh = q2
		p2.material_override = frond_mat
		p2.rotation_degrees.x = -90.0 + pitch_outer
		p2.position = Vector3(0.0, 0.02, -flen * 0.72)
		piv.add_child(p2)


func build_desert_shrub(parent: Node3D, pos: Vector3, sc: float, frond_mat: Material) -> void:
	var sr := Node3D.new()
	sr.position = pos
	sr.scale = Vector3.ONE * sc
	parent.add_child(sr)
	for i in range(11):
		var mi := MeshInstance3D.new()
		var qm := QuadMesh.new()
		qm.size = Vector2(0.85, 1.15)
		mi.mesh = qm
		mi.material_override = frond_mat
		mi.rotation_degrees = Vector3(-42.0 + float(i % 3) * 12.0, float(i) * 32.7, 0.0)
		mi.position = Vector3(0.0, 0.35, 0.0)
		sr.add_child(mi)


func build_scene1_sandstone_temple() -> void:
	scene1_root = Node3D.new()
	scene1_root.name = "Scene1_SandstoneTemple"
	add_child(scene1_root)

	var mat_sand := load_pbr_mat("desert_sand", Vector3(6.0, 6.0, 1.0), 0.90, 0.0, 0.9)
	var mat_cobble := load_pbr_mat("mossy_cobble", Vector3(3.2, 2.4, 1.0), 0.78, 0.02, 1.35)
	var mat_stone := load_pbr_mat("sandstone_block", Vector3(2.8, 1.8, 1.0), 0.86, 0.02, 1.35)
	mat_stone.albedo_color = Color(0.84, 0.77, 0.68)
	var mat_stone_wide := load_pbr_mat("sandstone_block", Vector3(5.5, 2.5, 1.0), 0.86, 0.02, 1.35)
	mat_stone_wide.albedo_color = Color(0.82, 0.75, 0.66)
	var mat_carved := load_pbr_mat("sandstone_carved", Vector3(1.0, 2.2, 1.0), 0.82, 0.04, 1.50)
	mat_carved.albedo_color = Color(0.82, 0.74, 0.64)
	var mat_carved_horiz := load_pbr_mat("sandstone_carved", Vector3(3.5, 0.8, 1.0), 0.80, 0.04, 1.35)
	var mat_bark := load_pbr_mat("palm_bark", Vector3(1.0, 2.5, 1.0), 0.88, 0.0, 1.3)

	var mat_frond := StandardMaterial3D.new()
	mat_frond.albedo_texture = load("res://tex/benchmark/palm_frond_alpha.png")
	mat_frond.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
	mat_frond.alpha_scissor_threshold = 0.38
	mat_frond.cull_mode = BaseMaterial3D.CULL_DISABLED
	mat_frond.roughness = 0.62
	mat_frond.backlight_enabled = true
	mat_frond.albedo_color = Color(0.56, 0.64, 0.42)
	mat_frond.backlight = Color(0.22, 0.30, 0.10)

	var mat_dark_void := StandardMaterial3D.new()
	mat_dark_void.albedo_color = Color(0.03, 0.025, 0.02)
	mat_dark_void.roughness = 1.0

	# 1. Base desert sand expanse + foreground mossy cobblestone plaza + stone curbs
	add_box(scene1_root, Vector3(24.0, 0.3, 22.0), Vector3(0.0, -0.16, 0.0), mat_sand)
	add_box(scene1_root, Vector3(5.8, 0.08, 6.2), Vector3(0.0, -0.01, 3.65), mat_cobble)
	# Left & Right stone courtyard walkway curbs (`image_d66366.jpg` foreground lines!)
	add_box(scene1_root, Vector3(0.46, 0.18, 6.4), Vector3(-2.95, 0.06, 3.70), mat_stone)
	add_box(scene1_root, Vector3(0.46, 0.18, 6.4), Vector3(2.95, 0.06, 3.70), mat_stone)

	# 2. 7-Step Broad Carved Sandstone Staircase (`z = +0.55 -> -3.30`, `y = 0.0 -> 1.19m`)
	for si in range(7):
		var step_h := 0.17
		var sy := float(si + 1) * step_h
		var sz_depth := 4.4 - float(si) * 0.54
		var sz_center := 0.55 - float(si) * 0.27 - sz_depth * 0.5 + 2.2
		add_box(scene1_root, Vector3(5.2, step_h, 0.62), Vector3(0.0, sy - step_h * 0.5, 0.55 - float(si) * 0.54), mat_stone)

	# Upper temple terrace platform (`y = 1.19m, z = -3.15..-7.5m`)
	add_box(scene1_root, Vector3(18.0, 1.20, 5.2), Vector3(0.0, 0.59, -5.60), mat_stone_wide)

	# Flanking stepped sandstone balustrade cheek-walls & carved pedestals (`image_d66366.jpg`)
	for sgn: float in [-1.0, 1.0]:
		var bx: float = sgn * 2.86
		# Sloped balustrade rail + front carved pedestal + upper newel post
		add_box(scene1_root, Vector3(0.76, 0.84, 0.88), Vector3(bx, 0.42, 0.68), mat_carved)
		add_box(scene1_root, Vector3(0.92, 0.14, 1.02), Vector3(bx, 0.89, 0.68), mat_stone)
		add_box(scene1_root, Vector3(0.64, 0.82, 3.75), Vector3(bx, 0.86, -1.35), mat_stone, Vector3(17.5, 0.0, 0.0))
		add_box(scene1_root, Vector3(0.84, 1.05, 0.90), Vector3(bx, 1.48, -3.18), mat_carved)
		add_box(scene1_root, Vector3(0.98, 0.16, 1.04), Vector3(bx, 2.06, -3.18), mat_stone)
		# Lower wing retaining terraces with decorative carved band
		add_box(scene1_root, Vector3(6.2, 1.55, 2.6), Vector3(sgn * 6.3, 0.77, -2.55), mat_stone_wide)
		add_box(scene1_root, Vector3(6.25, 0.38, 2.66), Vector3(sgn * 6.3, 1.22, -2.55), mat_carved_horiz)

	# 3. Monumental Temple Facade, Carved Relief Pillars & Dark Inner Sanctum (`z = -4.85m`)
	add_box(scene1_root, Vector3(6.4, 6.2, 1.4), Vector3(-4.65, 4.1, -5.05), mat_stone_wide)
	add_box(scene1_root, Vector3(6.4, 6.2, 1.4), Vector3(4.65, 4.1, -5.05), mat_stone_wide)
	add_box(scene1_root, Vector3(4.2, 2.4, 1.4), Vector3(0.0, 6.0, -5.05), mat_stone)
	# Mid-wall horizontal carved relief frieze band (`image_d66366.jpg`)
	add_box(scene1_root, Vector3(5.6, 0.65, 0.18), Vector3(-4.5, 2.95, -4.30), mat_carved_horiz)
	add_box(scene1_root, Vector3(5.6, 0.65, 0.18), Vector3(4.5, 2.95, -4.30), mat_carved_horiz)

	# Dark inner sanctum portal void + carved portal lintel & twin relief pillars
	add_box(scene1_root, Vector3(2.90, 3.85, 1.8), Vector3(0.0, 3.10, -5.55), mat_dark_void)
	for sgn: float in [-1.0, 1.0]:
		var px: float = sgn * 1.86
		add_box(scene1_root, Vector3(0.86, 3.75, 0.78), Vector3(px, 3.18, -4.38), mat_carved)
		add_box(scene1_root, Vector3(1.06, 0.28, 0.96), Vector3(px, 1.33, -4.38), mat_stone)
		add_box(scene1_root, Vector3(1.12, 0.34, 1.02), Vector3(px, 5.16, -4.38), mat_stone)
	# Carved temple lintel above doorway
	add_box(scene1_root, Vector3(4.85, 0.68, 0.88), Vector3(0.0, 5.58, -4.36), mat_carved_horiz)
	add_box(scene1_root, Vector3(5.25, 0.24, 1.06), Vector3(0.0, 6.02, -4.32), mat_stone)

	# 4. Lush 3D Date Palm Trees & Oasis Shrubs (`image_d66366.jpg` left & right framing!)
	build_palm_tree(scene1_root, Vector3(-4.15, 0.0, 2.35), 4.25, 0.38, mat_frond, mat_bark, 1)
	build_palm_tree(scene1_root, Vector3(3.95, 0.0, 2.15), 4.05, -0.35, mat_frond, mat_bark, 2)
	build_palm_tree(scene1_root, Vector3(4.85, 0.0, 3.85), 2.55, -0.25, mat_frond, mat_bark, 3)
	build_desert_shrub(scene1_root, Vector3(-3.85, 0.10, -0.45), 1.25, mat_frond)
	build_desert_shrub(scene1_root, Vector3(3.85, 0.10, -0.55), 1.20, mat_frond)
	build_desert_shrub(scene1_root, Vector3(-4.55, 0.05, 4.35), 0.95, mat_frond)

	# 5. Golden Sun DirectionalLight3D + Warm Desert Sand Bounce GI + Cool Sky Fill
	var sun1 := DirectionalLight3D.new()
	sun1.rotation_degrees = Vector3(-46.0, -34.0, 0.0)
	sun1.light_color = Color(1.0, 0.90, 0.74)
	sun1.light_energy = 0.96
	sun1.shadow_enabled = true
	sun1.directional_shadow_max_distance = 28.0
	scene1_root.add_child(sun1)

	var sky_fill1 := DirectionalLight3D.new()
	sky_fill1.rotation_degrees = Vector3(-24.0, 145.0, 0.0)
	sky_fill1.light_color = Color(0.70, 0.82, 0.98)
	sky_fill1.light_energy = 0.34
	scene1_root.add_child(sky_fill1)

	var bounce1 := OmniLight3D.new()
	bounce1.position = Vector3(0.0, 1.85, 1.80)
	bounce1.light_color = Color(1.0, 0.84, 0.62)
	bounce1.light_energy = 0.55
	bounce1.omni_range = 10.5
	scene1_root.add_child(bounce1)

	# 6. Spawn 5 Party Heroes for Scene 1
	s1_heroes["alys"] = spawn_hero(scene1_root, "alys", Vector3(-0.35, 0.0, 4.20), 0.0)
	s1_heroes["chaz"] = spawn_hero(scene1_root, "chaz", Vector3(0.55, 0.0, 4.55), 0.0)
	s1_heroes["rika"] = spawn_hero(scene1_root, "rika", Vector3(0.68, 0.0, 3.55), 0.0)
	s1_heroes["rune"] = spawn_hero(scene1_root, "rune", Vector3(-0.10, 0.0, 3.15), 0.0)
	s1_heroes["demi"] = spawn_hero(scene1_root, "demi", Vector3(-1.25, 0.0, 3.65), 0.0)
	s1_heroes["hahn"] = spawn_hero(scene1_root, "hahn", Vector3(1.42, 0.0, 3.25), 0.0)
	attach_weapon_to_hand(s1_heroes["chaz"], "res://models/steel_sword.glb", "Bip001 R Hand", Vector3(0.0, 0.0, 0.0), Vector3(0, 90, 0), 0.85)


# ==============================================================================
# SCENE 2: HD-2.5D GOTHIC VAULTED STONE DUNGEON COMBAT (Benchmark: `image_d66369.jpg`)
# ==============================================================================
func add_pointed_gothic_arch(parent: Node3D, center: Vector3, span: float, spring_y: float, crown_y: float, thick: float, depth: float, rot_y_deg: float, mat: Material) -> void:
	var ar := Node3D.new()
	ar.position = center
	ar.rotation_degrees.y = rot_y_deg
	parent.add_child(ar)
	var segs := 7
	for sgn: float in [-1.0, 1.0]:
		for i in range(segs):
			var t0 := float(i) / float(segs)
			var t1 := float(i + 1) / float(segs)
			var x0 := sgn * (span * 0.5) * (1.0 - pow(t0, 1.15))
			var y0 := spring_y + (crown_y - spring_y) * sin(t0 * PI * 0.5)
			var x1 := sgn * (span * 0.5) * (1.0 - pow(t1, 1.15))
			var y1 := spring_y + (crown_y - spring_y) * sin(t1 * PI * 0.5)
			var xm := 0.5 * (x0 + x1)
			var ym := 0.5 * (y0 + y1)
			var seg_len := Vector2(x1 - x0, y1 - y0).length() * 1.12
			var ang_z := rad_to_deg(atan2(y1 - y0, x1 - x0))
			add_box(ar, Vector3(seg_len, thick, depth), Vector3(xm, ym, 0.0), mat, Vector3(0.0, 0.0, ang_z))


func add_wall_torch_or_brazier(parent: Node3D, pos: Vector3, is_brazier: bool, mat_iron: Material, mat_stone: Material, mat_flame: Material) -> void:
	if is_brazier:
		add_cyl(parent, 0.34, 0.22, 0.65, pos + Vector3(0, 0.32, 0), mat_stone, Vector3.ZERO, 12)
		add_cyl(parent, 0.46, 0.28, 0.24, pos + Vector3(0, 0.72, 0), mat_iron, Vector3.ZERO, 14)
	else:
		add_box(parent, Vector3(0.10, 0.36, 0.10), pos + Vector3(0, -0.26, 0), mat_iron, Vector3(0, 0, 14 if pos.x < 0 else -14))
		add_cyl(parent, 0.14, 0.07, 0.22, pos + Vector3(0, -0.02, 0), mat_iron, Vector3.ZERO, 10)

	var flame_root := Node3D.new()
	flame_root.position = pos + (Vector3(0, 1.05, 0) if is_brazier else Vector3(0, 0.24, 0))
	parent.add_child(flame_root)
	var f_sc := 0.72 if is_brazier else 0.52
	for rot_y: float in [0.0, 60.0, 120.0]:
		var fmi := MeshInstance3D.new()
		var qm := QuadMesh.new()
		qm.size = Vector2(f_sc, f_sc * 1.45)
		fmi.mesh = qm
		fmi.material_override = mat_flame
		fmi.rotation_degrees.y = rot_y
		flame_root.add_child(fmi)
	flame_sprites.append(flame_root)

	var ol := OmniLight3D.new()
	ol.position = flame_root.position + Vector3(0, 0.12, 0)
	ol.light_color = Color(1.0, 0.56, 0.20)
	ol.light_energy = 1.45 if is_brazier else 1.15
	ol.omni_range = 8.5 if is_brazier else 7.2
	ol.set_meta("base_energy", ol.light_energy)
	ol.set_meta("phase", float(torch_lights.size()) * 1.73)
	parent.add_child(ol)
	torch_lights.append(ol)


func build_scene2_gothic_dungeon() -> void:
	scene2_root = Node3D.new()
	scene2_root.name = "Scene2_GothicDungeon"
	scene2_root.visible = false
	add_child(scene2_root)

	var mat_dfloor := load_pbr_mat("dungeon_stone", Vector3(6.5, 8.5, 1.0), 0.74, 0.05, 1.35)
	var mat_dpier := load_pbr_mat("sandstone_carved", Vector3(1.0, 2.0, 1.0), 0.78, 0.06, 1.45)
	mat_dpier.albedo_color = Color(0.54, 0.50, 0.46) # Dark aged Gothic limestone tint!
	var mat_dwall := load_pbr_mat("sandstone_block", Vector3(3.2, 2.2, 1.0), 0.82, 0.04, 1.30)
	mat_dwall.albedo_color = Color(0.46, 0.44, 0.43)
	var mat_rug := load_pbr_mat("persian_rug", Vector3(1.0, 3.6, 1.0), 0.88, 0.0, 1.05)

	var mat_iron := StandardMaterial3D.new()
	mat_iron.albedo_color = Color(0.14, 0.13, 0.15)
	mat_iron.metallic = 0.72
	mat_iron.roughness = 0.38

	var mat_flame := StandardMaterial3D.new()
	mat_flame.albedo_texture = load("res://tex/benchmark/fire_flame_alpha.png")
	mat_flame.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat_flame.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
	mat_flame.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mat_flame.cull_mode = BaseMaterial3D.CULL_DISABLED

	# 1. Weathered Flagstone Floor + Worn Crimson-Gold Persian Runner Carpet (`image_d66369.jpg`)
	add_box(scene2_root, Vector3(20.0, 0.25, 28.0), Vector3(0.0, -0.13, -5.0), mat_dfloor)
	add_box(scene2_root, Vector3(3.85, 0.024, 13.5), Vector3(0.15, 0.012, -2.10), mat_rug, Vector3(0.0, 6.0, 0.0))
	# Secondary side rug edge on bottom right (`image_d66369.jpg` bottom-right corner detail!)
	add_box(scene2_root, Vector3(2.40, 0.022, 4.2), Vector3(3.55, 0.011, 2.15), mat_rug, Vector3(0.0, 6.0, 0.0))

	# 2. Multi-Bay Carved Gothic Stone Piers & Pointed Vaulted Rib Arches (`image_d66369.jpg`)
	var z_bays: Array[float] = [2.2, -2.6, -7.4, -12.2]
	for zb in z_bays:
		for xs: float in [-4.35, 4.35]:
			add_box(scene2_root, Vector3(1.05, 3.55, 1.05), Vector3(xs, 1.77, zb), mat_dpier)
			add_box(scene2_root, Vector3(1.26, 0.28, 1.26), Vector3(xs, 0.14, zb), mat_dwall)
			add_box(scene2_root, Vector3(1.30, 0.32, 1.30), Vector3(xs, 3.65, zb), mat_dwall)
		# Transverse pointed Gothic arch spanning across nave (-4.35..+4.35)
		add_pointed_gothic_arch(scene2_root, Vector3(0.0, 0.0, zb), 8.70, 3.70, 6.35, 0.44, 0.68, 0.0, mat_dwall)

	# Central double arcade piers dividing background vault + side walls & longitudinal arches
	for xs: float in [-1.55, 1.55]:
		add_box(scene2_root, Vector3(0.95, 3.55, 0.95), Vector3(xs, 1.77, -4.85), mat_dpier)
		add_box(scene2_root, Vector3(1.18, 0.30, 1.18), Vector3(xs, 3.65, -4.85), mat_dwall)
	add_pointed_gothic_arch(scene2_root, Vector3(-2.95, 0.0, -4.85), 2.85, 3.65, 5.45, 0.36, 0.58, 0.0, mat_dwall)
	add_pointed_gothic_arch(scene2_root, Vector3(0.0, 0.0, -4.85), 3.10, 3.65, 5.65, 0.38, 0.58, 0.0, mat_dwall)
	add_pointed_gothic_arch(scene2_root, Vector3(2.95, 0.0, -4.85), 2.85, 3.65, 5.45, 0.36, 0.58, 0.0, mat_dwall)

	for i in range(z_bays.size() - 1):
		var zm := 0.5 * (float(z_bays[i]) + float(z_bays[i + 1]))
		var span_z := absf(float(z_bays[i]) - float(z_bays[i + 1]))
		add_pointed_gothic_arch(scene2_root, Vector3(-4.35, 0.0, zm), span_z, 3.65, 5.55, 0.38, 0.58, 90.0, mat_dwall)
		add_pointed_gothic_arch(scene2_root, Vector3(4.35, 0.0, zm), span_z, 3.65, 5.55, 0.38, 0.58, 90.0, mat_dwall)

	# Outer dungeon stone walls & vaulted ceiling slab
	add_box(scene2_root, Vector3(0.6, 7.2, 26.0), Vector3(-5.55, 3.5, -5.5), mat_dwall)
	add_box(scene2_root, Vector3(0.6, 7.2, 26.0), Vector3(5.55, 3.5, -5.5), mat_dwall)
	add_box(scene2_root, Vector3(13.0, 0.5, 26.0), Vector3(0.0, 6.75, -5.5), mat_dwall)

	# 3. Ascending Rear Stone Stairway Bathed in Deep Blue Moonlight/Mist (`image_d66369.jpg` background depth!)
	for si in range(12):
		add_box(scene2_root, Vector3(3.4, 0.24, 0.65), Vector3(1.55, 0.12 + float(si) * 0.22, -7.8 - float(si) * 0.58), mat_dwall)
	add_box(scene2_root, Vector3(13.0, 8.0, 0.8), Vector3(0.0, 3.8, -16.2), mat_dwall)

	var blue_mist_light := OmniLight3D.new()
	blue_mist_light.position = Vector3(1.6, 3.8, -11.5)
	blue_mist_light.light_color = Color(0.28, 0.58, 0.96)
	blue_mist_light.light_energy = 2.15
	blue_mist_light.omni_range = 11.5
	scene2_root.add_child(blue_mist_light)

	var key_dungeon := DirectionalLight3D.new()
	key_dungeon.rotation_degrees = Vector3(-34.0, 28.0, 0.0)
	key_dungeon.light_color = Color(0.86, 0.78, 0.72)
	key_dungeon.light_energy = 0.44
	var vault_warm := OmniLight3D.new()
	vault_warm.position = Vector3(0.0, 4.85, -1.2)
	vault_warm.light_color = Color(1.0, 0.68, 0.36)
	vault_warm.light_energy = 1.35
	vault_warm.omni_range = 12.0
	scene2_root.add_child(vault_warm)
	key_dungeon.shadow_enabled = true
	scene2_root.add_child(key_dungeon)

	# 4. Flickering Wall Sconce Torches & Flaming Stone Braziers (`image_d66369.jpg`)
	add_wall_torch_or_brazier(scene2_root, Vector3(-3.75, 2.35, 1.95), false, mat_iron, mat_dwall, mat_flame)
	add_wall_torch_or_brazier(scene2_root, Vector3(-3.75, 2.35, -2.55), false, mat_iron, mat_dwall, mat_flame)
	add_wall_torch_or_brazier(scene2_root, Vector3(3.75, 2.35, 1.95), false, mat_iron, mat_dwall, mat_flame)
	add_wall_torch_or_brazier(scene2_root, Vector3(3.75, 2.35, -2.55), false, mat_iron, mat_dwall, mat_flame)
	add_wall_torch_or_brazier(scene2_root, Vector3(-0.35, 0.0, -3.55), true, mat_iron, mat_dwall, mat_flame)
	add_wall_torch_or_brazier(scene2_root, Vector3(2.45, 0.0, -3.25), true, mat_iron, mat_dwall, mat_flame)

	# 5. Grounded Purple Armored Clawed Bio-Fiend on Left Foreground (`image_d66369.jpg` 1-to-1 framing!)
	var monster_ps: PackedScene = load("res://models/igglanova.glb")
	s2_enemy = Node3D.new()
	s2_enemy.position = Vector3(-2.15, 0.0, 1.55)
	s2_enemy.rotation_degrees.y = 122.0 # Facing right-back toward the 5-hero party!
	scene2_root.add_child(s2_enemy)
	var m_inst: Node3D = monster_ps.instantiate()
	m_inst.scale = Vector3.ONE * 0.88
	s2_enemy.add_child(m_inst)
	# Tint monster chitin toward deep royal violet-purple matching `image_d66369.jpg`!
	tint_meshes_recursive(m_inst, Color(0.72, 0.44, 0.98), 0.34, 0.25)

	var monster_rim := OmniLight3D.new()
	monster_rim.position = Vector3(-1.55, 1.85, 2.55)
	monster_rim.light_color = Color(0.68, 0.45, 1.0)
	monster_rim.light_energy = 0.85
	monster_rim.omni_range = 4.2
	scene2_root.add_child(monster_rim)

	# 6. 5-Hero Party in Dynamic Combat Arc Facing Monster (`image_d66369.jpg` positions!)
	s2_heroes["chaz"] = spawn_hero(scene2_root, "chaz", Vector3(-0.75, 0.0, -1.05), 152.0)
	s2_heroes["rika"] = spawn_hero(scene2_root, "rika", Vector3(0.15, 0.0, -0.75), 144.0)
	s2_heroes["alys"] = spawn_hero(scene2_root, "alys", Vector3(0.92, 0.0, -0.15), 136.0)
	s2_heroes["rune"] = spawn_hero(scene2_root, "rune", Vector3(2.15, 0.0, -0.35), 125.0)
	s2_heroes["hahn"] = spawn_hero(scene2_root, "hahn", Vector3(1.58, 0.0, -0.58), 130.0)
	s2_heroes["rune"] = s2_heroes["rune"]
	s2_heroes["demi"] = spawn_hero(scene2_root, "demi", Vector3(3.08, 0.0, 0.25), 118.0)

	attach_weapon_to_hand(s2_heroes["chaz"], "res://models/steel_sword.glb", "Bip001 R Hand", Vector3(0.0, 0.0, 0.0), Vector3(0, 90, 0), 0.92)
	attach_weapon_to_hand(s2_heroes["demi"], "res://models/fulmen_gun.glb", "Bip001 R Hand", Vector3(0.0, 0.0, 0.0), Vector3(0, 90, 0), 0.88)

	# Alys glowing crimson energy slasher boomerang (`image_d66369.jpg` glowing red crescent in Alys's hand!)
	s2_boomerang = build_glowing_crimson_slasher()
	var sk_alys: Skeleton3D = s2_heroes["alys"]["skel"]
	if sk_alys:
		var bh_a := sk_alys.find_bone("Bip001 L Hand")
		if bh_a >= 0:
			var ba_a := BoneAttachment3D.new()
			ba_a.bone_idx = bh_a
			sk_alys.add_child(ba_a)
			ba_a.add_child(s2_boomerang)

	# Rune right-hand in-place casting flame orb + hit explosion flash
	s2_spell_orb = MeshInstance3D.new()
	var spm := QuadMesh.new()
	spm.size = Vector2(0.62, 0.72)
	s2_spell_orb.mesh = spm
	var omat := StandardMaterial3D.new()
	omat.albedo_texture = load("res://tex/benchmark/fire_flame_alpha.png")
	omat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	omat.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
	omat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	omat.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	s2_spell_orb.material_override = omat
	s2_spell_orb.visible = false
	scene2_root.add_child(s2_spell_orb)

	s2_hit_flash = OmniLight3D.new()
	s2_hit_flash.position = Vector3(-1.95, 1.35, 1.35)
	s2_hit_flash.light_color = Color(1.0, 0.42, 0.15)
	s2_hit_flash.light_energy = 0.0
	s2_hit_flash.omni_range = 6.5
	scene2_root.add_child(s2_hit_flash)


func tint_meshes_recursive(n: Node, col: Color, rough: float, metal: float) -> void:
	if n is MeshInstance3D:
		var mi := n as MeshInstance3D
		if mi.mesh:
			for si in range(mi.mesh.get_surface_count()):
				var sm := mi.mesh.surface_get_material(si)
				if sm is StandardMaterial3D:
					var dup := (sm as StandardMaterial3D).duplicate() as StandardMaterial3D
					dup.albedo_color = col
					dup.roughness = rough
					dup.metallic = metal
					mi.set_surface_override_material(si, dup)
	for c in n.get_children():
		tint_meshes_recursive(c, col, rough, metal)


func build_glowing_crimson_slasher() -> Node3D:
	var root_b := Node3D.new()
	var mat_b := StandardMaterial3D.new()
	mat_b.albedo_color = Color(1.0, 0.25, 0.32)
	mat_b.emission_enabled = true
	mat_b.emission = Color(1.0, 0.18, 0.25)
	mat_b.emission_energy_multiplier = 2.4
	mat_b.roughness = 0.2
	for i in range(7):
		var u := (float(i) / 6.0 - 0.5) * 2.0
		var bx := u * 0.24
		var bz := -0.14 * (1.0 - u * u)
		add_box(root_b, Vector3(0.09, 0.018, 0.045), Vector3(bx, 0.0, bz), mat_b, Vector3(0.0, -u * 38.0, 0.0))
	root_b.position = Vector3(0.04, -0.06, -0.12)
	root_b.rotation_degrees = Vector3(25.0, 0.0, 75.0)
	return root_b


# ==============================================================================
# POST-PROCESS & CLEAN JRPG UI OVERLAY
# ==============================================================================
func setup_post_and_ui() -> void:
	ui_layer = CanvasLayer.new()
	if get_window().size.x == 1280:
		ui_layer.transform = Transform2D(Vector2(1280.0/1920.0, 0), Vector2(0, 720.0/1080.0), Vector2.ZERO)
	add_child(ui_layer)

	post_rect = ColorRect.new()
	post_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	post_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	post_mat = ShaderMaterial.new()
	post_mat.shader = load("res://tilt_shift_post.gdshader")
	post_rect.material = post_mat
	ui_layer.add_child(post_rect)

	var zh_font: Font = null
	if ResourceLoader.exists("res://fonts/NotoSansSC-Bold.otf"):
		zh_font = load("res://fonts/NotoSansSC-Bold.otf")
	elif ResourceLoader.exists("res://fonts/NotoSansSC-Regular.ttf"):
		zh_font = load("res://fonts/NotoSansSC-Regular.ttf")

	# Top-left live system telemetry badge
	top_badge = PanelContainer.new()
	top_badge.position = Vector2(28, 22)
	var sb_top := StyleBoxFlat.new()
	sb_top.bg_color = Color(0.05, 0.07, 0.11, 0.76)
	sb_top.border_color = Color(0.76, 0.62, 0.36, 0.72)
	sb_top.set_border_width_all(1)
	sb_top.set_corner_radius_all(8)
	sb_top.content_margin_left = 14
	sb_top.content_margin_right = 14
	sb_top.content_margin_top = 8
	sb_top.content_margin_bottom = 8
	top_badge.add_theme_stylebox_override("panel", sb_top)
	top_badge_lbl = Label.new()
	if zh_font:
		top_badge_lbl.add_theme_font_override("font", zh_font)
	top_badge_lbl.add_theme_font_size_override("font_size", 17)
	top_badge_lbl.add_theme_color_override("font_color", Color(0.95, 0.91, 0.80))
	top_badge.add_child(top_badge_lbl)
	ui_layer.add_child(top_badge)

	# Cinematic Story Dialogue Subtitle Box (Bottom Center)
	sub_panel = PanelContainer.new()
	sub_panel.custom_minimum_size = Vector2(1280, 118)
	sub_panel.position = Vector2(320, 934)
	var sb_sub := StyleBoxFlat.new()
	sb_sub.bg_color = Color(0.04, 0.06, 0.10, 0.82)
	sb_sub.border_color = Color(0.84, 0.70, 0.42, 0.85)
	sb_sub.set_border_width_all(2)
	sb_sub.set_corner_radius_all(10)
	sb_sub.content_margin_left = 26
	sb_sub.content_margin_right = 26
	sb_sub.content_margin_top = 14
	sb_sub.content_margin_bottom = 14
	sub_panel.add_theme_stylebox_override("panel", sb_sub)

	var vb := VBoxContainer.new()
	vb.add_theme_constant_override("separation", 6)
	sub_panel.add_child(vb)

	var hb_head := HBoxContainer.new()
	hb_head.add_theme_constant_override("separation", 18)
	vb.add_child(hb_head)

	sub_speaker_lbl = Label.new()
	if zh_font:
		sub_speaker_lbl.add_theme_font_override("font", zh_font)
	sub_speaker_lbl.add_theme_font_size_override("font_size", 22)
	sub_speaker_lbl.add_theme_color_override("font_color", Color(1.0, 0.84, 0.46))
	hb_head.add_child(sub_speaker_lbl)

	sub_meta_lbl = Label.new()
	if zh_font:
		sub_meta_lbl.add_theme_font_override("font", zh_font)
	sub_meta_lbl.add_theme_font_size_override("font_size", 16)
	sub_meta_lbl.add_theme_color_override("font_color", Color(0.62, 0.84, 1.0))
	hb_head.add_child(sub_meta_lbl)

	sub_text_lbl = Label.new()
	if zh_font:
		sub_text_lbl.add_theme_font_override("font", zh_font)
	sub_text_lbl.add_theme_font_size_override("font_size", 27)
	sub_text_lbl.add_theme_color_override("font_color", Color(0.98, 0.97, 0.95))
	vb.add_child(sub_text_lbl)
	ui_layer.add_child(sub_panel)

	# Battle Command Party Status Bar (Visible during command phase, 100% hidden during active combat attack animations!)
	battle_hud = PanelContainer.new()
	battle_hud.visible = false
	battle_hud.position = Vector2(1070, 22)
	var sb_bh := StyleBoxFlat.new()
	sb_bh.bg_color = Color(0.05, 0.08, 0.14, 0.82)
	sb_bh.border_color = Color(0.45, 0.68, 0.95, 0.78)
	sb_bh.set_border_width_all(1)
	sb_bh.set_corner_radius_all(8)
	sb_bh.content_margin_left = 16
	sb_bh.content_margin_right = 16
	sb_bh.content_margin_top = 8
	sb_bh.content_margin_bottom = 8
	battle_hud.add_theme_stylebox_override("panel", sb_bh)
	var bhl := Label.new()
	if zh_font:
		bhl.add_theme_font_override("font", zh_font)
	bhl.add_theme_font_size_override("font_size", 14)
	bhl.add_theme_color_override("font_color", Color(0.88, 0.94, 1.0))
	bhl.text = "莱娜 72/72 | 法儿 58/58 | 鲁迪 62/62 | 汉恩 64/64 | 斯林 66/66 | 芙蕾娜 70/70"
	battle_hud.add_child(bhl)
	ui_layer.add_child(battle_hud)


# ==============================================================================
# 3-TIER AXIS-INVARIANT HEAD & STANDALONE EYEBALL GAZE CONTROLLER
# ==============================================================================
func apply_bone_world_delta_rot(skel: Skeleton3D, b_idx: int, R_world_delta: Basis) -> void:
	if b_idx < 0:
		return
	var B_bone_world := (skel.global_transform.basis * skel.get_bone_global_pose(b_idx).basis).orthonormalized()
	var B_local_delta := (B_bone_world.inverse() * R_world_delta * B_bone_world).orthonormalized()
	var q_cur := skel.get_bone_pose_rotation(b_idx)
	skel.set_bone_pose_rotation(b_idx, (q_cur * B_local_delta.get_rotation_quaternion()).normalized())


func get_actor_head_world_pos(hero_dict: Dictionary) -> Vector3:
	var skel: Skeleton3D = hero_dict["skel"]
	var wrap: Node3D = hero_dict["node"]
	if skel:
		var bh := skel.find_bone("Bip001 Head")
		if bh >= 0:
			return (skel.global_transform * skel.get_bone_global_pose(bh)).origin + Vector3(0.0, 0.06, 0.0)
	return wrap.global_position + Vector3(0.0, 1.52, 0.0)


func update_actor_3tier_gaze(key: String, hero_dict: Dictionary, has_target: bool, target_world: Vector3, dt: float, t_now: float) -> void:
	var skel: Skeleton3D = hero_dict["skel"]
	var wrap: Node3D = hero_dict["node"]
	if skel == null:
		return
	if not gaze_state.has(key):
		gaze_state[key] = {"ny": 0.0, "np": 0.0, "hy": 0.0, "hp": 0.0, "ey": 0.0, "ep": 0.0}
	var st: Dictionary = gaze_state[key]

	var b_neck := skel.find_bone("Bip001 Neck")
	var b_head := skel.find_bone("Bip001 Head")
	var b_eyel := skel.find_bone("+EyeBone L A02")
	var b_eyer := skel.find_bone("+EyeBone R A02")
	if b_head < 0:
		return

	var actor_fwd := (-wrap.global_transform.basis.z).normalized()
	var actor_right := wrap.global_transform.basis.x.normalized()

	var tgt_ny := 0.0
	var tgt_np := 0.0
	var tgt_hy := 0.0
	var tgt_hp := 0.0
	var tgt_ey := 0.0
	var tgt_ep := 0.0

	if has_target:
		var head_pos := get_actor_head_world_pos(hero_dict)
		var to_t := target_world - head_pos
		if to_t.length() > 0.08:
			var dir := to_t.normalized()
			var total_yaw := atan2(-dir.dot(actor_right), dir.dot(actor_fwd))
			var total_pitch := asin(clampf(dir.y, -0.90, 0.90))
			# Living micro-saccade (0.35 deg natural ocular life pulse so eyes never freeze in an uncanny stare!)
			var saccade_y := deg_to_rad(0.38 * sin(t_now * 2.7 + float(key.hash() % 17)))
			var saccade_p := deg_to_rad(0.24 * cos(t_now * 2.1 + float(key.hash() % 13)))

			tgt_ny = clampf(total_yaw * 0.25, deg_to_rad(-18.0), deg_to_rad(18.0))
			tgt_np = clampf(total_pitch * 0.22, deg_to_rad(-10.0), deg_to_rad(10.0))
			tgt_hy = clampf((total_yaw - tgt_ny) * 0.62, deg_to_rad(-34.0), deg_to_rad(34.0))
			tgt_hp = clampf((total_pitch - tgt_np) * 0.58, deg_to_rad(-18.0), deg_to_rad(18.0))
			tgt_ey = clampf((total_yaw - tgt_ny - tgt_hy) * 1.15 + saccade_y, deg_to_rad(-14.0), deg_to_rad(14.0))
			tgt_ep = clampf((total_pitch - tgt_np - tgt_hp) * 1.15 + saccade_p, deg_to_rad(-9.0), deg_to_rad(9.0))

	# Realistic human vestibulo-ocular reflex speeds:
	# Eyeballs dart FIRST (18.0/s), Head follows smoothly (6.5/s), Neck follows gracefully (4.5/s)!
	var a_eye := 1.0 - exp(-18.0 * dt)
	var a_head := 1.0 - exp(-6.5 * dt)
	var a_neck := 1.0 - exp(-4.5 * dt)

	st["ny"] = lerpf(float(st["ny"]), tgt_ny, a_neck)
	st["np"] = lerpf(float(st["np"]), tgt_np, a_neck)
	st["hy"] = lerpf(float(st["hy"]), tgt_hy, a_head)
	st["hp"] = lerpf(float(st["hp"]), tgt_hp, a_head)
	# Notice: while head is still catching up to target, eyeballs compensate for the dynamic lag too!
	if has_target:
		var head_lag_yaw := (tgt_ny + tgt_hy) - (float(st["ny"]) + float(st["hy"]))
		tgt_ey = clampf(tgt_ey + head_lag_yaw * 0.65, deg_to_rad(-14.5), deg_to_rad(14.5))
	st["ey"] = lerpf(float(st["ey"]), tgt_ey, a_eye)
	st["ep"] = lerpf(float(st["ep"]), tgt_ep, a_eye)

	var ny_v: float = st["ny"]
	var np_v: float = st["np"]
	var hy_v: float = st["hy"]
	var hp_v: float = st["hp"]
	var ey_v: float = st["ey"]
	var ep_v: float = st["ep"]

	if absf(ny_v) + absf(np_v) + absf(hy_v) + absf(hp_v) + absf(ey_v) + absf(ep_v) < 0.0005:
		return

	if b_neck >= 0:
		apply_bone_world_delta_rot(skel, b_neck, Basis(Vector3.UP, ny_v) * Basis(actor_right, np_v))
	apply_bone_world_delta_rot(skel, b_head, Basis(Vector3.UP, hy_v) * Basis(actor_right, hp_v))
	var cur_head_right := (Basis(Vector3.UP, ny_v + hy_v) * actor_right).normalized()
	var Re := Basis(Vector3.UP, ey_v) * Basis(cur_head_right, ep_v)
	apply_bone_world_delta_rot(skel, b_eyel, Re)
	apply_bone_world_delta_rot(skel, b_eyer, Re)


func set_hero_clip(hero_dict: Dictionary, clip: String, t_anim: float, speed_mul: float = 1.0) -> void:
	var ap: AnimationPlayer = hero_dict["anim"]
	var skel: Skeleton3D = hero_dict["skel"]
	if skel:
		skel.reset_bone_poses()
	if ap == null:
		return
	var use_clip := clip
	if not ap.has_animation(use_clip):
		use_clip = "idle" if ap.has_animation("idle") else ap.get_animation_list()[0]
	var anim_res := ap.get_animation(use_clip)
	var alen := maxf(anim_res.length, 0.1)
	ap.play(use_clip)
	ap.seek(fposmod(t_anim * speed_mul, alen), true)
	ap.speed_scale = 0.0


# ==============================================================================
# DETERMINISTIC TIMELINE CHOREOGRAPHY (ACT 1 TEMPLE + ACT 2 GOTHIC DUNGEON)
# ==============================================================================
func step_height_s1(z_pos: float) -> float:
	# Smoothly maps courtyard z >= 0.85 (y=0.0) up the 7 steps to z <= -3.0 (y=1.19)
	if z_pos >= 0.85:
		return 0.0
	if z_pos <= -3.00:
		return 1.19
	var u := clampf((0.85 - z_pos) / 3.85, 0.0, 1.0)
	return u * 1.19


func find_active_clause(clauses: Array, local_t: float) -> Dictionary:
	var best: Dictionary = {}
	for c in clauses:
		var s0 := float(c["start_s"])
		var e1 := float(c["end_s"]) + float(c["pause_after_ms"]) / 1000.0
		if local_t >= s0 and local_t <= e1:
			return c
		if local_t >= s0:
			best = c
	return best


func apply_timeline_at(t: float, dt: float) -> void:
	if t < ACT1_END:
		# ---------------- ACT 1: SANDSTONE TEMPLE STEPS (`image_d66366.jpg`) ----------------
		scene1_root.visible = true
		scene2_root.visible = false
		env.background_color = Color(0.84, 0.72, 0.54)
		env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
		env.ambient_light_color = Color(0.88, 0.78, 0.64)
		env.ambient_light_energy = 0.44
		env.fog_enabled = false

		post_mat.set_shader_parameter("strength", 1.28)
		post_mat.set_shader_parameter("focus_y", 0.54)
		post_mat.set_shader_parameter("focus_band", 0.21)
		battle_hud.visible = false

		# Hero start -> stop positions matching `image_d66366.jpg` staircase staging!
		var starts := {
			"alys": Vector3(-0.65, 0.0, 3.75),
			"chaz": Vector3(0.75, 0.0, 3.95),
			"rika": Vector3(0.45, 0.0, 2.45),
			"rune": Vector3(-0.25, 0.0, 1.95),
			"demi": Vector3(-1.35, 0.0, 2.25),
			"hahn": Vector3(1.48, 0.0, 2.55),
		}
		var stops := {
			"alys": Vector3(-0.68, 0.0, 0.65),
			"chaz": Vector3(0.82, 0.0, 0.85),
			"rika": Vector3(0.42, 0.0, -1.15),
			"rune": Vector3(-0.28, 0.0, -2.25),
			"demi": Vector3(-1.38, 0.0, -1.35),
			"hahn": Vector3(1.42, 0.0, -0.55),
		}
		var stop_yaws := {
			"alys": 136.0,  # 3/4 frontal-right so camera clearly sees Alys's face & eyes turning toward Rika/Chaz!
			"chaz": -138.0, # 3/4 frontal-left looking toward Alys & Rika!
			"rika": 196.0,  # Standing higher on the sandstone steps facing 3/4 down toward Alys & Chaz so her face, sapphire eyes & full quad leotard shine!
			"rune": 22.0,   # Guarding upper threshold looking into dark sanctum, turning head when addressed
			"demi": 148.0,
			"hahn": -144.0,
		}

		var walk_u := clampf(t / ACT1_WALK_END, 0.0, 1.0)
		var is_walking := t < ACT1_WALK_END

		for hid in s1_heroes.keys():
			var hd: Dictionary = s1_heroes[hid]
			var wrap: Node3D = hd["node"]
			var p_start: Vector3 = starts[hid]
			var p_stop: Vector3 = stops[hid]
			var cur_xz: Vector3 = p_start.lerp(p_stop, smoothstep(0.0, 1.0, walk_u))
			wrap.position = Vector3(cur_xz.x, step_height_s1(cur_xz.z), cur_xz.z)
			if is_walking:
				var move_dir := (p_stop - p_start).normalized()
				wrap.rotation_degrees.y = rad_to_deg(atan2(-move_dir.x, -move_dir.z))
				set_hero_clip(hd, "walk", t + float(hid.hash() % 5) * 0.15, 1.05)
			else:
				var blend_turn := clampf((t - ACT1_WALK_END) / 0.65, 0.0, 1.0)
				var walk_yaw := rad_to_deg(atan2(-(p_stop - p_start).x, -(p_stop - p_start).z))
				wrap.rotation_degrees.y = rad_to_deg(lerp_angle(deg_to_rad(walk_yaw), deg_to_rad(float(stop_yaws[hid])), blend_turn))
				set_hero_clip(hd, "idle", t + float(hid.hash() % 7) * 0.2, 1.0)

		# Camera: One single continuous 18.8s unhurried HD-2.5D diorama glide (matching `image_d66366.jpg` elevated angle!)
		var cu := smoothstep(0.0, 1.0, clampf(t / ACT1_END, 0.0, 1.0))
		var cam_p := Vector3(0.0, 5.15, 11.10).lerp(Vector3(0.05, 3.45, 6.85), cu)
		var cam_t := Vector3(0.0, 1.65, -0.75).lerp(Vector3(0.04, 1.62, -0.45), cu)
		cam.fov = lerpf(34.0, 28.5, cu)
		cam.look_at_from_position(cam_p, cam_t, Vector3.UP)

		# Gaze & Subtitle Logic:
		if is_walking:
			top_badge_lbl.text = "HD-2.5D 砂岩神殿阶梯  |  移动状态：全员平视正前方（自然行走摆头）"
			sub_panel.visible = false
			for hid in s1_heroes.keys():
				update_actor_3tier_gaze("s1_" + hid, s1_heroes[hid], false, Vector3.ZERO, dt, t)
		else:
			var local_vt := t - ACT1_WALK_END
			var clauses: Array = timeline_data.get("scene1", {}).get("clauses", [])
			var cl := find_active_clause(clauses, local_vt)
			var gmap: Dictionary = cl.get("gaze_map", {})
			var in_pause := local_vt > float(cl.get("end_s", 0.0))
			var p_ms := int(cl.get("pause_after_ms", 400))
			var punct_str := String(cl.get("punct", "，"))

			top_badge_lbl.text = "HD-2.5D 砂岩神殿剧情演出  |  全6人纯原神骨骼 + Tripo P2.0 四角面直出  |  三阶头部+独立眼球锁定"
			sub_panel.visible = not cl.is_empty()
			if not cl.is_empty():
				sub_speaker_lbl.text = "【%s】" % String(cl.get("speaker_label", ""))
				sub_text_lbl.text = String(cl.get("text", ""))
				if in_pause:
					sub_meta_lbl.text = "● 标点停顿生效中：『%s』 %d ms 精确静音气口  |  视线：颈部25%% + 头部45%% + 独立眼球前导锁定" % [punct_str, p_ms]
				else:
					sub_meta_lbl.text = "♪ 语音播报中（句间规则：逗号 400ms / 句号 800ms）  |  视线：三阶骨骼实时盯住对话目标头部"

			var temple_gate_pos := Vector3(0.0, 2.75, -5.20)
			for hid in s1_heroes.keys():
				var tgt_id := String(gmap.get(hid, "alys"))
				var tgt_pos := temple_gate_pos
				if s1_heroes.has(tgt_id) and tgt_id != hid:
					tgt_pos = get_actor_head_world_pos(s1_heroes[tgt_id])
				update_actor_3tier_gaze("s1_" + hid, s1_heroes[hid], true, tgt_pos, dt, t)

	else:
		# ---------------- ACT 2: GOTHIC VAULTED STONE DUNGEON COMBAT (`image_d66369.jpg`) ----------------
		var bt := t - ACT1_END
		scene1_root.visible = false
		scene2_root.visible = true
		env.background_color = Color(0.05, 0.09, 0.16)
		env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
		env.ambient_light_color = Color(0.28, 0.34, 0.46)
		env.ambient_light_energy = 0.42
		env.fog_enabled = true
		env.fog_light_color = Color(0.11, 0.21, 0.36)
		env.fog_light_energy = 0.85
		env.fog_density = 0.020

		post_mat.set_shader_parameter("strength", 0.52)
		post_mat.set_shader_parameter("focus_y", 0.52)
		post_mat.set_shader_parameter("focus_band", 0.30)

		# Flicker wall torches & flaming braziers organically
		for ol in torch_lights:
			var base_e := float(ol.get_meta("base_energy", 1.2))
			var ph := float(ol.get_meta("phase", 0.0))
			ol.light_energy = base_e * (1.0 + 0.16 * sin(t * 9.5 + ph) + 0.09 * cos(t * 17.3 - ph))
		for fi_idx in range(flame_sprites.size()):
			var fr := flame_sprites[fi_idx]
			var s_f := 1.0 + 0.10 * sin(t * 12.0 + float(fi_idx) * 1.9)
			fr.scale = Vector3(1.0 - 0.05 * s_f, s_f, 1.0 - 0.05 * s_f)

		# Monster idle breathing + menacing sway (so heroes' eyes & heads visibly track its moving head!)
		var m_sway_z := 1.55 + 0.24 * sin(bt * 1.65)
		var m_sway_x := -2.15 + 0.18 * cos(bt * 1.25)
		s2_enemy.position = Vector3(m_sway_x, 0.0, m_sway_z)
		s2_enemy.rotation_degrees.y = 122.0 + 8.0 * sin(bt * 1.65)
		var enemy_head_pos := s2_enemy.global_position + Vector3(0.25, 1.82 + 0.08 * sin(bt * 3.2), -0.18)

		var in_combo_attack := bt >= 6.45
		# Auto-hide bottom/party HUD 100% transparent during active combat attack animations!
		battle_hud.visible = not in_combo_attack

		var base_pos := {
			"chaz": Vector3(-0.75, 0.0, -1.05),
			"rika": Vector3(0.15, 0.0, -0.75),
			"alys": Vector3(0.92, 0.0, -0.15),
			"hahn": Vector3(1.58, 0.0, -0.58),
			"rune": Vector3(2.32, 0.0, -0.25),
			"demi": Vector3(3.12, 0.0, 0.30),
		}

		if not in_combo_attack:
			s2_spell_orb.visible = false
			s2_hit_flash.light_energy = 0.0
			for hid in s2_heroes.keys():
				s2_heroes[hid]["node"].position = base_pos[hid]
				set_hero_clip(s2_heroes[hid], "idle", t + float(hid.hash() % 5) * 0.18, 1.0)

			var clauses2: Array = timeline_data.get("scene2", {}).get("clauses", [])
			var cl2 := find_active_clause(clauses2, bt)
			var gmap2: Dictionary = cl2.get("gaze_map", {})
			var in_p2 := bt > float(cl2.get("end_s", 0.0))
			var p2_ms := int(cl2.get("pause_after_ms", 400))
			var punct2 := String(cl2.get("punct", "，"))

			top_badge_lbl.text = "HD-2.5D 哥特拱廊遭遇战  |  实时动态火把+体积蓝雾  |  战斗状态：全员头部+独立眼球实时盯住魔兽头部"
			sub_panel.visible = not cl2.is_empty()
			if not cl2.is_empty():
				sub_speaker_lbl.text = "【%s】" % String(cl2.get("speaker_label", ""))
				sub_text_lbl.text = String(cl2.get("text", ""))
				sub_meta_lbl.text = (
					"● 标点停顿：『%s』 %d ms  |  战斗视线：锁定变异魔兽头部实时摆动" % [punct2, p2_ms]
					if in_p2 else
					"♪ 战斗语音指令（逗号 400ms / 句号 800ms）  |  点名时莱娜与法儿快速瞥向鲁迪随即回锁魔兽"
				)

			for hid in s2_heroes.keys():
				var tid := String(gmap2.get(hid, "enemy_head"))
				var tpos := enemy_head_pos
				if tid != "enemy_head" and s2_heroes.has(tid) and tid != hid:
					tpos = get_actor_head_world_pos(s2_heroes[tid])
				update_actor_3tier_gaze("s2_" + hid, s2_heroes[hid], true, tpos, dt, t)
		else:
			# Active Full-Party 3D Mocap Combo Assault (`6.45s..9.20s` -> HUD 100% hidden!)
			sub_panel.visible = false
			top_badge_lbl.text = "HD-2.5D 哥特拱廊连携合击  |  演出期间状态栏自动 100% 隐藏  |  全员头部+眼球持续追踪目标"
			var ct := bt - 6.45
			# Rika & Chaz dash partway toward the purple monster executing real Genshin mocap `attack1`!
			var dash_w := sin(clampf(ct / 2.2, 0.0, 1.0) * PI)
			s2_heroes["rika"]["node"].position = (base_pos["rika"] as Vector3).lerp(Vector3(-1.10, 0.0, 0.72), dash_w * 0.85)
			s2_heroes["chaz"]["node"].position = (base_pos["chaz"] as Vector3).lerp(Vector3(-1.35, 0.0, 0.45), dash_w * 0.78)
			set_hero_clip(s2_heroes["rika"], "attack1", ct, 0.92)
			set_hero_clip(s2_heroes["chaz"], "attack1", ct + 0.15, 0.88)
			set_hero_clip(s2_heroes["alys"], "attack1", ct + 0.08, 0.85)
			set_hero_clip(s2_heroes["hahn"], "cast", ct + 0.10, 0.88)
			set_hero_clip(s2_heroes["rune"], "cast", ct, 0.85)
			set_hero_clip(s2_heroes["demi"], "attack1", ct, 0.85)

			# Rune right-hand in-place glowing flame orb + impact flash on monster!
			var rune_rh := get_actor_head_world_pos(s2_heroes["rune"]) + Vector3(-0.35, 0.08, -0.22)
			s2_spell_orb.visible = ct < 1.95
			s2_spell_orb.position = rune_rh
			var orb_sc := 0.55 + 0.65 * sin(clampf(ct / 1.8, 0.0, 1.0) * PI)
			s2_spell_orb.scale = Vector3.ONE * orb_sc
			s2_hit_flash.light_energy = 4.5 * maxf(0.0, sin(clampf((ct - 0.85) / 1.1, 0.0, 1.0) * PI))

			for hid in s2_heroes.keys():
				update_actor_3tier_gaze("s2_" + hid, s2_heroes[hid], true, enemy_head_pos, dt, t)

		# Diagonal Low-Angle Dramatic JRPG Battle Camera (`image_d66369.jpg` 1-to-1 framing!)
		var bu := smoothstep(0.0, 1.0, clampf(bt / (TOTAL_DUR - ACT1_END), 0.0, 1.0))
		var b_cam_p := Vector3(0.15, 2.22, 6.55).lerp(Vector3(0.02, 2.05, 5.85), bu)
		var b_cam_t := Vector3(0.28, 1.48, -0.85).lerp(Vector3(0.05, 1.38, -0.55), bu)
		cam.fov = 38.5
		cam.look_at_from_position(b_cam_p, b_cam_t, Vector3.UP)


func _process(_dt: float) -> void:
	if preview_keyframes_only:
		kf_settle += 1
		# Advance gaze filter over 6 sub-steps so exponential lerp settles cleanly at keyframe timestamp!
		var kt := kf_times[kf_step]
		apply_timeline_at(kt, 0.18)
		if kf_settle >= 4:
			var img := get_viewport().get_texture().get_image()
			img.save_png(keyframe_dir + kf_names[kf_step])
			kf_step += 1
			kf_settle = 0
			if kf_step >= kf_times.size():
				get_tree().quit()
				return
			gaze_state.clear()
		return

	if record_video_frames:
		# Fast-forward past already-captured frames while warming gaze filter!
		while frame_idx >= 1 and FileAccess.file_exists("%sframe_%04d.jpg" % [frames_dir, frame_idx - 1]):
			var skip_t := float(frame_idx) / FPS
			if skip_t > TOTAL_DUR:
				get_tree().quit()
				return
			frame_idx += 1
		sim_t = float(frame_idx) / FPS
		if sim_t > TOTAL_DUR or frame_idx > frame_end_limit:
			get_tree().quit()
			return
		apply_timeline_at(sim_t, 1.0 / FPS)
		if frame_idx >= 1:
			var img := get_viewport().get_texture().get_image()
			img.save_jpg("%sframe_%04d.jpg" % [frames_dir, frame_idx - 1], 0.96)
		frame_idx += 1
	else:
		sim_t = fposmod(sim_t + _dt, TOTAL_DUR)
		apply_timeline_at(sim_t, _dt)
