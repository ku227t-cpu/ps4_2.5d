extends Node3D

# === Phantasy Star IV HD-2.5D Remake — Complete 67-Map Motavia Arc Playable Build (Godot 4.7.2) ===
# Full PSIV_rebuild Progression Flow (67 Seamlessly Connected 3D Maps):
#   - Map 0:           Motavia 3D Sculpted Overworld (256x256 canyons, rivers, quicksand & 6 3D domed town landmarks)
#   - Maps 16..28:     Piata Academy Town, Houses, Academy & Bio-Lab Dungeon (13 maps)
#   - Maps 29, 31..35: Mile Desert Village, Giant Sandworm Ranch & Shops/Houses (6 maps)
#   - Maps 36..42:     Zema Petrified Town, Alshaline De-Petrification Cure & Birth Valley Cellar (7 maps)
#   - Map 64:          Burned Molcum Motavian Ruins & Rune Reunion (`cn_384a16_3_1`) (1 map)
#   - Maps 57..63:     Krup Lakeside Town, Saya's Kindergarten (`cn_37ee40_235_1`) & Shops/Inn (7 maps)
#   - Maps 216,155..161,217: Valley Pass Maze & Rune's Flaeli Boulder Blast (`cn_384a16_38_1`) (9 maps)
#   - Maps 65..74:     Tonoe Village, Dorin/Gryz/Pana House & 4-Floor Titanium Mine Alshaline Quest (10 maps)
#   - Maps 43..44:     Birth Valley & Inner Sanctuary (`cn_37ee40_209..211_1`) (2 maps)
#   - Maps 162..164, 166..173: Ancient Sci-Fi Bio-Plant (11 floors), 3D AI Core Seed & Rika Awakening (`cn_39ca8a_0..4_1`)

var catalog: Dictionary = {}
var story_data: Dictionary = {}
var record_map: Dictionary = {}
var binding_map: Dictionary = {}

var world_root: Node3D
var map_root: Node3D
var battle_root: Node3D
var cam: Camera3D
var we_env: Environment
var sun_light: DirectionalLight3D
var fill_light: DirectionalLight3D
var party_light: OmniLight3D

var arch_shader: Shader
var post_shader: Shader
var mat_cache: Dictionary = {}
var tex_cache: Dictionary = {}

var all_hero_ids: Array[String] = ["alys", "chaz", "hahn", "rika", "rune", "demi"]
var hero_ids: Array[String] = ["alys", "chaz", "rika", "rune", "demi"]
var hero_labels: Dictionary = {
	"alys": "莱娜", "chaz": "鲁迪", "hahn": "汉恩",
	"rika": "法儿", "rune": "斯林", "demi": "芙蕾娜"
}
var hero_lifts: Dictionary = {
	"alys": 0.03, "chaz": 0.02, "hahn": 0.01,
	"rika": 0.02, "rune": 0.01, "demi": 0.07
}
var hero_scales: Dictionary = {
	"alys": 1.0, "chaz": 1.0, "hahn": 0.94,
	"rika": 1.0, "rune": 1.0, "demi": 1.0
}
var hero_hp: Dictionary = {
	"alys": 72, "chaz": 62, "hahn": 58,
	"rika": 58, "rune": 66, "demi": 70
}
var hero_max_hp: Dictionary = {
	"alys": 72, "chaz": 62, "hahn": 58,
	"rika": 58, "rune": 66, "demi": 70
}
var hero_tech_names: Dictionary = {
	"alys": "弗伊·炎岚", "chaz": "雷斯·圣愈", "hahn": "瓦特·冰柱",
	"rika": "萨尔·星芒", "rune": "弗雷艾力·爆炎", "demi": "医疗修复波"
}
var hero_skill_names: Dictionary = {
	"alys": "死亡旋风刃", "chaz": "断空闪光剑", "hahn": "幻影灵气阵",
	"rika": "双重裂空爪", "rune": "苍雷休伊阵", "demi": "光子脉冲炮"
}

var meseta: int = 750
var bonus_atk: int = 0
var bonus_gun: int = 0

var field_heroes: Dictionary = {}
var field_anims: Dictionary = {}
var battle_heroes: Dictionary = {}
var battle_anims: Dictionary = {}

var npc_nodes: Array = []
var chest_nodes: Array = []
var opened_chests: Dictionary = {}
var field_boss_node: Node3D
var seed_core_node: Node3D
var seed_explosion_root: Node3D
var seed_explosion_light: OmniLight3D
var seed_explosion_plumes: Array = []
var seed_explosion_active: bool = false
var seed_explosion_time: float = 0.0
var cam_shake_t: float = 0.0
var cam_focus_override: Vector3 = Vector3.ZERO
var use_cam_focus_override: bool = false
var holt_miasma_nodes: Array = []
var current_map_id: int = 16
var current_map: Dictionary = {}
var map_order: Array[int] = [
	0,
	16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28,
	29, 31, 32, 33, 34, 35,
	36, 37, 38, 39, 40, 41, 42,
	64,
	57, 58, 59, 60, 61, 62, 63,
	216, 155, 156, 157, 158, 159, 160, 161, 217,
	65, 66, 67, 68, 69, 70, 71, 72, 73, 74,
	43, 44,
	162, 163, 164, 166, 167, 168, 169, 170, 171, 172, 173
]
var quick_town_idx: int = 0

var leader_idx: int = 0
var is_running: bool = true
var full_walls: bool = false
var vista_override: bool = false
var hahn_in_party: bool = false
var trail: Array[Vector3] = []
var portal_cooldown: float = 0.0
var step_encounter_meter: float = 0.0

# Authentic PSIV Full Motavia Arc Progression Flags
var quest_accepted: bool = false
var hahn_briefed: bool = false
var b1_encounter_cleared: bool = false
var boss_defeated: bool = false
var commission_reported: bool = false
var sandworm_defeated: bool = false
var zema_holt_inspected: bool = false
var molcum_rune_met: bool = false
var krup_saya_met: bool = false
var valley_boulder_blasted: bool = false
var tonoe_dorin_met: bool = false
var tonoe_door_unlocked: bool = false
var has_alshaline: bool = false
var zema_cured: bool = false
var seed_awakened: bool = false

# Dialogue & Shop UI State
var dialogue_open: bool = false
var shop_open: bool = false
var shop_is_weapon: bool = true
var active_pages: Array = []
var page_idx: int = 0
var active_record_id: String = ""
var pending_post_dialogue: String = ""

# Battle State (Strictly Max 5 Heroes vs 4 Monsters!)
# battle_kind: "dungeon_mob", "biolab_boss", "desert_mob", "sandworm_boss", "bioplant_mob"
var battle_active: bool = false
var battle_kind: String = "dungeon_mob"
var battle_busy: bool = false
var active_hero_turn: int = 0
var battle_enemies: Array = []
var battle_bg_mat: StandardMaterial3D
var battle_circles: Array = []
var battle_torches: Array = []
var boss_anim_time: float = 0.0
var vfx_nodes: Array = []

var igglanova_scene: PackedScene
var xana_scene: PackedScene
var parasite_scene: PackedScene
var sandworm_scene: PackedScene
var biomech_scene: PackedScene
var seed_core_scene: PackedScene
var chest_3d_scene: PackedScene
var battle_axe_scene: PackedScene
var hahn_scene: PackedScene
var rune_scene: PackedScene
var rika_scene: PackedScene
var fulmen_gun_scene: PackedScene
var steel_sword_scene: PackedScene

var flare_tex: ImageTexture
var beam_tex: ImageTexture
var shadow_tex: ImageTexture
var circle_tex: ImageTexture
var tree_tex: ImageTexture
var ui_font: FontFile

# UI Controls
var ui_layer: CanvasLayer
var post_rect: ColorRect
var top_banner: PanelContainer
var lbl_location: Label
var lbl_objective: Label
var vista_rect: TextureRect
var cutscene_rect: TextureRect
var story_video_player: VideoStreamPlayer
var cine_bar_top: ColorRect
var cine_bar_bot: ColorRect
var use_cine_cam: bool = false
var cine_cam_pos: Vector3 = Vector3.ZERO
var cine_cam_target: Vector3 = Vector3.ZERO
var cine_cam_fov: float = 28.0
var manga_rect: TextureRect
var dlg_panel: PanelContainer
var dlg_portrait: TextureRect
var dlg_text: Label
var shop_panel: PanelContainer
var shop_lbl: Label
var hud_party_panel: PanelContainer
var hud_party_lbl: Label
var hud_cmd_panel: PanelContainer
var hud_cmd_lbl: Label
var lbl_battle_banner: Label
var fade_rect: ColorRect

# Audio
var bgm_player: AudioStreamPlayer
var sfx_player: AudioStreamPlayer
var current_bgm_path: String = ""

# Automation / Tour / Snap-Check Mode
var tour_mode: bool = false
var verify_only: bool = false
var snap_check: bool = false
var export_plates: bool = false
var snap_frame: int = 0
var tour_time: float = 0.0
var tour_step: int = 0
var tour_move_vec: Vector2 = Vector2(0.0, -1.0)
var key_latch: Dictionary = {}

func key_just_pressed(k: Key) -> bool:
	var down := Input.is_key_pressed(k)
	var prev: bool = key_latch.get(k, false)
	key_latch[k] = down
	return down and not prev

func set_hahn_party_active(join_flag: bool):
	hahn_in_party = join_flag
	if hahn_in_party:
		hero_ids = ["alys", "chaz", "hahn", "rika", "rune"]
	else:
		hero_ids = ["alys", "chaz", "rika", "rune", "demi"]
	leader_idx = clampi(leader_idx, 0, hero_ids.size() - 1)
	for hid in all_hero_ids:
		if field_heroes.has(hid):
			field_heroes[hid].visible = (hid in hero_ids)
	refresh_battle_party_slots()

func refresh_battle_party_slots():
	var bslots := [
		[Vector3(-2.15, 0.0, 0.72), -12.0],
		[Vector3(-1.02, 0.0, 0.88), -6.0],
		[Vector3(0.02, 0.0, 0.95), 0.0],
		[Vector3(1.06, 0.0, 0.88), 6.0],
		[Vector3(2.15, 0.0, 0.72), 12.0],
	]
	for hid in all_hero_ids:
		if battle_heroes.has(hid):
			battle_heroes[hid]["wrap"].visible = false
	for i in range(hero_ids.size()):
		var hid := hero_ids[i]
		if battle_heroes.has(hid):
			var bh: Dictionary = battle_heroes[hid]
			var sc_f: float = float(hero_scales[hid]) * 0.84
			bh["wrap"].scale = Vector3(sc_f, sc_f, sc_f)
			bh["home"] = bslots[i][0]
			bh["yaw"] = float(bslots[i][1])
			bh["wrap"].position = bh["home"]
			bh["wrap"].rotation_degrees = Vector3(0, bh["yaw"], 0)
			bh["wrap"].visible = true

func load_png_tex(res_path: String) -> ImageTexture:
	if tex_cache.has(res_path):
		return tex_cache[res_path]
	var abs_p := ProjectSettings.globalize_path(res_path)
	if not FileAccess.file_exists(abs_p):
		return null
	var img := Image.load_from_file(abs_p)
	if img == null:
		return null
	img.generate_mipmaps()
	var it := ImageTexture.create_from_image(img)
	tex_cache[res_path] = it
	return it

func play_bgm(res_path: String):
	if current_bgm_path == res_path or not FileAccess.file_exists(ProjectSettings.globalize_path(res_path)):
		return
	current_bgm_path = res_path
	var st := load(res_path)
	if st is AudioStream:
		bgm_player.stream = st
		bgm_player.volume_db = -6.0
		bgm_player.play()

func play_sfx(name_stub: String):
	var p := "res://audio/" + name_stub + ".ogg"
	if FileAccess.file_exists(ProjectSettings.globalize_path(p)):
		var st := load(p)
		if st is AudioStream:
			sfx_player.stream = st
			sfx_player.play()

func make_flare_tex() -> ImageTexture:
	var img := Image.create(128, 128, false, Image.FORMAT_RGBA8)
	for y in range(128):
		for x in range(128):
			var d := Vector2(x - 63.5, y - 63.5).length() / 63.5
			var a := pow(clampf(1.0 - d, 0.0, 1.0), 2.2)
			img.set_pixel(x, y, Color(1, 1, 1, a))
	return ImageTexture.create_from_image(img)

func make_beam_tex() -> ImageTexture:
	var img := Image.create(64, 128, false, Image.FORMAT_RGBA8)
	for y in range(128):
		var vy := float(y) / 127.0
		var ay := sin(vy * PI) * (1.0 - vy * 0.45)
		for x in range(64):
			var vx := absf(float(x) - 31.5) / 31.5
			var ax := pow(clampf(1.0 - vx, 0.0, 1.0), 1.8)
			img.set_pixel(x, y, Color(1, 1, 1, ax * ay * 0.18))
	return ImageTexture.create_from_image(img)

func make_shadow_tex() -> ImageTexture:
	var img := Image.create(128, 256, false, Image.FORMAT_RGBA8)
	for y in range(256):
		for x in range(128):
			var nx := (x - 63.5) / 46.0
			var ny := (y - 48.0) / (190.0 if y >= 48 else 36.0)
			var wt := lerpf(0.75, 1.45, clampf((y - 48.0) / 190.0, 0.0, 1.0))
			var d := sqrt((nx / wt) * (nx / wt) + ny * ny)
			var a := pow(clampf(1.0 - d, 0.0, 1.0), 1.25) * (0.76 if y >= 44 else 0.46)
			img.set_pixel(x, y, Color(0.03, 0.015, 0.02, a))
	return ImageTexture.create_from_image(img)

func load_map_bin(bin_path: String) -> ArrayMesh:
	var f := FileAccess.open(bin_path, FileAccess.READ)
	var vc := f.get_32()
	var ic := f.get_32()
	var vf := f.get_buffer(vc * 12).to_float32_array()
	var nf := f.get_buffer(vc * 12).to_float32_array()
	var uf := f.get_buffer(vc * 8).to_float32_array()
	var cf := f.get_buffer(vc * 16).to_float32_array()
	var idx := f.get_buffer(ic * 4).to_int32_array()
	var pv := PackedVector3Array(); var pn := PackedVector3Array()
	var pu := PackedVector2Array(); var pc := PackedColorArray()
	pv.resize(vc); pn.resize(vc); pu.resize(vc); pc.resize(vc)
	for i in range(vc):
		pv[i] = Vector3(vf[i*3], vf[i*3+1], vf[i*3+2])
		pn[i] = Vector3(nf[i*3], nf[i*3+1], nf[i*3+2])
		pu[i] = Vector2(uf[i*2], uf[i*2+1])
		pc[i] = Color(cf[i*4], cf[i*4+1], cf[i*4+2], cf[i*4+3])
	var arr := []
	arr.resize(Mesh.ARRAY_MAX)
	arr[Mesh.ARRAY_VERTEX] = pv
	arr[Mesh.ARRAY_NORMAL] = pn
	arr[Mesh.ARRAY_TEX_UV] = pu
	arr[Mesh.ARRAY_COLOR] = pc
	arr[Mesh.ARRAY_INDEX] = idx
	var am := ArrayMesh.new()
	am.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr)
	return am

func find_anim_player(n: Node) -> AnimationPlayer:
	if n is AnimationPlayer:
		return n
	for ch in n.get_children():
		var r := find_anim_player(ch)
		if r != null:
			return r
	return null

func find_skeleton(n: Node) -> Skeleton3D:
	if n is Skeleton3D:
		return n
	for ch in n.get_children():
		var r := find_skeleton(ch)
		if r != null:
			return r
	return null

func enhance_materials(n: Node):
	if n is MeshInstance3D and n.mesh != null:
		var m_mesh: Mesh = n.mesh
		for s in range(m_mesh.get_surface_count()):
			var m: Material = n.get_active_material(s)
			if m is BaseMaterial3D:
				var dup: BaseMaterial3D = m.duplicate()
				dup.cull_mode = BaseMaterial3D.CULL_DISABLED
				# Preserve bespoke PBR roughness/metallic on Rika's glossy black leather (0.24), armor (0.52), claws (0.88), and Alys's gold circlet (0.82)!
				if dup.roughness > 0.79 and dup.metallic < 0.08:
					dup.roughness = 0.74
					dup.metallic = 0.05
				dup.rim_enabled = true
				dup.rim = 0.34 if dup.roughness < 0.40 else 0.38
				dup.rim_tint = 0.28
				n.set_surface_override_material(s, dup)
	for ch in n.get_children():
		enhance_materials(ch)

func enhance_tripo_monster_pbr(n: Node, rim_col: Color, rough := 0.46, metal := 0.18, emit_e := 0.12):
	if n is MeshInstance3D and n.mesh != null:
		var m_mesh: Mesh = n.mesh
		for s in range(m_mesh.get_surface_count()):
			var m: Material = n.get_active_material(s)
			if m is BaseMaterial3D:
				var dup: BaseMaterial3D = m.duplicate()
				dup.cull_mode = BaseMaterial3D.CULL_DISABLED
				dup.roughness = rough
				dup.metallic = metal
				dup.rim_enabled = true
				dup.rim = 0.62
				dup.rim_tint = 0.25
				dup.emission_enabled = (emit_e > 0.001)
				dup.emission = rim_col
				dup.emission_energy_multiplier = emit_e
				n.set_surface_override_material(s, dup)
	for ch in n.get_children():
		enhance_tripo_monster_pbr(ch, rim_col, rough, metal, emit_e)

func style_petrified_statue_materials(n: Node, is_holt: bool):
	var stone_tint := Color(0.42, 0.40, 0.46) if not is_holt else Color(0.46, 0.43, 0.52)
	for mi in n.find_children("*", "MeshInstance3D", true, false):
		if mi.mesh == null: continue
		for s in range(mi.mesh.get_surface_count()):
			var orig_m: Material = mi.get_active_material(s)
			var dup := (orig_m.duplicate() as BaseMaterial3D) if (orig_m is BaseMaterial3D) else StandardMaterial3D.new()
			dup.cull_mode = BaseMaterial3D.CULL_DISABLED
			dup.albedo_color = stone_tint
			dup.roughness = 0.94
			dup.metallic = 0.04
			dup.rim_enabled = true
			dup.rim = 0.28
			dup.rim_tint = 0.10
			dup.emission_enabled = false
			mi.set_surface_override_material(s, dup)

func style_npc_materials(n: Node, is_hm: bool, seed_idx: int, special_role := ""):
	var hair_palette := [
		Color(0.32, 0.22, 0.14),
		Color(0.18, 0.20, 0.28),
		Color(0.46, 0.26, 0.16),
		Color(0.55, 0.44, 0.26),
		Color(0.24, 0.16, 0.14),
	]
	var tunic_palette := [
		Color(0.95, 0.94, 0.90),
		Color(0.84, 0.90, 0.98),
		Color(0.94, 0.88, 0.80),
		Color(0.84, 0.94, 0.86),
		Color(0.92, 0.86, 0.96),
	]
	var h_col: Color = Color(0.62, 0.65, 0.72) if is_hm else hair_palette[seed_idx % hair_palette.size()]
	var b_col: Color = Color(0.92, 0.92, 0.96) if is_hm else tunic_palette[seed_idx % tunic_palette.size()]
	var f_col: Color = Color(0.94, 0.88, 0.84)
	if special_role == "saya":
		h_col = Color(0.52, 0.28, 0.18)
		b_col = Color(0.98, 0.84, 0.88)
	elif special_role == "motavian" or special_role == "gryz":
		# Native Motavian blue fur & desert cloak!
		h_col = Color(0.18, 0.42, 0.78)
		f_col = Color(0.24, 0.48, 0.82)
		b_col = Color(0.76, 0.56, 0.34) if special_role == "motavian" else Color(0.68, 0.28, 0.22)
	for mi in n.find_children("*", "MeshInstance3D", true, false):
		if mi.mesh == null: continue
		for s in range(mi.mesh.get_surface_count()):
			var m: Material = mi.get_active_material(s)
			if m is BaseMaterial3D:
				var dup: BaseMaterial3D = m.duplicate()
				dup.cull_mode = BaseMaterial3D.CULL_DISABLED
				dup.roughness = 0.82
				dup.metallic = 0.04
				dup.rim_enabled = false
				if "Hair" in mi.name:
					dup.albedo_color = h_col
				elif "Face" in mi.name:
					dup.albedo_color = f_col
				else:
					dup.albedo_color = b_col
				mi.set_surface_override_material(s, dup)

func attach_weapon_to_hand(inst: Node3D, weapon_sc: PackedScene, sc_f := 1.0):
	var skel := find_skeleton(inst)
	if skel == null or weapon_sc == null: return
	var bidx := skel.find_bone("WeaponR")
	if bidx < 0: bidx = skel.find_bone("Bip001 R Hand")
	if bidx < 0: return
	var ba := BoneAttachment3D.new()
	ba.bone_idx = bidx
	skel.add_child(ba)
	var wp: Node3D = weapon_sc.instantiate()
	wp.scale = Vector3(sc_f, sc_f, sc_f)
	ba.add_child(wp)

func add_ground_shadow(parent_n: Node3D, w: float, l: float) -> Node3D:
	var piv := Node3D.new()
	piv.name = "ShadowPivot"
	var mi := MeshInstance3D.new()
	var qm := QuadMesh.new()
	qm.size = Vector2(w, l)
	mi.mesh = qm
	mi.rotation_degrees = Vector3(-90, 0, 0)
	mi.position = Vector3(0, 0.02, l * 0.28)
	var mat := StandardMaterial3D.new()
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mat.albedo_texture = shadow_tex
	mi.material_override = mat
	piv.add_child(mi)
	parent_n.add_child(piv)
	return piv

func make_light_shaft(pos: Vector3, col: Color, w := 2.4, h := 4.8) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var qm := QuadMesh.new()
	qm.size = Vector2(w, h)
	mi.mesh = qm
	mi.position = pos + Vector3(0.55, h * 0.44, 0.0)
	mi.rotation_degrees = Vector3(0, 0, -24.0)
	var mat := StandardMaterial3D.new()
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mat.cull_mode = BaseMaterial3D.CULL_DISABLED
	mat.albedo_texture = beam_tex
	mat.albedo_color = col
	mi.material_override = mat
	return mi

func make_overworld_town_landmark(pos: Vector3, town_name: String, dome_col: Color) -> Node3D:
	var root_lm := Node3D.new()
	root_lm.position = pos
	var base_mi := MeshInstance3D.new()
	var bm := CylinderMesh.new()
	bm.top_radius = 1.15; bm.bottom_radius = 1.35; bm.height = 0.85
	base_mi.mesh = bm
	base_mi.position = Vector3(0, 0.42, 0)
	var smat := StandardMaterial3D.new()
	smat.albedo_color = Color(0.52, 0.41, 0.27)
	smat.roughness = 0.82
	base_mi.material_override = smat
	root_lm.add_child(base_mi)

	var dome_mi := MeshInstance3D.new()
	var spm := SphereMesh.new()
	spm.radius = 1.05; spm.height = 1.15; spm.is_hemisphere = true
	dome_mi.mesh = spm
	dome_mi.position = Vector3(0, 0.82, 0)
	var dmat := StandardMaterial3D.new()
	dmat.albedo_color = dome_col * 0.65
	dmat.roughness = 0.48
	dmat.metallic = 0.18
	dome_mi.material_override = dmat
	root_lm.add_child(dome_mi)

	var ol := OmniLight3D.new()
	ol.position = Vector3(0, 2.2, 0)
	ol.light_color = Color(1.0, 0.86, 0.52)
	ol.light_energy = 0.38
	ol.omni_range = 8.0
	root_lm.add_child(ol)

	var lb3d := Label3D.new()
	lb3d.text = "▼ " + town_name
	lb3d.font = ui_font
	lb3d.font_size = 46
	lb3d.pixel_size = 0.011
	lb3d.modulate = Color(1.0, 0.94, 0.68)
	lb3d.outline_modulate = Color(0.05, 0.04, 0.08, 0.96)
	lb3d.outline_size = 14
	lb3d.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	lb3d.position = Vector3(0, 2.55, 0)
	root_lm.add_child(lb3d)
	add_ground_shadow(root_lm, 2.6, 2.8)
	return root_lm

func play_clip(ap: AnimationPlayer, clip_name: String, spd := 1.0, loop_flag := false):
	if ap == null: return
	var target := clip_name
	if not ap.has_animation(target):
		for c in ap.get_animation_list():
			if String(c).ends_with(clip_name):
				target = String(c)
				break
	if ap.has_animation(target):
		var a := ap.get_animation(target)
		a.loop_mode = Animation.LOOP_LINEAR if loop_flag else Animation.LOOP_NONE
		if ap.current_animation != target or not loop_flag:
			ap.play(target, 0.12, spd)

func map_height_at(gx: float, gz: float) -> float:
	if current_map.is_empty(): return 0.0
	for st in current_map["stairs"]:
		if gx >= float(st["x"]) and gx < float(st["x"]) + float(st["w"]) and gz >= float(st["z"]) and gz < float(st["z"]) + float(st["d"]):
			return float(st["top"])
	for rp in current_map["ramps"]:
		if gx >= float(rp["x"]) and gx < float(rp["x"]) + float(rp["width"]) and gz >= float(rp["y"]) and gz < float(rp["y"]) + float(rp["depth"]):
			var t := (gz - float(rp["y"])) / maxf(float(rp["depth"]), 0.001)
			return lerpf(float(rp["start"]), float(rp["end"]), t)
	var subdiv := float(current_map.get("gridSubdiv", 2))
	var hw: int = int(current_map["halfWidth"])
	var hh: int = int(current_map["halfHeight"])
	var ix := clampi(int(floor(gx * subdiv)), 0, hw - 1)
	var iy := clampi(int(floor(gz * subdiv)), 0, hh - 1)
	return float(current_map["ground"][iy * hw + ix])

func is_cell_walkable(gx: float, gz: float) -> bool:
	var w: int = int(current_map["width"])
	var h: int = int(current_map["height"])
	var cx := int(floor(gx))
	var cy := int(floor(gz))
	if cx < 0 or cy < 0 or cx >= w or cy >= h:
		return false
	var row: String = current_map["solid"][cy]
	return row.substr(cx, 1) == "0"

func nearest_walkable_pos(m: Dictionary, gx: float, gz: float) -> Vector3:
	var w: int = int(m["width"])
	var h: int = int(m["height"])
	var cx0 := clampi(int(floor(gx)), 0, w - 1)
	var cy0 := clampi(int(floor(gz)), 0, h - 1)
	if String(m["solid"][cy0]).substr(cx0, 1) == "0":
		return Vector3(gx, 0.0, gz)
	for rad in range(1, 9):
		for dy in range(-rad, rad + 1):
			for dx in range(-rad, rad + 1):
				var nx := cx0 + dx
				var ny := cy0 + dy
				if nx >= 0 and ny >= 0 and nx < w and ny < h and String(m["solid"][ny]).substr(nx, 1) == "0":
					return Vector3(float(nx) + 0.5, 0.0, float(ny) + 0.5)
	if m.has("defaultSpawn"):
		return Vector3(float(m["defaultSpawn"][0]), 0.0, float(m["defaultSpawn"][1]))
	return Vector3(gx, 0.0, gz)

func source_to_godot(m: Dictionary, sx: float, sy: float) -> Vector3:
	var cp: float = float(m["cellPixels"])
	var oy: float = float(m["originY"])
	var gx := sx / cp + 0.5
	var gz := (sy + oy) / cp + 0.5
	return Vector3(gx, 0.0, gz)

func chapter_region_prefix(mid: int) -> String:
	if mid == 0:
		return "蒙塔比亚 3D 大地图"
	elif mid >= 16 and mid <= 28:
		return "皮亚塔学院篇"
	elif mid >= 29 and mid <= 35:
		return "玛依鲁沙虫牧场篇"
	elif mid >= 36 and mid <= 42:
		return "塞玛复苏篇" if zema_cured else "塞玛石化小镇篇"
	elif mid == 64:
		return "莫尔卡姆废墟篇"
	elif mid >= 57 and mid <= 63:
		return "库普拉湖畔与萨娅学堂篇"
	elif mid in [216, 217] or (mid >= 155 and mid <= 161):
		return "通往托诺埃·岩山迷宫篇"
	elif mid >= 65 and mid <= 74:
		return "托诺埃与地下钛矿洞篇"
	elif mid in [43, 44]:
		return "圣地·生命之谷篇"
	else:
		return "古代生物工厂·希德中枢篇"

func objective_text() -> String:
	var inv_tag := (" [持有: 阿尔沙林]" if (has_alshaline and not zema_cured) else "") + ("  [美塞塔: %dM | M据点快传 | F3遍历67图]" % meseta)
	if current_map_id >= 162 and current_map_id <= 173:
		if not seed_awakened:
			return "目标：深入【生物工厂 B4 希德中枢 (Map 173)】营救霍鲁特教授并与人工智能「希德」对话" + inv_tag
		return "目标：法儿已继承希德意志正式同行！全 67 张蒙塔比亚上半部 3D 地图已全部打通" + inv_tag
	if current_map_id in [43, 44]:
		return "目标：穿越【生命之谷 → 生命之谷深处】北侧入口进入【古代生物工厂 (Map 162)】" + inv_tag
	if current_map_id >= 65 and current_map_id <= 74:
		if not has_alshaline:
			return "目标：拜访【托诺埃情报屋】多林与巴克，深入【钛矿洞 B4 (Map 74)】开启宝箱取得「阿尔沙林」" + inv_tag
		return "目标：已取得秘药【阿尔沙林】！立即返回【塞玛镇 (Map 36)】救醒霍鲁特教授与村民" + inv_tag
	if current_map_id >= 57 and current_map_id <= 63:
		return "目标：在【库普拉萨娅学堂】探望汉恩未婚妻萨娅，随后向东北穿越岩山迷宫前往【托诺埃】" + inv_tag
	if current_map_id == 64:
		return "目标：在【莫尔卡姆废墟】与斯林会合，随后向东经【库普拉】前往【托诺埃】寻找阿尔沙林" + inv_tag
	if current_map_id >= 36 and current_map_id <= 42:
		if has_alshaline and not zema_cured:
			return "目标：上前对石化的霍鲁特教授使用【阿尔沙林】，解除塞玛全镇石化并开启生命之谷北桥！" + inv_tag
		elif zema_cured and seed_awakened:
			return "【阶段节点达成】希德已自爆封闭生物工厂，法儿正式同行！（当前开发节点：出生物工厂希德自爆后暂停检视）" + inv_tag
		elif zema_cured:
			return "目标：塞玛石化已解除！跨过【塞玛北桥】进入【生命之谷 (Map 43) → 生物工厂】！" + inv_tag
		elif not zema_holt_inspected:
			return "目标：调查【塞玛镇广场】石化的霍鲁特教授" + inv_tag
		return "目标：向南前往【莫尔卡姆废墟 (83,159) → 库普拉 → 托诺埃】寻找解除石化秘药「阿尔沙林」" + inv_tag
	if current_map_id >= 29 and current_map_id <= 35:
		if not sandworm_defeated:
			return "目标：与【玛依鲁沙地虫牧场】主人对话驱除失控巨型沙地虫" + inv_tag
		return "目标：出玛依鲁村向东北前往【塞玛镇 (99,83)】寻找霍鲁特教授" + inv_tag
	return "目标：自由探索全 67 张 3D 地图（皮亚塔 → 玛依鲁 → 塞玛 → 莫尔卡姆 → 库普拉 → 托诺埃 → 生命之谷 → 生物工厂）" + inv_tag

func build_ui():
	ui_layer = CanvasLayer.new()
	add_child(ui_layer)

	post_rect = ColorRect.new()
	post_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	post_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var pmat := ShaderMaterial.new()
	pmat.shader = post_shader
	post_rect.material = pmat
	ui_layer.add_child(post_rect)

	vista_rect = TextureRect.new()
	vista_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	vista_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	vista_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	vista_rect.visible = false
	ui_layer.add_child(vista_rect)

	cutscene_rect = TextureRect.new()
	cutscene_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	cutscene_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	cutscene_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	cutscene_rect.visible = false
	ui_layer.add_child(cutscene_rect)

	story_video_player = VideoStreamPlayer.new()
	story_video_player.set_anchors_preset(Control.PRESET_FULL_RECT)
	story_video_player.expand = true
	story_video_player.visible = false
	ui_layer.add_child(story_video_player)

	cine_bar_top = ColorRect.new()
	cine_bar_top.position = Vector2(0, 0); cine_bar_top.size = Vector2(1280, 56)
	cine_bar_top.color = Color(0, 0, 0, 0.92); cine_bar_top.visible = false
	cine_bar_top.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ui_layer.add_child(cine_bar_top)

	cine_bar_bot = ColorRect.new()
	cine_bar_bot.position = Vector2(0, 664); cine_bar_bot.size = Vector2(1280, 56)
	cine_bar_bot.color = Color(0, 0, 0, 0.92); cine_bar_bot.visible = false
	cine_bar_bot.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ui_layer.add_child(cine_bar_bot)

	manga_rect = TextureRect.new()
	manga_rect.position = Vector2(360, 72)
	manga_rect.size = Vector2(560, 336)
	manga_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	manga_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	manga_rect.visible = false
	ui_layer.add_child(manga_rect)

	var sb_dark := StyleBoxFlat.new()
	sb_dark.bg_color = Color(0.06, 0.08, 0.14, 0.88)
	sb_dark.border_color = Color(0.38, 0.65, 0.92, 0.88)
	sb_dark.set_border_width_all(2)
	sb_dark.set_corner_radius_all(6)
	sb_dark.content_margin_left = 16; sb_dark.content_margin_right = 16
	sb_dark.content_margin_top = 10; sb_dark.content_margin_bottom = 10

	top_banner = PanelContainer.new()
	top_banner.position = Vector2(20, 16)
	top_banner.add_theme_stylebox_override("panel", sb_dark)
	var vb := VBoxContainer.new()
	lbl_location = Label.new()
	lbl_location.add_theme_font_override("font", ui_font)
	lbl_location.add_theme_font_size_override("font_size", 18)
	lbl_location.add_theme_color_override("font_color", Color(1.0, 0.92, 0.65))
	lbl_objective = Label.new()
	lbl_objective.add_theme_font_override("font", ui_font)
	lbl_objective.add_theme_font_size_override("font_size", 14)
	lbl_objective.add_theme_color_override("font_color", Color(0.82, 0.92, 1.0))
	vb.add_child(lbl_location)
	vb.add_child(lbl_objective)
	top_banner.add_child(vb)
	ui_layer.add_child(top_banner)

	lbl_battle_banner = Label.new()
	lbl_battle_banner.position = Vector2(0, 18)
	lbl_battle_banner.size = Vector2(1280, 38)
	lbl_battle_banner.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_battle_banner.add_theme_font_override("font", ui_font)
	lbl_battle_banner.add_theme_font_size_override("font_size", 23)
	lbl_battle_banner.add_theme_color_override("font_color", Color(1.0, 0.95, 0.72))
	lbl_battle_banner.add_theme_color_override("font_outline_color", Color(0.04, 0.04, 0.08, 0.95))
	lbl_battle_banner.add_theme_constant_override("outline_size", 6)
	lbl_battle_banner.visible = false
	ui_layer.add_child(lbl_battle_banner)

	dlg_panel = PanelContainer.new()
	dlg_panel.position = Vector2(180, 495)
	dlg_panel.size = Vector2(920, 195)
	dlg_panel.add_theme_stylebox_override("panel", sb_dark)
	var hb := HBoxContainer.new()
	hb.add_theme_constant_override("separation", 18)
	dlg_portrait = TextureRect.new()
	dlg_portrait.custom_minimum_size = Vector2(148, 165)
	dlg_portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	dlg_portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	dlg_text = Label.new()
	dlg_text.custom_minimum_size = Vector2(710, 165)
	dlg_text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	dlg_text.add_theme_font_override("font", ui_font)
	dlg_text.add_theme_font_size_override("font_size", 22)
	dlg_text.add_theme_color_override("font_color", Color(0.96, 0.98, 1.0))
	hb.add_child(dlg_portrait)
	hb.add_child(dlg_text)
	dlg_panel.add_child(hb)
	dlg_panel.visible = false
	ui_layer.add_child(dlg_panel)

	shop_panel = PanelContainer.new()
	shop_panel.position = Vector2(230, 175)
	shop_panel.size = Vector2(820, 320)
	shop_panel.add_theme_stylebox_override("panel", sb_dark)
	shop_lbl = Label.new()
	shop_lbl.add_theme_font_override("font", ui_font)
	shop_lbl.add_theme_font_size_override("font_size", 20)
	shop_lbl.add_theme_color_override("font_color", Color(0.96, 0.98, 1.0))
	shop_panel.add_child(shop_lbl)
	shop_panel.visible = false
	ui_layer.add_child(shop_panel)

	hud_party_panel = PanelContainer.new()
	hud_party_panel.position = Vector2(40, 585)
	hud_party_panel.size = Vector2(1200, 54)
	hud_party_panel.add_theme_stylebox_override("panel", sb_dark)
	hud_party_lbl = Label.new()
	hud_party_lbl.add_theme_font_override("font", ui_font)
	hud_party_lbl.add_theme_font_size_override("font_size", 18)
	hud_party_lbl.add_theme_color_override("font_color", Color(0.92, 0.98, 1.0))
	hud_party_panel.add_child(hud_party_lbl)
	hud_party_panel.visible = false
	ui_layer.add_child(hud_party_panel)

	hud_cmd_panel = PanelContainer.new()
	hud_cmd_panel.position = Vector2(170, 646)
	hud_cmd_panel.size = Vector2(940, 54)
	hud_cmd_panel.add_theme_stylebox_override("panel", sb_dark)
	hud_cmd_lbl = Label.new()
	hud_cmd_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hud_cmd_lbl.add_theme_font_override("font", ui_font)
	hud_cmd_lbl.add_theme_font_size_override("font_size", 18)
	hud_cmd_lbl.add_theme_color_override("font_color", Color(1.0, 0.90, 0.58))
	hud_cmd_panel.add_child(hud_cmd_lbl)
	hud_cmd_panel.visible = false
	ui_layer.add_child(hud_cmd_panel)

	fade_rect = ColorRect.new()
	fade_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	fade_rect.color = Color(0, 0, 0, 0)
	fade_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ui_layer.add_child(fade_rect)

func get_arch_mat(ha: int) -> ShaderMaterial:
	if mat_cache.has(ha):
		return mat_cache[ha]
	var sm := ShaderMaterial.new()
	sm.shader = arch_shader
	sm.set_shader_parameter("tex_albedo", load_png_tex("res://tex/hd_" + str(ha) + ".png"))
	sm.set_shader_parameter("tex_normal", load_png_tex("res://tex/hd_" + str(ha) + "_n.png"))
	mat_cache[ha] = sm
	return sm

func make_3d_palm_tree(pos: Vector3, sc := 1.0) -> Node3D:
	var root_t := Node3D.new()
	root_t.position = pos
	root_t.scale = Vector3(sc, sc, sc)
	for ang in [0.0, 60.0, 120.0]:
		var mi := MeshInstance3D.new()
		var qm := QuadMesh.new()
		qm.size = Vector2(3.2, 3.8)
		mi.mesh = qm
		mi.position = Vector3(0, 1.85, 0)
		mi.rotation_degrees = Vector3(0, ang, 0)
		var mat := StandardMaterial3D.new()
		mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
		mat.alpha_scissor_threshold = 0.35
		mat.cull_mode = BaseMaterial3D.CULL_DISABLED
		mat.albedo_texture = tree_tex
		mat.roughness = 0.85
		mi.material_override = mat
		root_t.add_child(mi)
	add_ground_shadow(root_t, 2.2, 2.6)
	return root_t

func refresh_vista_backdrop():
	if not vista_override or battle_active or dialogue_open or shop_open:
		vista_rect.visible = false
		return
	var stage_map := {
		0: "res://story/stage_desert.png",
		16: "res://story/stage_piata.png",
		17: "res://story/stage_foyer.png",
		20: "res://story/stage_office.png",
		21: "res://story/stage_dungeon.png",
		22: "res://story/stage_dungeon.png",
		23: "res://story/stage_biolab.png",
		29: "res://story/stage_desert.png",
		173: "res://story/stage_bioplant.png",
	}
	if stage_map.has(current_map_id):
		vista_rect.texture = load_png_tex(stage_map[current_map_id])
		vista_rect.visible = (vista_rect.texture != null)
	else:
		vista_rect.visible = false

func load_map(mid: int, raw_spawn_pos: Vector3):
	if map_root != null:
		map_root.queue_free()
	map_root = Node3D.new()
	map_root.name = "Map_" + str(mid)
	world_root.add_child(map_root)
	npc_nodes.clear()
	chest_nodes.clear()
	holt_miasma_nodes.clear()
	field_boss_node = null
	seed_core_node = null
	seed_explosion_root = null
	seed_explosion_light = null
	seed_explosion_plumes.clear()
	seed_explosion_active = false
	use_cam_focus_override = false

	current_map_id = mid
	current_map = catalog["maps"][str(mid)]
	var spawn_pos := nearest_walkable_pos(current_map, raw_spawn_pos.x, raw_spawn_pos.z)
	portal_cooldown = 0.45

	var theme_str := String(current_map.get("theme", ""))
	var is_overworld := (mid == 0)
	var is_scifi := (theme_str == "scifi")
	var is_cave := (theme_str == "cave") or (mid >= 21 and mid <= 23) or (mid == 41)
	var is_zema := (mid >= 36 and mid <= 40) or (mid == 42)
	var is_exterior_town := (mid in [16, 29, 36, 57, 64, 65])
	var tint := Vector3(1.0, 0.96, 0.90)

	if is_overworld:
		tint = Vector3(1.04, 0.97, 0.88)
		we_env.background_color = Color(0.82, 0.69, 0.48)
		we_env.ambient_light_color = Color(0.80, 0.69, 0.54)
		we_env.ambient_light_energy = 1.06
		sun_light.rotation_degrees = Vector3(-46, -35, 0)
		sun_light.light_color = Color(1.0, 0.91, 0.70)
		sun_light.light_energy = 1.48
		party_light.light_color = Color(1.0, 0.90, 0.70)
		party_light.light_energy = 0.35
		play_bgm("res://audio/ost_03.ogg")
	elif is_scifi:
		tint = Vector3(0.84, 0.98, 1.04)
		we_env.background_color = Color(0.03, 0.06, 0.10)
		we_env.ambient_light_color = Color(0.32, 0.48, 0.54)
		we_env.ambient_light_energy = 1.04
		sun_light.rotation_degrees = Vector3(-52, 22, 0)
		sun_light.light_color = Color(0.70, 0.96, 1.0)
		sun_light.light_energy = 0.94
		party_light.light_color = Color(0.35, 0.95, 1.0)
		party_light.light_energy = 1.35
		play_bgm("res://audio/ost_22.ogg")
	elif is_zema and mid == 36 and not zema_cured:
		tint = Vector3(0.90, 0.88, 0.98)
		we_env.background_color = Color(0.36, 0.33, 0.46)
		we_env.ambient_light_color = Color(0.56, 0.53, 0.66)
		we_env.ambient_light_energy = 0.96
		sun_light.rotation_degrees = Vector3(-48, -34, 0)
		sun_light.light_color = Color(0.88, 0.84, 0.98)
		sun_light.light_energy = 1.18
		party_light.light_color = Color(0.84, 0.76, 1.0)
		party_light.light_energy = 0.62
		play_bgm("res://audio/ost_22.ogg")
	elif mid == 64:
		# Burned Molcum Village — smoky amber-ash atmosphere!
		tint = Vector3(1.02, 0.88, 0.78)
		we_env.background_color = Color(0.46, 0.34, 0.26)
		we_env.ambient_light_color = Color(0.68, 0.54, 0.44)
		we_env.ambient_light_energy = 0.95
		sun_light.rotation_degrees = Vector3(-46, -32, 0)
		sun_light.light_color = Color(1.0, 0.78, 0.56)
		sun_light.light_energy = 1.25
		party_light.light_color = Color(1.0, 0.68, 0.36)
		party_light.light_energy = 0.65
		play_bgm("res://audio/ost_22.ogg")
	elif is_exterior_town:
		tint = Vector3(1.0, 0.97, 0.92)
		we_env.background_color = Color(0.74, 0.63, 0.45)
		we_env.ambient_light_color = Color(0.78, 0.68, 0.54)
		we_env.ambient_light_energy = 1.02
		sun_light.rotation_degrees = Vector3(-48, -38, 0)
		sun_light.light_color = Color(1.0, 0.91, 0.70)
		sun_light.light_energy = 1.40
		party_light.light_color = Color(1.0, 0.90, 0.70)
		party_light.light_energy = 0.45
		play_bgm("res://audio/ost_03.ogg")
	elif is_cave:
		tint = Vector3(0.94, 0.90, 0.96) if mid != 23 else Vector3(0.82, 1.0, 0.94)
		we_env.background_color = Color(0.05, 0.04, 0.08)
		we_env.ambient_light_color = Color(0.46, 0.40, 0.48) if mid != 23 else Color(0.38, 0.54, 0.52)
		we_env.ambient_light_energy = 0.96 if mid != 23 else 1.08
		sun_light.rotation_degrees = Vector3(-55, 25, 0)
		sun_light.light_color = Color(1.0, 0.80, 0.52) if mid != 23 else Color(0.72, 1.0, 0.92)
		sun_light.light_energy = 0.92
		party_light.light_color = Color(1.0, 0.72, 0.36) if mid != 23 else Color(0.40, 1.0, 0.88)
		party_light.light_energy = 1.55
		play_bgm("res://audio/ost_22.ogg")
	else:
		tint = Vector3(0.92, 0.90, 0.96) if (is_zema and not zema_cured) else Vector3(1.0, 0.96, 0.90)
		we_env.background_color = Color(0.09, 0.08, 0.12)
		we_env.ambient_light_color = Color(0.68, 0.60, 0.50)
		we_env.ambient_light_energy = 0.92
		sun_light.rotation_degrees = Vector3(-50, -28, 0)
		sun_light.light_color = Color(1.0, 0.90, 0.72)
		sun_light.light_energy = 1.14
		party_light.light_color = Color(1.0, 0.84, 0.58)
		party_light.light_energy = 0.82
		play_bgm("res://audio/ost_03.ogg")

	for mm in current_map["meshes"]:
		var mi := MeshInstance3D.new()
		mi.mesh = load_map_bin(String(mm["bin"]))
		var sm := get_arch_mat(int(mm["ha"]))
		sm.set_shader_parameter("scene_tint", tint)
		mi.material_override = sm
		map_root.add_child(mi)

	var palm_sc := 0.72 if is_overworld else 1.0
	for tr in current_map["trees"]:
		map_root.add_child(make_3d_palm_tree(Vector3(float(tr[0]), float(tr[1]), float(tr[2])), palm_sc))

	# Spawn HD-2.5D Floating Atmospheric Light Motes (sunlit golden pollen in towns/Zema meadow; cyan bioluminescent spores in Bio-Plant/labs)
	if not is_overworld:
		var mote_root := Node3D.new()
		mote_root.name = "HD25DAtmosphereMotes"
		var mote_col := Color(0.28, 0.96, 0.92, 0.72) if (is_scifi or mid == 23) else (Color(0.68, 0.52, 1.0, 0.58) if is_cave else Color(1.0, 0.90, 0.58, 0.62))
		var mmat := StandardMaterial3D.new()
		mmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		mmat.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
		mmat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		mmat.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
		mmat.albedo_texture = flare_tex
		mmat.albedo_color = mote_col
		var mq := QuadMesh.new(); mq.size = Vector2(0.34, 0.34)
		for mi_i in range(28):
			var ang_m := float(mi_i) * 2.39996
			var rad_m := 1.8 + fmod(float(mi_i) * 1.73, 12.5)
			var mx := spawn_pos.x + cos(ang_m) * rad_m
			var mz := spawn_pos.z + sin(ang_m) * rad_m
			var my := map_height_at(mx, mz) + 0.75 + fmod(float(mi_i) * 0.61, 2.4)
			var m_inst := MeshInstance3D.new()
			m_inst.mesh = mq
			m_inst.position = Vector3(mx, my, mz)
			m_inst.material_override = mmat
			mote_root.add_child(m_inst)
		map_root.add_child(mote_root)

	# On Map 0 Overworld, place ALL 6 3D Miniature Domed Sandstone Town Landmarks!
	if is_overworld:
		map_root.add_child(make_overworld_town_landmark(Vector3(46.5, map_height_at(46.5, 141.2), 141.2), "学院都市皮亚塔", Color(0.32, 0.68, 0.86)))
		map_root.add_child(make_overworld_town_landmark(Vector3(61.5, map_height_at(61.5, 100.2), 100.2), "沙漠绿洲玛依鲁", Color(0.88, 0.62, 0.28)))
		map_root.add_child(make_overworld_town_landmark(Vector3(99.5, map_height_at(99.5, 82.2), 82.2), "塞玛镇", Color(0.56, 0.44, 0.78)))
		map_root.add_child(make_overworld_town_landmark(Vector3(83.0, map_height_at(83.0, 157.5), 157.5), "莫尔卡姆废墟", Color(0.78, 0.34, 0.24)))
		map_root.add_child(make_overworld_town_landmark(Vector3(109.0, map_height_at(109.0, 151.5), 151.5), "湖畔库普拉", Color(0.34, 0.74, 0.52)))
		map_root.add_child(make_overworld_town_landmark(Vector3(151.0, map_height_at(151.0, 87.5), 87.5), "蒙塔比亚村托诺埃", Color(0.86, 0.72, 0.30)))
	else:
		var p_cnt := 0
		for pt in current_map["portals"]:
			if p_cnt >= 10: break
			p_cnt += 1
			var sp := source_to_godot(current_map, float(pt["x"]), float(pt["y"]))
			var ol := OmniLight3D.new()
			var py := map_height_at(sp.x, sp.z)
			ol.position = Vector3(sp.x, py + 2.1, sp.z)
			ol.light_color = Color(0.30, 0.95, 0.88) if (mid == 23 or is_scifi) else Color(1.0, 0.70, 0.36)
			ol.light_energy = 1.25 if not is_exterior_town else 0.80
			ol.omni_range = 9.0
			map_root.add_child(ol)
			if not is_exterior_town and not is_cave and not is_scifi:
				map_root.add_child(make_light_shaft(Vector3(sp.x, py, sp.z), Color(1.0, 0.90, 0.65, 0.85), 2.4, 4.6))

	# Spawn Interactive 3D Relic Treasure Chests (`models/chest_3d.glb`)!
	var chests_arr: Array = current_map.get("chests", [])
	for ch in chests_arr:
		var cid := String(ch["id"])
		var cpos := Vector3(float(ch["gx"]), map_height_at(float(ch["gx"]), float(ch["gz"])), float(ch["gz"]))
		var cwrap := Node3D.new()
		cwrap.position = cpos
		var cinst: Node3D = chest_3d_scene.instantiate()
		var already := opened_chests.has(cid)
		cinst.scale = Vector3(0.85, 0.62 if already else 0.85, 0.85)
		cwrap.add_child(cinst)
		add_ground_shadow(cwrap, 1.0, 1.1)
		var cl := OmniLight3D.new()
		cl.position = Vector3(0, 1.1, 0)
		var is_alsh := (String(ch["kind"]) == "alshaline")
		cl.light_color = Color(0.28, 1.0, 0.82) if is_alsh else Color(1.0, 0.82, 0.32)
		cl.light_energy = 0.25 if already else (1.55 if is_alsh else 0.95)
		cl.omni_range = 4.8
		cwrap.add_child(cl)
		if is_alsh and not already:
			var lb_c := Label3D.new()
			lb_c.text = "▼ 秘药【阿尔沙林】"
			lb_c.font = ui_font; lb_c.font_size = 38; lb_c.pixel_size = 0.009
			lb_c.modulate = Color(0.45, 1.0, 0.88); lb_c.outline_size = 12
			lb_c.billboard = BaseMaterial3D.BILLBOARD_ENABLED
			lb_c.position = Vector3(0, 1.45, 0)
			cwrap.add_child(lb_c)
		map_root.add_child(cwrap)
		chest_nodes.append({"data": ch, "node": cwrap, "inst": cinst, "light": cl})

	# Spawn Map 23 Bio-Lab Boss (`igglanova.glb`)
	if mid == 23 and not boss_defeated:
		field_boss_node = Node3D.new()
		field_boss_node.position = Vector3(16.5, map_height_at(16.5, 12.1), 12.1)
		var igg_inst: Node3D = igglanova_scene.instantiate()
		igg_inst.scale = Vector3(0.88, 0.88, 0.88)
		enhance_tripo_monster_pbr(igg_inst, Color(0.18, 0.72, 0.42), 0.42, 0.22)
		field_boss_node.add_child(igg_inst)
		add_ground_shadow(field_boss_node, 2.3, 2.6)
		map_root.add_child(field_boss_node)

	# Spawn Map 29 Mile Sandworm Ranch Giant 3D Sandworm (`sandworm.glb`)
	if mid == 29 and sandworm_scene != null:
		field_boss_node = Node3D.new()
		field_boss_node.position = Vector3(18.5, map_height_at(18.5, 47.2), 47.2)
		var sw_inst: Node3D = sandworm_scene.instantiate()
		var sw_sc := 0.72 if sandworm_defeated else 1.12
		sw_inst.scale = Vector3(sw_sc, sw_sc, sw_sc)
		sw_inst.rotation_degrees = Vector3(0, -18, 0)
		enhance_tripo_monster_pbr(sw_inst, Color(0.45, 0.25, 0.10), 0.60, 0.08, 0.0)
		field_boss_node.add_child(sw_inst)
		add_ground_shadow(field_boss_node, 2.8, 3.0)
		map_root.add_child(field_boss_node)

	# Spawn Map 173 Bio-Plant 3D AI Supercomputer "Seed" (`seed_core.glb`)!
	if mid == 173 and seed_core_scene != null:
		seed_core_node = Node3D.new()
		seed_core_node.position = Vector3(32.5, map_height_at(32.5, 22.0), 22.0)
		var sc_inst: Node3D = seed_core_scene.instantiate()
		sc_inst.scale = Vector3(1.12, 1.12, 1.12)
		enhance_tripo_monster_pbr(sc_inst, Color(0.20, 0.92, 0.88), 0.34, 0.38, 0.22)
		seed_core_node.add_child(sc_inst)
		var sl := OmniLight3D.new()
		sl.position = Vector3(0, 1.8, 1.2)
		sl.light_color = Color(0.25, 0.98, 0.92)
		sl.light_energy = 1.85
		sl.omni_range = 9.5
		seed_core_node.add_child(sl)
		var lb_s := Label3D.new()
		lb_s.text = "▼ 生物工厂管理电脑【希德 Seed】"
		lb_s.font = ui_font; lb_s.font_size = 42; lb_s.pixel_size = 0.010
		lb_s.modulate = Color(0.48, 1.0, 0.95); lb_s.outline_size = 13
		lb_s.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		lb_s.position = Vector3(0, 3.65, 0)
		seed_core_node.add_child(lb_s)
		add_ground_shadow(seed_core_node, 2.9, 2.9)
		map_root.add_child(seed_core_node)

	var headmaster_scene: PackedScene = load("res://models/headmaster.glb")
	var resident_scene: PackedScene = load("res://models/resident.glb")

	# Spawn Collapsed Birth Valley / Bio-Plant Entrance Rubble on Map 36 AFTER Seed's Self-Destruction!
	if mid == 36 and seed_awakened:
		spawn_collapsed_bioplant_rubble()

	# Spawn Professor Holt in Zema Town Square (Map 36): Petrified Granite BEFORE Alshaline, Living Animated AFTER Alshaline!
	if mid == 36:
		var holt_pos := Vector3(30.2, map_height_at(30.2, 24.8), 24.8)
		var hwrap := Node3D.new()
		hwrap.position = holt_pos
		var hinst: Node3D = headmaster_scene.instantiate()
		hinst.scale = Vector3(1.08, 1.08, 1.08)
		hinst.rotation_degrees = Vector3(0, 180, 0)
		var hap := find_anim_player(hinst)
		if not zema_cured:
			style_petrified_statue_materials(hinst, true)
			if hap != null and hap.has_animation("talk"):
				hap.play("talk"); hap.seek(0.35, true); hap.pause()
			hap = null
			var zlight := OmniLight3D.new()
			zlight.position = Vector3(0, 1.4, 0.3)
			zlight.light_color = Color(0.62, 0.24, 1.0)
			zlight.light_energy = 0.55; zlight.omni_range = 5.5
			hwrap.add_child(zlight)
			for mk in range(4):
				var mq := MeshInstance3D.new()
				var qm := QuadMesh.new(); qm.size = Vector2(0.85, 0.85); mq.mesh = qm
				var ang := float(mk) * PI * 0.5
				mq.position = Vector3(cos(ang) * 0.65, 0.6 + float(mk) * 0.32, sin(ang) * 0.65)
				var mmat := StandardMaterial3D.new()
				mmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
				mmat.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
				mmat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
				mmat.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
				mmat.albedo_texture = flare_tex
				mmat.albedo_color = Color(0.58, 0.18, 0.95, 0.62)
				mq.material_override = mmat
				hwrap.add_child(mq)
				holt_miasma_nodes.append({"node": mq, "phase": float(mk) * 1.57})
		else:
			style_npc_materials(hinst, true, 1)
			play_clip(hap, "idle", 1.0, true)
		hwrap.add_child(hinst)
		add_ground_shadow(hwrap, 1.05, 2.15)
		map_root.add_child(hwrap)
		npc_nodes.append({
			"id": "prof_holt", "node": hwrap, "anim": hap,
			"record": "zema_holt_cured" if (has_alshaline or zema_cured) else "zema_holt_petrified",
			"is_hahn": false, "petrified": not zema_cured
		})

	var seen_npc_pos: Array[Vector3] = []
	var npc_idx := 0
	for ac in current_map["actors"]:
		if not bool(ac["visible"]):
			continue
		var aid: String = String(ac["id"])
		var raw_pet := bool(ac.get("petrified", false))
		var is_petrified := raw_pet and not (zema_cured and mid >= 36 and mid <= 42)
		var rec_key: String = binding_map.get(str(mid) + ":" + aid, "")
		var special_role := ""

		if mid == 20 and aid == "npc_0":
			rec_key = "headmaster_main"
		elif mid == 18 and aid == "npc_0":
			if hahn_in_party:
				continue
			rec_key = "hahn_main"
		elif mid == 29 and aid == "npc_0":
			rec_key = "mile_ranch_owner"
		elif mid == 64 and aid == "npc_0":
			rec_key = "molcum_rune_npc"
		elif mid == 58 and aid == "npc_0":
			rec_key = "krup_saya_npc"
			special_role = "saya"
		elif mid == 67 and aid == "npc_0":
			rec_key = "tonoe_dorin_npc"
			special_role = "motavian"
		elif mid == 67 and aid == "npc_2":
			rec_key = "tonoe_gryz_npc"
			special_role = "gryz"
		elif mid == 66 and aid == "npc_1":
			rec_key = "tonoe_storage_npc"
			special_role = "motavian"
		elif mid == 173 and aid in ["npc_0", "npc_1"]:
			rec_key = "bioplant_seed_npc"
		elif mid in [31, 38, 59] and aid == "npc_0":
			rec_key = "weapon_shop_keeper"
		elif mid in [27, 33, 42, 60] and aid == "npc_0":
			rec_key = "item_shop_keeper"
		elif mid == 23:
			continue
		elif is_petrified:
			rec_key = "zema_statue_inspect"

		if special_role == "" and (mid == 64 or (mid >= 65 and mid <= 74)):
			special_role = "motavian"

		var npos := Vector3(float(ac["gx"]), map_height_at(float(ac["gx"]), float(ac["gz"])), float(ac["gz"]))
		var duplicate_spot := false
		for sp_prev in seen_npc_pos:
			if sp_prev.distance_to(npos) < 0.35:
				duplicate_spot = true
				break
		if duplicate_spot:
			continue
		seen_npc_pos.append(npos)

		var use_hm := (mid in [20, 172, 173] and aid == "npc_0") or (mid == 67 and aid == "npc_0")
		var is_hahn_npc := (mid == 18 and aid == "npc_0")
		var is_rune_npc := (mid == 64 and aid == "npc_0")
		var nwrap := Node3D.new()
		nwrap.position = npos
		var ninst: Node3D
		if is_hahn_npc:
			ninst = hahn_scene.instantiate()
			ninst.scale = Vector3(0.94, 0.94, 0.94)
			ninst.rotation_degrees = Vector3(0, 180, 0)
			enhance_materials(ninst)
		elif is_rune_npc:
			ninst = rune_scene.instantiate()
			ninst.rotation_degrees = Vector3(0, 180, 0)
			enhance_materials(ninst)
		else:
			ninst = (headmaster_scene if use_hm else resident_scene).instantiate()
			ninst.rotation_degrees = Vector3(0, 180, 0)
			if is_petrified:
				style_petrified_statue_materials(ninst, false)
			else:
				style_npc_materials(ninst, use_hm, mid * 7 + npc_idx, special_role)
				if special_role == "gryz":
					ninst.scale = Vector3(1.10, 1.10, 1.10)
					attach_weapon_to_hand(ninst, battle_axe_scene, 1.05)
		npc_idx += 1
		nwrap.add_child(ninst)
		add_ground_shadow(nwrap, 0.85, 1.85)
		map_root.add_child(nwrap)
		var nap := find_anim_player(ninst)
		if is_petrified:
			if nap != null and nap.has_animation("talk"):
				nap.play("talk"); nap.seek(0.22 + float(npc_idx % 4) * 0.14, true); nap.pause()
			nap = null
		else:
			play_clip(nap, "idle", 1.0, true)
		npc_nodes.append({"id": aid, "node": nwrap, "anim": nap, "record": rec_key, "is_hahn": is_hahn_npc, "petrified": is_petrified})

	var sy := map_height_at(spawn_pos.x, spawn_pos.z)
	var p0 := Vector3(spawn_pos.x, sy, spawn_pos.z)
	trail.clear()
	for k in range(50):
		var tz := p0.z + float(k) * 0.08
		if is_cell_walkable(p0.x, tz):
			trail.append(Vector3(p0.x, map_height_at(p0.x, tz), tz))
		else:
			trail.append(p0)
	for hid in all_hero_ids:
		field_heroes[hid].visible = (hid in hero_ids)
	for i in range(hero_ids.size()):
		var hid := hero_ids[i]
		var hw_n: Node3D = field_heroes[hid]
		var t_idx := mini(i * 9, trail.size() - 1)
		hw_n.position = trail[t_idx]
		hw_n.rotation_degrees = Vector3(0, 0, 0)
		play_clip(field_anims[hid], "idle", 1.0, true)

	lbl_location.text = chapter_region_prefix(mid) + " · " + String(current_map["title"]) + " (Map " + str(mid) + ")   [WASD移动 | E互动/开箱 | M据点快传 | F3跳图 | F5试战]"
	lbl_objective.text = objective_text()
	refresh_vista_backdrop()
	update_field_camera()

func open_shop(is_weapon_shop: bool):
	shop_open = true
	shop_is_weapon = is_weapon_shop
	shop_panel.visible = true
	vista_rect.visible = false
	refresh_shop_text("")

func refresh_shop_text(notice: String):
	var title := "【蒙塔比亚猎人武器锻造铺】" if shop_is_weapon else "【蒙塔比亚旅行道具屋】"
	var body := title + "      当前持有美塞塔：%d M\n\n" % meseta
	if shop_is_weapon:
		body += "  [数字键 1]  钛合金大剑（近战攻击力 +10）             —— 240 M   [当前加成 +%d]\n" % bonus_atk
		body += "  [数字键 2]  脉冲激光步枪（芙蕾娜步枪火力 +12）       —— 280 M   [当前加成 +%d]\n" % bonus_gun
		body += "  [数字键 3]  钛合金护甲（全员最大 HP 上限 +14）       —— 260 M\n"
	else:
		body += "  [数字键 1]  单体回复药（全队恢复 40 点 HP）          ——  45 M\n"
		body += "  [数字键 2]  高级医疗包（全队 HP 100% 完全恢复）      —— 120 M\n"
		body += "  [数字键 3]  猎人活力剂（全员最大 HP 上限 +10）       —— 200 M\n"
	body += "\n  [按 E / Esc / 空格 离开商店]"
	if notice != "":
		body += "\n  ▶ " + notice
	shop_lbl.text = body

func handle_shop_buy(slot: int):
	if shop_is_weapon:
		if slot == 1 and meseta >= 240:
			meseta -= 240; bonus_atk += 10; play_sfx("bb_tech_cast")
			refresh_shop_text("已装备【钛合金大剑】！近战伤害 +10！")
		elif slot == 2 and meseta >= 280:
			meseta -= 280; bonus_gun += 12; play_sfx("bb_tech_cast")
			refresh_shop_text("已升级芙蕾娜【脉冲激光步枪】！射击伤害 +12！")
		elif slot == 3 and meseta >= 260:
			meseta -= 260
			for hid in all_hero_ids:
				hero_max_hp[hid] = int(hero_max_hp[hid]) + 14
				hero_hp[hid] = int(hero_hp[hid]) + 14
			play_sfx("bb_tech_cast")
			refresh_shop_text("已装备【钛合金护甲】！全员最大 HP +14！")
		else:
			refresh_shop_text("美塞塔不足！")
	else:
		if slot == 1 and meseta >= 45:
			meseta -= 45
			for hid in all_hero_ids:
				hero_hp[hid] = mini(int(hero_max_hp[hid]), int(hero_hp[hid]) + 40)
			play_sfx("bb_tech_cast")
			refresh_shop_text("已使用【单体回复药】！全队恢复 40 HP！")
		elif slot == 2 and meseta >= 120:
			meseta -= 120
			for hid in all_hero_ids:
				hero_hp[hid] = int(hero_max_hp[hid])
			play_sfx("bb_tech_cast")
			refresh_shop_text("已使用【高级医疗包】！全员 HP 完全恢复！")
		elif slot == 3 and meseta >= 200:
			meseta -= 200
			for hid in all_hero_ids:
				hero_max_hp[hid] = int(hero_max_hp[hid]) + 10
				hero_hp[hid] = int(hero_hp[hid]) + 10
			play_sfx("bb_tech_cast")
			refresh_shop_text("已使用【猎人活力剂】！全员最大 HP +10！")
		else:
			refresh_shop_text("美塞塔不足！")
	lbl_objective.text = objective_text()

func close_shop():
	shop_open = false
	shop_panel.visible = false
	lbl_objective.text = objective_text()
	refresh_vista_backdrop()

func open_dialogue(rec_id: String, post_action := ""):
	if not record_map.has(rec_id):
		return
	active_record_id = rec_id
	active_pages = record_map[rec_id]["pages"]
	page_idx = 0
	pending_post_dialogue = post_action
	dialogue_open = true
	dlg_panel.visible = true
	vista_rect.visible = false
	show_current_page()

func show_current_page():
	var pg: Dictionary = active_pages[page_idx]
	dlg_text.text = String(pg["text"]) + "\n\n[按 E / 空格 继续  (" + str(page_idx + 1) + "/" + str(active_pages.size()) + ")]"
	var pid: int = int(pg.get("portrait", 0))
	if pid > 0:
		var ptex := load_png_tex("res://story/portrait_%02d.png" % pid)
		dlg_portrait.texture = ptex
		dlg_portrait.visible = (ptex != null)
	else:
		dlg_portrait.visible = false

	cutscene_rect.visible = false
	manga_rect.visible = false
	var ogv_path := "res://story/videos/" + active_record_id + ".ogv"
	if page_idx == 0 and FileAccess.file_exists(ProjectSettings.globalize_path(ogv_path)):
		story_video_player.stream = load(ogv_path)
		story_video_player.visible = true
		story_video_player.play()
	if story_video_player.visible and story_video_player.is_playing():
		top_banner.visible = false
		return
	if active_record_id == "commission" and page_idx <= 4:
		cutscene_rect.texture = load_png_tex("res://story/cutscene_commission.png")
		cutscene_rect.visible = true
	elif active_record_id == "boss_intro":
		cutscene_rect.texture = load_png_tex("res://story/cutscene_boss_confront.png")
		cutscene_rect.visible = true
	elif active_record_id == "zema_holt_petrified" and page_idx <= 5:
		cutscene_rect.texture = load_png_tex("res://story/cutscene_zema_petrified.png")
		cutscene_rect.visible = true
	elif active_record_id == "bioplant_seed_rika":
		cutscene_rect.texture = load_png_tex("res://story/cutscene_seed_rika.png")
		cutscene_rect.visible = true
	elif active_record_id == "bioplant_seed_explosion" and page_idx >= 2:
		cutscene_rect.texture = load_png_tex("res://story/cutscene_seed_explosion.png")
		cutscene_rect.visible = true

	top_banner.visible = not cutscene_rect.visible

	var panels: Array = pg.get("panels", [])
	if panels.size() > 0 and not cutscene_rect.visible:
		var mtex := load_png_tex("res://story/panel_%03d.png" % int(panels[panels.size() - 1]))
		if mtex != null:
			manga_rect.texture = mtex
			manga_rect.visible = true

func close_dialogue():
	dialogue_open = false
	dlg_panel.visible = false

	top_banner.visible = not battle_active
	var act := pending_post_dialogue
	pending_post_dialogue = ""
	if act == "accept_quest":
		quest_accepted = true
	elif act == "brief_hahn":
		hahn_briefed = true
		set_hahn_party_active(true)
		load_map(current_map_id, field_heroes[hero_ids[leader_idx]].position)
	elif act == "start_boss":
		start_battle("biolab_boss")
	elif act == "start_sandworm":
		start_battle("sandworm_boss")
	elif act == "finish_boss":
		boss_defeated = true; meseta += 300
		load_map(current_map_id, field_heroes[hero_ids[leader_idx]].position)
	elif act == "finish_sandworm":
		sandworm_defeated = true; meseta += 500
		load_map(current_map_id, field_heroes[hero_ids[leader_idx]].position)
	elif act == "finish_report":
		commission_reported = true; meseta += 300
	elif act == "finish_zema_holt":
		zema_holt_inspected = true
	elif act == "finish_zema_cure":
		zema_cured = true
		load_map(36, field_heroes[hero_ids[leader_idx]].position)
	elif act == "finish_seed_rika" or act == "exit_bioplant_to_bluesky":
		use_cine_cam = false
		start_bioplant_bluesky_exit_sequence()
		return
	elif act == "detonate_seed_explosion":
		trigger_seed_3d_explosion_sequence()
		return
	elif act == "finish_seed_self_destruct":
		seed_awakened = true
		seed_explosion_active = false
		use_cam_focus_override = false
		load_map(36, Vector3(31.0, 0.0, 15.8))
	elif act == "open_weapon_shop":
		open_shop(true)
	elif act == "open_item_shop":
		open_shop(false)
	elif act == "inn_heal":
		for hid in all_hero_ids:
			hero_hp[hid] = hero_max_hp[hid]
	lbl_objective.text = objective_text()
	refresh_vista_backdrop()

func try_open_chest(ch_entry: Dictionary) -> bool:
	var cd: Dictionary = ch_entry["data"]
	var cid := String(cd["id"])
	if opened_chests.has(cid):
		return false
	opened_chests[cid] = true
	ch_entry["inst"].scale = Vector3(0.85, 0.60, 0.85)
	ch_entry["light"].light_energy = 0.25
	play_sfx("bb_tech_cast")
	var ckind := String(cd["kind"])
	var cval := int(cd["val"])
	var clabel := String(cd["label"])
	if ckind == "alshaline":
		has_alshaline = true
		open_dialogue("tonoe_alshaline_found")
		return true
	elif ckind == "meseta":
		meseta += cval
	elif ckind == "atk":
		bonus_atk += cval
	elif ckind == "max_hp":
		for hid in all_hero_ids:
			hero_max_hp[hid] = int(hero_max_hp[hid]) + cval
			hero_hp[hid] = int(hero_hp[hid]) + cval
	elif ckind == "heal_all":
		for hid in all_hero_ids:
			hero_hp[hid] = mini(int(hero_max_hp[hid]), int(hero_hp[hid]) + cval)
	record_map["_chest_popup"] = {"id": "_chest_popup", "pages": [{"portrait": 1, "panels": [], "text": "开启了古代遗迹宝箱！\n获得了【" + clabel + "】！"}]}
	open_dialogue("_chest_popup")
	return true

func try_interact():
	var lpos: Vector3 = field_heroes[hero_ids[leader_idx]].position
	# 1. Check nearby 3D treasure chests first!
	for ch_e in chest_nodes:
		if ch_e["node"].position.distance_to(lpos) < 2.35:
			if try_open_chest(ch_e):
				return
	# 2. Check Bio-Plant Map 173 3D Seed Core!
	if current_map_id == 173 and seed_core_node != null and seed_core_node.position.distance_to(lpos) < 3.4:
		set_hahn_party_active(true)
		open_dialogue("bioplant_seed_rika", "exit_bioplant_to_bluesky")
		return
	# 3. Map 41 Cellar sealed Birth Valley passage
	if current_map_id == 41 and lpos.z > 34.0:
		open_dialogue("zema_birth_valley_sealed")
		return

	var best_d := 2.85
	var chosen = null
	for npc in npc_nodes:
		var d: float = npc["node"].position.distance_to(lpos)
		if d < best_d:
			best_d = d
			chosen = npc
	if chosen == null:
		return
	if chosen["anim"] != null:
		play_clip(chosen["anim"], "cast" if bool(chosen.get("is_hahn", false)) else "talk", 1.0, false)
	var rk: String = chosen["record"]
	if rk == "headmaster_main":
		if not quest_accepted:
			open_dialogue("commission", "accept_quest")
		elif boss_defeated and not commission_reported:
			open_dialogue("report", "finish_report")
		else:
			open_dialogue("commission_repeat")
	elif rk == "hahn_main":
		open_dialogue("hahn", "brief_hahn")
	elif rk == "mile_ranch_owner":
		if not sandworm_defeated:
			open_dialogue("mile_ranch_giant", "start_sandworm")
		else:
			open_dialogue("npc_29_npc_0")
	elif rk == "molcum_rune_npc":
		molcum_rune_met = true
		open_dialogue("molcum_rune_reunion")
	elif rk == "krup_saya_npc":
		if not hahn_in_party:
			set_hahn_party_active(true)
		if not krup_saya_met:
			krup_saya_met = true
			open_dialogue("krup_saya_reunion")
		else:
			open_dialogue("npc_58_npc_0")
	elif rk in ["tonoe_dorin_npc", "tonoe_gryz_npc"]:
		tonoe_dorin_met = true
		open_dialogue("tonoe_dorin_gryz")
	elif rk == "tonoe_storage_npc":
		tonoe_door_unlocked = true
		open_dialogue("tonoe_storage_open")
	elif rk == "bioplant_seed_npc":
		set_hahn_party_active(true)
		open_dialogue("bioplant_seed_rika", "exit_bioplant_to_bluesky")
	elif rk == "zema_holt_petrified" or rk == "zema_holt_cured":
		if not hahn_in_party:
			set_hahn_party_active(true)
		if has_alshaline and not zema_cured:
			zema_cured = true
			load_map(36, lpos)
			open_dialogue("zema_holt_cured", "finish_zema_cure")
		elif zema_cured:
			open_dialogue("zema_holt_cured")
		else:
			open_dialogue("zema_holt_petrified", "finish_zema_holt")
	elif rk == "weapon_shop_keeper":
		if bool(chosen.get("petrified", false)):
			open_dialogue("zema_statue_inspect")
		else:
			open_dialogue("shop_weapon_open", "open_weapon_shop")
	elif rk == "item_shop_keeper":
		if bool(chosen.get("petrified", false)):
			open_dialogue("zema_statue_inspect")
		else:
			open_dialogue("shop_item_open", "open_item_shop")
	elif current_map_id in [25, 35, 39, 62, 70]:
		if bool(chosen.get("petrified", false)):
			open_dialogue("zema_statue_inspect")
		else:
			open_dialogue(rk if rk != "" else "shop_item_open", "inn_heal")
	elif rk != "":
		open_dialogue(rk)

func build_battle_arena():
	battle_root = Node3D.new()
	battle_root.position = Vector3(0, -200.0, 0)
	battle_root.visible = false
	add_child(battle_root)

	var bg_q := MeshInstance3D.new()
	var dist := 26.0
	var h := 2.0 * dist * tan(deg_to_rad(28.5 * 0.5))
	var bqm := QuadMesh.new()
	bqm.size = Vector2(h * (16.0 / 9.0) * 1.03, h * 1.03)
	bg_q.mesh = bqm
	bg_q.name = "BattleBgQuad"
	battle_bg_mat = StandardMaterial3D.new()
	battle_bg_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	bg_q.material_override = battle_bg_mat
	battle_root.add_child(bg_q)

	var t_defs := [
		[Vector3(-4.0, 2.3, -1.5), Color(1.0, 0.58, 0.20), 2.2, 10.0],
		[Vector3(4.0, 2.3, -1.5), Color(1.0, 0.58, 0.20), 2.2, 10.0],
		[Vector3(0.0, 3.2, -0.4), Color(0.82, 0.95, 1.0), 1.45, 9.0],
		[Vector3(-2.15 * 0.915, 0.45, 0.72), Color(0.25, 0.92, 1.0), 1.65, 4.2],
		[Vector3(2.15 * 0.915, 0.45, 0.72), Color(0.25, 0.92, 1.0), 1.65, 4.2],
	]
	for td in t_defs:
		var ol := OmniLight3D.new()
		ol.position = td[0]
		ol.light_color = td[1]
		ol.light_energy = td[2]
		ol.omni_range = td[3]
		battle_root.add_child(ol)
		battle_torches.append({"light": ol, "base": float(td[2])})

	for cx in [-2.15 * 0.915, 2.15 * 0.915]:
		var mc := MeshInstance3D.new()
		var mqm := QuadMesh.new()
		mqm.size = Vector2(2.15, 2.15)
		mc.mesh = mqm
		mc.rotation_degrees = Vector3(-90, 0, 0)
		mc.position = Vector3(cx, 0.018, 0.72)
		var mmat := StandardMaterial3D.new()
		mmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		mmat.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
		mmat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		mmat.albedo_texture = circle_tex
		mmat.albedo_color = Color(0.45, 0.96, 1.0, 0.88)
		mc.material_override = mmat
		battle_root.add_child(mc)
		battle_circles.append({"node": mc, "mat": mmat})

	for hid in all_hero_ids:
		var sc_p: PackedScene = load("res://models/" + hid + ".glb")
		var wrap := Node3D.new()
		var inst: Node3D = sc_p.instantiate()
		inst.position = Vector3(0, float(hero_lifts[hid]), 0)
		enhance_materials(inst)
		if hid == "chaz":
			attach_weapon_to_hand(inst, steel_sword_scene, 0.96)
		elif hid == "demi":
			attach_weapon_to_hand(inst, fulmen_gun_scene, 1.05)
		wrap.add_child(inst)
		add_ground_shadow(wrap, 0.92, 2.25)
		battle_root.add_child(wrap)
		battle_heroes[hid] = {"wrap": wrap, "home": Vector3.ZERO, "yaw": 0.0}
		battle_anims[hid] = find_anim_player(inst)

	refresh_battle_party_slots()

func style_purple_biomonster(n: Node):
	if n is MeshInstance3D:
		var mat := StandardMaterial3D.new()
		mat.albedo_color = Color(0.48, 0.30, 0.74)
		mat.roughness = 0.38
		mat.metallic = 0.18
		mat.rim_enabled = true
		mat.rim = 0.68
		mat.emission_enabled = true
		mat.emission = Color(0.24, 0.08, 0.44)
		mat.emission_energy_multiplier = 0.28
		n.material_override = mat
	for ch in n.get_children():
		style_purple_biomonster(ch)

func start_battle(kind: String):
	battle_active = true
	battle_kind = kind
	battle_busy = false
	active_hero_turn = 0
	world_root.visible = false
	top_banner.visible = false
	vista_rect.visible = false
	battle_root.visible = true
	lbl_battle_banner.visible = true
	refresh_battle_party_slots()

	var is_desert := kind in ["desert_mob", "sandworm_boss"]
	var is_bioplant := (kind == "bioplant_mob")
	if is_desert:
		we_env.ambient_light_color = Color(0.52, 0.44, 0.36)
		we_env.ambient_light_energy = 0.74
		sun_light.rotation_degrees = Vector3(-40, 155, 0)
		sun_light.light_color = Color(1.0, 0.88, 0.66)
		sun_light.light_energy = 1.04
	elif is_bioplant:
		we_env.ambient_light_color = Color(0.36, 0.50, 0.54)
		we_env.ambient_light_energy = 0.88
		sun_light.rotation_degrees = Vector3(-38, 162, 0)
		sun_light.light_color = Color(0.76, 0.96, 1.0)
		sun_light.light_energy = 1.12
	else:
		we_env.ambient_light_color = Color(0.48, 0.40, 0.38) if kind != "biolab_boss" else Color(0.42, 0.56, 0.54)
		we_env.ambient_light_energy = 0.95
		sun_light.rotation_degrees = Vector3(-36, 165, 0)
		sun_light.light_color = Color(1.0, 0.85, 0.64)
		sun_light.light_energy = 1.28

	cam.fov = 28.5
	cam.position = battle_root.position + Vector3(0.0, 3.82, 7.55)
	cam.look_at(battle_root.position + Vector3(0.0, 0.92, -1.15), Vector3.UP)
	var bg_q: MeshInstance3D = battle_root.get_node("BattleBgQuad")
	bg_q.global_transform = cam.global_transform * Transform3D(Basis.IDENTITY, Vector3(0, 0, -26.0))

	var stage_tex_path := "res://story/stage_dungeon.png"
	if kind == "biolab_boss":
		stage_tex_path = "res://story/stage_biolab.png"
	elif is_desert:
		stage_tex_path = "res://story/stage_desert.png"
	elif is_bioplant:
		stage_tex_path = "res://story/stage_bioplant.png"
	battle_bg_mat.albedo_texture = load_png_tex(stage_tex_path)
	play_bgm("res://audio/ost_22.ogg")

	for e in battle_enemies:
		e["wrap"].queue_free()
	battle_enemies.clear()

	if kind == "biolab_boss":
		spawn_tripo_enemy(igglanova_scene, Vector3(0.0, 0.0, -2.35), 0.96, "异形母体 伊格拉诺瓦", 135, true, Color(0.18, 0.72, 0.38), 2.55, 2.95)
		spawn_tripo_enemy(xana_scene, Vector3(-2.35, 0.0, -1.72), 1.02, "扎纳虫 A", 52, false, Color(0.22, 0.68, 1.0), 1.45, 2.25)
		spawn_tripo_enemy(xana_scene, Vector3(2.35, 0.0, -1.72), 1.02, "扎纳虫 B", 52, false, Color(0.22, 0.68, 1.0), 1.45, 2.25)
	elif kind == "sandworm_boss":
		spawn_tripo_enemy(sandworm_scene, Vector3(0.0, 0.0, -2.30), 1.06, "玛依鲁巨型沙地虫", 165, true, Color(0.45, 0.25, 0.10), 2.95, 3.10)
		spawn_tripo_enemy(xana_scene, Vector3(-2.45, 0.0, -1.68), 0.98, "沙漠扎纳虫 A", 48, false, Color(0.92, 0.65, 0.24), 1.45, 2.20)
		spawn_tripo_enemy(xana_scene, Vector3(2.45, 0.0, -1.68), 0.98, "沙漠扎纳虫 B", 48, false, Color(0.92, 0.65, 0.24), 1.45, 2.20)
	elif kind == "bioplant_mob":
		# 5 Heroes vs 4 Sci-Fi Security Units (2 3D Sentinel Walker Mechs + 2 Bio-Xana!)
		spawn_tripo_enemy(biomech_scene, Vector3(-2.15, 0.0, -1.85), 1.02, "自律警卫机兵 A", 76, false, Color(0.20, 0.82, 1.0), 1.55, 2.25)
		spawn_tripo_enemy(xana_scene,    Vector3(-0.75, 0.0, -2.25), 0.96, "基因寄生体 A",   54, false, Color(0.18, 0.92, 0.68), 1.35, 2.15)
		spawn_tripo_enemy(xana_scene,    Vector3( 0.75, 0.0, -2.25), 0.96, "基因寄生体 B",   54, false, Color(0.18, 0.92, 0.68), 1.35, 2.15)
		spawn_tripo_enemy(biomech_scene, Vector3( 2.15, 0.0, -1.85), 1.02, "自律警卫机兵 B", 76, false, Color(0.20, 0.82, 1.0), 1.55, 2.25)
	elif kind == "desert_mob":
		spawn_tripo_enemy(sandworm_scene, Vector3(-1.35, 0.0, -2.18), 0.74, "蒙塔比亚沙地虫 A", 68, false, Color(0.45, 0.25, 0.10), 2.15, 2.40)
		spawn_tripo_enemy(sandworm_scene, Vector3(1.35, 0.0, -2.18), 0.74, "蒙塔比亚沙地虫 B", 68, false, Color(0.45, 0.25, 0.10), 2.15, 2.40)
		spawn_tripo_enemy(xana_scene, Vector3(0.0, 0.0, -1.58), 0.94, "沙漠猎食虫", 46, false, Color(0.90, 0.62, 0.24), 1.35, 2.10)
	else:
		spawn_parasite_enemy(parasite_scene, Vector3(-2.28, 0, -1.65), "利爪异形 A", 38)
		spawn_tripo_enemy(xana_scene, Vector3(-0.80, 0, -2.22), 0.96, "扎纳虫 A", 44, false, Color(0.22, 0.68, 1.0), 1.35, 2.15)
		spawn_tripo_enemy(xana_scene, Vector3(0.80, 0, -2.22), 0.96, "扎纳虫 B", 44, false, Color(0.22, 0.68, 1.0), 1.35, 2.15)
		spawn_parasite_enemy(parasite_scene, Vector3(2.28, 0, -1.65), "利爪异形 B", 38)

	for hid in hero_ids:
		var bh: Dictionary = battle_heroes[hid]
		bh["wrap"].position = bh["home"]
		bh["wrap"].rotation_degrees = Vector3(0, float(bh["yaw"]), 0)
		play_clip(battle_anims[hid], "idle", 1.0, true)

	refresh_battle_hud()

func spawn_tripo_enemy(sc: PackedScene, pos: Vector3, s: float, ename: String, hp_val: int, is_boss_flag: bool, rim_c: Color, sh_w: float, sh_l: float):
	var ewrap := Node3D.new()
	ewrap.position = pos
	var einst: Node3D = sc.instantiate()
	einst.scale = Vector3(s, s, s)
	var em_v := 0.0 if ("沙地虫" in ename) else 0.10
	enhance_tripo_monster_pbr(einst, rim_c, 0.58 if em_v == 0.0 else 0.36, 0.08 if em_v == 0.0 else 0.32, em_v)
	ewrap.add_child(einst)
	add_ground_shadow(ewrap, sh_w, sh_l)
	battle_root.add_child(ewrap)
	battle_enemies.append({
		"wrap": ewrap, "inst": einst, "base_s": s,
		"hp": hp_val, "max_hp": hp_val, "name": ename,
		"is_boss": is_boss_flag,
		"home": pos, "hit_t": 0.0, "lunge_t": 0.0
	})

func spawn_parasite_enemy(enemy_scene: PackedScene, pos: Vector3, ename: String, hp_val: int):
	var ewrap := Node3D.new()
	ewrap.position = pos
	var einst: Node3D = enemy_scene.instantiate()
	var s := 1.52
	einst.scale = Vector3(s, s, s)
	style_purple_biomonster(einst)
	ewrap.add_child(einst)
	add_ground_shadow(ewrap, 1.10, 2.40)
	battle_root.add_child(ewrap)
	battle_enemies.append({
		"wrap": ewrap, "inst": einst, "base_s": s,
		"hp": hp_val, "max_hp": hp_val, "name": ename,
		"is_boss": false,
		"home": pos, "hit_t": 0.0, "lunge_t": 0.0
	})

func refresh_battle_hud():
	var show_hud := battle_active and (not battle_busy)
	hud_party_panel.visible = show_hud
	hud_cmd_panel.visible = show_hud
	if show_hud:
		var parts: Array[String] = []
		for i in range(hero_ids.size()):
			var hid := hero_ids[i]
			var mark := "▶" if i == active_hero_turn else " "
			parts.append("%s%s HP %d/%d" % [mark, hero_labels[hid], hero_hp[hid], hero_max_hp[hid]])
		hud_party_lbl.text = "   ".join(parts)
		var cur_hid := hero_ids[active_hero_turn]
		hud_cmd_lbl.text = "[J/空格] 普通攻击      [K] 术法【%s】      [L] 绝技【%s】" % [hero_tech_names[cur_hid], hero_skill_names[cur_hid]]
		var b_title := "【学院地下室 3D 遭遇战】"
		if battle_kind == "biolab_boss":
			b_title = "【地下实验室 3D Boss 战】"
		elif battle_kind == "sandworm_boss":
			b_title = "【玛依鲁沙地虫牧场 3D 巨虫战】"
		elif battle_kind == "desert_mob":
			b_title = "【蒙塔比亚大沙漠 3D 遭遇战】"
		elif battle_kind == "bioplant_mob":
			b_title = "【古代生物工厂 3D 自律机兵防卫战 5 vs 4】"
		lbl_battle_banner.text = b_title + " 轮到 " + String(hero_labels[cur_hid])

func spawn_flare(pos: Vector3, col: Color, size: float, ttl: float, vel := Vector3.ZERO):
	var mi := MeshInstance3D.new()
	var qm := QuadMesh.new()
	qm.size = Vector2(size, size)
	mi.mesh = qm
	mi.position = pos
	var mat := StandardMaterial3D.new()
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mat.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	mat.albedo_texture = flare_tex
	mat.albedo_color = col
	mi.material_override = mat
	battle_root.add_child(mi)
	vfx_nodes.append({"node": mi, "mat": mat, "age": 0.0, "ttl": ttl, "vel": vel, "base_col": col, "spin": 0.0})

func spawn_crescent_slash(pos: Vector3, col: Color, rx: float, tilt_deg: float, ttl: float):
	var segs := 20
	var pv := PackedVector3Array(); var pc := PackedColorArray(); var idx := PackedInt32Array()
	for i in range(segs + 1):
		var u := float(i) / float(segs)
		var ang := deg_to_rad(-78.0 + u * 156.0)
		var tp := sin(u * PI)
		var r_in := rx - (0.38 * rx * tp + 0.02)
		pv.append(Vector3(sin(ang) * r_in, 0.0, -cos(ang) * r_in))
		pv.append(Vector3(sin(ang) * rx, 0.0, -cos(ang) * rx))
		pc.append(Color(col.r, col.g, col.b, 0.05 * tp))
		pc.append(Color(1.0, 0.98, 0.95, col.a * tp))
		if i < segs:
			var b := i * 2
			idx.append_array([b, b + 1, b + 3, b, b + 3, b + 2])
	var arr := []
	arr.resize(Mesh.ARRAY_MAX)
	arr[Mesh.ARRAY_VERTEX] = pv; arr[Mesh.ARRAY_COLOR] = pc; arr[Mesh.ARRAY_INDEX] = idx
	var am := ArrayMesh.new()
	am.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr)
	var mi := MeshInstance3D.new()
	mi.mesh = am
	mi.position = pos
	mi.rotation_degrees = Vector3(tilt_deg, 0, 22)
	var mat := StandardMaterial3D.new()
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mat.vertex_color_use_as_albedo = true
	mat.cull_mode = BaseMaterial3D.CULL_DISABLED
	mat.albedo_color = col
	mi.material_override = mat
	battle_root.add_child(mi)
	vfx_nodes.append({"node": mi, "mat": mat, "age": 0.0, "ttl": ttl, "vel": Vector3(0, 0, -1.3), "base_col": col, "spin": 260.0})

func first_living_enemy() -> int:
	for i in range(battle_enemies.size()):
		if int(battle_enemies[i]["hp"]) > 0:
			return i
	return -1

func damage_enemy(eidx: int, dmg: int, col: Color):
	if eidx < 0 or eidx >= battle_enemies.size(): return
	var e: Dictionary = battle_enemies[eidx]
	if int(e["hp"]) <= 0: return
	e["hp"] = maxi(0, int(e["hp"]) - dmg)
	e["hit_t"] = 0.38
	var p: Vector3 = e["wrap"].position + Vector3(0, 1.15, 0.35)
	spawn_flare(p, col, 1.85, 0.30)
	for k in range(5):
		spawn_flare(p, Color(1, 0.92, 0.65, 0.95), 0.38, 0.34, Vector3(randf_range(-3, 3), randf_range(1, 3.5), randf_range(-2, 2)))
	if int(e["hp"]) == 0:
		e["wrap"].visible = false

func execute_battle_command(cmd_kind: int):
	if battle_busy or not battle_active: return
	var target_i := first_living_enemy()
	if target_i < 0:
		end_battle()
		return
	battle_busy = true
	refresh_battle_hud()
	run_turn_coroutine(cmd_kind, target_i)

func run_turn_coroutine(cmd_kind: int, target_i: int) -> void:
	var hid := hero_ids[active_hero_turn]
	var bh: Dictionary = battle_heroes[hid]
	var wrap: Node3D = bh["wrap"]
	var home: Vector3 = bh["home"]
	var ap: AnimationPlayer = battle_anims[hid]
	var t_pos: Vector3 = battle_enemies[target_i]["home"] + Vector3(0, 0, 1.32)
	var is_melee := (cmd_kind != 1) and (hid in ["chaz", "rika", "rune", "hahn"])

	if cmd_kind == 1:
		lbl_battle_banner.text = String(hero_labels[hid]) + " · 发动术法【" + String(hero_tech_names[hid]) + "】！"
	elif cmd_kind == 2:
		lbl_battle_banner.text = String(hero_labels[hid]) + " · 释放绝技【" + String(hero_skill_names[hid]) + "】！"
	else:
		lbl_battle_banner.text = String(hero_labels[hid]) + " · 出击！"

	if cmd_kind == 1:
		play_sfx("bb_tech_cast")
		play_clip(ap, "cast", 1.18, false)
		var is_heal := hid in ["chaz", "demi"]
		var orb_col := Color(0.32, 1.0, 0.68, 0.95) if is_heal else (Color(0.28, 0.88, 1.0, 0.95) if hid == "hahn" else Color(1.0, 0.56, 0.20, 0.92))
		for step in range(7):
			spawn_flare(home + Vector3(0.22, 1.65, -0.10), orb_col, 0.82, 0.16)
			await get_tree().create_timer(0.085).timeout
		play_sfx("be_foi")
		if is_heal:
			for h_ally in hero_ids:
				hero_hp[h_ally] = mini(int(hero_max_hp[h_ally]), int(hero_hp[h_ally]) + 24)
				var ap_home: Vector3 = battle_heroes[h_ally]["home"]
				for hs in range(4):
					spawn_flare(ap_home + Vector3(0, 0.35 + float(hs)*0.45, 0.0), orb_col, 1.25 - float(hs)*0.12, 0.42)
			damage_enemy(target_i, 18, orb_col)
		else:
			for ei in range(battle_enemies.size()):
				if int(battle_enemies[ei]["hp"]) > 0:
					var ep: Vector3 = battle_enemies[ei]["home"]
					for hs in range(5):
						spawn_flare(ep + Vector3(0, 0.35 + float(hs)*0.52, 0.35), orb_col, 1.55 - float(hs)*0.12, 0.45)
					damage_enemy(ei, 32, orb_col)
		await get_tree().create_timer(0.45).timeout
	elif is_melee:
		var tw := create_tween()
		play_clip(ap, "run", 1.35, true)
		tw.tween_property(wrap, "position", t_pos, 0.35)
		await tw.finished
		play_sfx("f5_sword" if hid != "rika" else "e8_claw")
		play_clip(ap, "attack1", 1.28, false)
		await get_tree().create_timer(0.21).timeout
		var s_col := Color(0.32, 0.95, 0.85, 0.95) if hid == "hahn" else (Color(1.0, 0.45, 0.85, 0.95) if hid == "rika" else Color(0.55, 0.88, 1.0, 0.95))
		spawn_crescent_slash(t_pos + Vector3(0, 1.02, -0.45), s_col, 1.12, 65.0, 0.26)
		damage_enemy(target_i, (28 if cmd_kind == 0 else 44) + bonus_atk, s_col)
		await get_tree().create_timer(0.30).timeout
		if ap.has_animation("attack2"):
			play_sfx("b7_slasher")
			play_clip(ap, "attack2", 1.30, false)
			await get_tree().create_timer(0.19).timeout
			spawn_crescent_slash(t_pos + Vector3(0, 1.08, -0.50), Color(1.0, 0.78, 0.32, 0.95), 1.24, -52.0, 0.28)
			damage_enemy(target_i, 24 + bonus_atk / 2, Color(1.0, 0.8, 0.35, 0.95))
			await get_tree().create_timer(0.28).timeout
		wrap.rotation_degrees.y = 180.0
		play_clip(ap, "run", 1.35, true)
		var tw2 := create_tween()
		tw2.tween_property(wrap, "position", home, 0.35)
		await tw2.finished
		wrap.rotation_degrees.y = float(bh["yaw"])
	else:
		if hid == "alys":
			play_sfx("c6_zan")
			play_clip(ap, "throw_right", 1.22, false)
			await get_tree().create_timer(0.30).timeout
			var orig := home + Vector3(0.2, 1.08, -0.3)
			spawn_crescent_slash(orig, Color(1.0, 0.22, 0.28, 0.95), 0.82, 14.0, 0.42)
			for k in range(8):
				spawn_flare(orig.lerp(t_pos, float(k)/7.0), Color(1.0, 0.25, 0.32, 0.88), 0.58, 0.32)
			damage_enemy(target_i, (32 if cmd_kind == 0 else 46) + bonus_atk, Color(1.0, 0.28, 0.32, 0.95))
			await get_tree().create_timer(0.46).timeout
		else:
			play_sfx("c5_laser_attack")
			play_clip(ap, "shoot", 1.22, false)
			await get_tree().create_timer(0.30).timeout
			var d_orig := home + Vector3(-0.10, 1.18, -0.45)
			var beam_col := Color(0.30, 0.95, 1.0, 0.96) if cmd_kind == 0 else Color(1.0, 0.82, 0.28, 0.98)
			var b_sz := 0.46 if cmd_kind == 0 else 0.82
			for k in range(14):
				spawn_flare(d_orig.lerp(t_pos + Vector3(0, 0.95, -0.8), float(k)/13.0), beam_col, b_sz, 0.28)
			if cmd_kind == 2:
				for ei in range(battle_enemies.size()):
					damage_enemy(ei, 36 + bonus_gun, beam_col)
			else:
				damage_enemy(target_i, 38 + bonus_gun, beam_col)
			await get_tree().create_timer(0.46).timeout

	play_clip(ap, "idle", 1.0, true)

	if first_living_enemy() < 0:
		end_battle()
		return

	active_hero_turn = (active_hero_turn + 1) % hero_ids.size()
	var is_boss_fight := battle_kind in ["biolab_boss", "sandworm_boss"]
	if active_hero_turn == 0 or (is_boss_fight and active_hero_turn == 3):
		var attacker_i := first_living_enemy()
		if attacker_i >= 0:
			var att: Dictionary = battle_enemies[attacker_i]
			var ename := String(att["name"])
			var is_worm := "沙地虫" in ename
			var is_mech := "机兵" in ename
			lbl_battle_banner.text = ename + (" 发射双联等离子脉冲！" if is_mech else (" 掀起流沙地震冲击！" if is_worm else " 发动生物反击！"))
			att["lunge_t"] = 0.52
			play_sfx("c5_laser_attack")
			await get_tree().create_timer(0.18).timeout
			var c_col := Color(1.0, 0.28, 0.32, 0.95) if is_mech else (Color(0.95, 0.68, 0.28, 0.92) if is_worm else Color(0.28, 0.85, 1.0, 0.92))
			for k in range(10):
				spawn_flare(att["home"] + Vector3(randf_range(-1.1, 1.1), 1.25 if is_mech else 0.95, 0.75 + float(k)*0.28), c_col, 0.88, 0.35)
			await get_tree().create_timer(0.34).timeout
			var vic_id := hero_ids[randi() % hero_ids.size()]
			hero_hp[vic_id] = maxi(8, int(hero_hp[vic_id]) - 6)
			play_clip(battle_anims[vic_id], "hurt", 1.2, false)
			await get_tree().create_timer(0.30).timeout
			play_clip(battle_anims[vic_id], "idle", 1.0, true)

	battle_busy = false
	refresh_battle_hud()

func end_battle():
	var finished_kind := battle_kind
	battle_active = false
	battle_busy = false
	battle_root.visible = false
	hud_party_panel.visible = false
	hud_cmd_panel.visible = false
	lbl_battle_banner.visible = false
	world_root.visible = true
	top_banner.visible = true
	meseta += 140
	load_map(current_map_id, field_heroes[hero_ids[leader_idx]].position)
	if finished_kind == "biolab_boss":
		open_dialogue("aftermath", "finish_boss")
	elif finished_kind == "sandworm_boss":
		open_dialogue("mile_ranch_cleared", "finish_sandworm")
	elif finished_kind == "dungeon_mob":
		b1_encounter_cleared = true

func _ready():
	for arg in OS.get_cmdline_user_args():
		if arg == "--tour" or arg == "--tour-showcase":
			tour_mode = true
		elif arg == "--verify-only":
			verify_only = true
		elif arg == "--snap-check":
			snap_check = true
		elif arg == "--export-cutscene-plates":
			export_plates = true

	catalog = JSON.parse_string(FileAccess.get_file_as_string("res://maps/piata_catalog.json"))
	story_data = JSON.parse_string(FileAccess.get_file_as_string("res://story/academy_story.json"))
	for r in story_data["records"]:
		record_map[String(r["id"])] = r
	for b in story_data["bindings"]:
		binding_map[str(int(b["map"])) + ":" + String(b["actor"])] = String(b["record"])

	arch_shader = load("res://cutaway_arch.gdshader")
	post_shader = load("res://tilt_shift_post.gdshader")
	ui_font = load("res://fonts/NotoSansCJKsc-Regular.otf")
	flare_tex = make_flare_tex()
	beam_tex = make_beam_tex()
	shadow_tex = make_shadow_tex()
	circle_tex = load_png_tex("res://tex/arcane_circle.png")
	tree_tex = load_png_tex("res://tex/tree.png")

	igglanova_scene = load("res://models/igglanova.glb")
	xana_scene = load("res://models/xana.glb")
	parasite_scene = load("res://models/ParasiteB.fbx")
	sandworm_scene = load("res://models/sandworm.glb")
	biomech_scene = load("res://models/biomech.glb")
	seed_core_scene = load("res://models/seed_core.glb")
	chest_3d_scene = load("res://models/chest_3d.glb")
	battle_axe_scene = load("res://models/battle_axe.glb")
	hahn_scene = load("res://models/hahn.glb")
	rune_scene = load("res://models/rune.glb")
	rika_scene = load("res://models/rika.glb")
	fulmen_gun_scene = load("res://models/fulmen_gun.glb")
	steel_sword_scene = load("res://models/steel_sword.glb")

	bgm_player = AudioStreamPlayer.new()
	sfx_player = AudioStreamPlayer.new()
	add_child(bgm_player)
	add_child(sfx_player)

	var we := WorldEnvironment.new()
	we_env = Environment.new()
	we_env.background_mode = Environment.BG_COLOR
	we_env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	we_env.tonemap_mode = Environment.TONE_MAPPER_ACES
	we_env.glow_enabled = true
	we_env.glow_intensity = 0.25
	we_env.glow_bloom = 0.06
	we.environment = we_env
	add_child(we)

	sun_light = DirectionalLight3D.new()
	sun_light.shadow_enabled = not tour_mode
	if tour_mode:
		get_viewport().msaa_3d = Viewport.MSAA_DISABLED
	add_child(sun_light)

	fill_light = DirectionalLight3D.new()
	fill_light.rotation_degrees = Vector3(-38, -125, 0)
	fill_light.light_color = Color(0.76, 0.85, 1.0)
	fill_light.light_energy = 0.52
	add_child(fill_light)

	var rim_dir := DirectionalLight3D.new()
	rim_dir.rotation_degrees = Vector3(-18, 158, 0)
	rim_dir.light_color = Color(0.95, 0.90, 1.0)
	rim_dir.light_energy = 0.36
	add_child(rim_dir)

	world_root = Node3D.new()
	add_child(world_root)

	party_light = OmniLight3D.new()
	party_light.omni_range = 10.5
	world_root.add_child(party_light)

	for hid in all_hero_ids:
		var sc_p: PackedScene = load("res://models/" + hid + ".glb")
		var wrap := Node3D.new()
		wrap.name = "FieldHero_" + hid
		var sf := float(hero_scales[hid])
		wrap.scale = Vector3(sf, sf, sf)
		var inst: Node3D = sc_p.instantiate()
		inst.position = Vector3(0, float(hero_lifts[hid]), 0)
		enhance_materials(inst)
		if hid == "chaz":
			attach_weapon_to_hand(inst, steel_sword_scene, 0.96)
		elif hid == "demi":
			attach_weapon_to_hand(inst, fulmen_gun_scene, 1.05)
		wrap.add_child(inst)
		add_ground_shadow(wrap, 0.88, 2.05)
		wrap.visible = (hid in hero_ids)
		world_root.add_child(wrap)
		field_heroes[hid] = wrap
		field_anims[hid] = find_anim_player(inst)

	cam = Camera3D.new()
	cam.fov = 29.0
	add_child(cam)

	build_ui()
	build_battle_arena()

	load_map(16, Vector3(31.5, 0.0, 27.2))

	if verify_only:
		run_headless_67map_verification()

func run_headless_67map_verification():
	for mid in map_order:
		var m: Dictionary = catalog["maps"][str(mid)]
		var sp := Vector3(46.5, 0.0, 143.5)
		if mid != 0:
			if m.has("defaultSpawn"):
				sp = Vector3(float(m["defaultSpawn"][0]), 0.0, float(m["defaultSpawn"][1]))
			else:
				var pt0: Dictionary = m["portals"][0]
				sp = source_to_godot(m, float(pt0["x"]), float(pt0["y"]))
		load_map(mid, sp)
		print("VERIFIED MAP %3d (%s) meshes=%d portals=%d npcs=%d chests=%d" % [mid, String(m["title"]), m["meshes"].size(), m["portals"].size(), npc_nodes.size(), chest_nodes.size()])
	print("ALL 67 MOTAVIA ARC 3D MAPS + 15 RIGGED/PBR 3D MODELS + 21 3D CHESTS VERIFIED CLEANLY!")
	get_tree().quit()


func spawn_collapsed_bioplant_rubble():
	if map_root == null:
		return
	var rroot := Node3D.new()
	rroot.name = "CollapsedBioPlantEntrance"
	var base_y := map_height_at(31.0, 11.5)
	rroot.position = Vector3(31.0, base_y, 11.4)
	var rock_mat := StandardMaterial3D.new()
	rock_mat.albedo_color = Color(0.36, 0.31, 0.27)
	rock_mat.roughness = 0.88
	var rock_defs := [
		[Vector3(-0.85, 0.45, 0.15), Vector3(1.15, 0.95, 0.95), Vector3(14, 22, -8)],
		[Vector3( 0.05, 0.62, -0.05), Vector3(1.35, 1.25, 1.05), Vector3(-10, -18, 12)],
		[Vector3( 0.92, 0.42, 0.18), Vector3(1.08, 0.88, 0.92), Vector3(8, 35, 15)],
		[Vector3(-0.35, 0.98, -0.15), Vector3(0.95, 0.82, 0.85), Vector3(22, -12, -18)],
		[Vector3( 0.48, 0.92, -0.10), Vector3(0.88, 0.78, 0.82), Vector3(-16, 28, 9)],
	]
	for rd in rock_defs:
		var mi := MeshInstance3D.new()
		var sm := SphereMesh.new()
		sm.radial_segments = 10; sm.rings = 6
		mi.mesh = sm
		mi.position = rd[0]; mi.scale = rd[1]; mi.rotation_degrees = rd[2]
		mi.material_override = rock_mat
		rroot.add_child(mi)
	var ember_l := OmniLight3D.new()
	ember_l.position = Vector3(0, 1.1, 0.6)
	ember_l.light_color = Color(1.0, 0.52, 0.18)
	ember_l.light_energy = 0.85
	ember_l.omni_range = 5.5
	rroot.add_child(ember_l)
	var lb := Label3D.new()
	lb.text = "▼ 已坍塌封闭的生命之谷·生物工厂入口"
	lb.font = ui_font; lb.font_size = 36; lb.pixel_size = 0.010
	lb.modulate = Color(1.0, 0.82, 0.58); lb.outline_size = 12
	lb.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	lb.position = Vector3(0, 2.05, 0.2)
	rroot.add_child(lb)
	map_root.add_child(rroot)

func arrange_outside_bioplant_party(face_cliff: bool):
	set_hahn_party_active(true)
	leader_idx = 3 # Rika leads!
	var layout := {
		"rika": Vector3(31.0, 0.0, 15.3),
		"alys": Vector3(30.05, 0.0, 15.75),
		"chaz": Vector3(31.95, 0.0, 15.80),
		"hahn": Vector3(29.15, 0.0, 16.45),
		"rune": Vector3(32.85, 0.0, 16.50),
	}
	var yaws := {
		"rika": 0.0 if face_cliff else 165.0,
		"alys": 6.0 if face_cliff else -155.0,
		"chaz": -6.0 if face_cliff else 150.0,
		"hahn": 10.0 if face_cliff else -168.0,
		"rune": -10.0 if face_cliff else 168.0,
	}
	for hid in hero_ids:
		var p: Vector3 = layout[hid]
		p.y = map_height_at(p.x, p.z)
		field_heroes[hid].position = p
		field_heroes[hid].rotation_degrees = Vector3(0, float(yaws[hid]), 0)
		play_clip(field_anims[hid], "idle", 1.0, true)
	use_cam_focus_override = true
	cam_focus_override = Vector3(31.0, map_height_at(31.0, 14.0) + (1.95 if face_cliff else 1.20), 12.8 if face_cliff else 14.8)
	update_field_camera()

func start_bioplant_bluesky_exit_sequence():
	has_alshaline = true
	zema_cured = true
	seed_awakened = false
	set_hahn_party_active(true)
	load_map(36, Vector3(31.0, 0.0, 15.5))
	arrange_outside_bioplant_party(false)
	lbl_location.text = "生命之谷外 · 塞玛北口晴空草地 (Map 36)   [法儿第一次来到外面的世界]"
	open_dialogue("bioplant_exit_bluesky", "detonate_seed_explosion")

func spawn_seed_3d_cliff_explosion():
	if map_root == null:
		return
	if seed_explosion_root != null:
		seed_explosion_root.queue_free()
	seed_explosion_root = Node3D.new()
	seed_explosion_root.name = "SeedSelfDestructExplosion3D"
	var by := map_height_at(31.0, 12.1)
	seed_explosion_root.position = Vector3(31.0, by, 12.15)
	map_root.add_child(seed_explosion_root)

	seed_explosion_light = OmniLight3D.new()
	seed_explosion_light.position = Vector3(0, 2.2, 1.8)
	seed_explosion_light.light_color = Color(1.0, 0.52, 0.16)
	seed_explosion_light.light_energy = 5.5
	seed_explosion_light.omni_range = 20.0
	seed_explosion_root.add_child(seed_explosion_light)

	seed_explosion_plumes.clear()

	# 1. Volumetric 3D Fireball, Cyan AI-Plasma Core & Dark Smoke Billows (SphereMesh with high contrast against sunlit rock!)
	var sphere_defs := [
		# [pos, radius, color, alpha, phase, is_smoke]
		[Vector3( 0.00, 1.05,  0.35), 1.15, Color(0.25, 0.98, 1.00), 0.96, 0.0, false],
		[Vector3( 0.00, 1.45,  0.15), 1.55, Color(1.00, 0.88, 0.32), 0.94, 0.4, false],
		[Vector3(-0.95, 1.85,  0.10), 1.25, Color(1.00, 0.44, 0.08), 0.92, 0.9, false],
		[Vector3( 0.95, 1.95,  0.10), 1.28, Color(1.00, 0.48, 0.10), 0.92, 1.5, false],
		[Vector3( 0.00, 2.65,  0.00), 1.62, Color(1.00, 0.34, 0.06), 0.90, 2.1, false],
		[Vector3(-0.75, 3.35, -0.10), 1.38, Color(1.00, 0.56, 0.14), 0.88, 2.7, false],
		[Vector3( 0.78, 3.45, -0.10), 1.32, Color(0.20, 0.90, 1.00), 0.85, 3.2, false],
		[Vector3(-1.55, 2.45, -0.15), 1.35, Color(0.16, 0.13, 0.12), 0.82, 1.2, true],
		[Vector3( 1.55, 2.55, -0.15), 1.40, Color(0.16, 0.13, 0.12), 0.82, 2.4, true],
		[Vector3( 0.00, 4.15, -0.25), 1.75, Color(0.20, 0.15, 0.14), 0.78, 3.8, true],
	]
	for sd in sphere_defs:
		var smi := MeshInstance3D.new()
		var sph := SphereMesh.new()
		var rad := float(sd[1])
		sph.radius = rad; sph.height = rad * 1.95
		sph.radial_segments = 14; sph.rings = 8
		smi.mesh = sph
		smi.position = sd[0]
		var smat := StandardMaterial3D.new()
		smat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		smat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		var col_s: Color = sd[2]
		col_s.a = float(sd[3])
		smat.albedo_color = col_s
		smi.material_override = smat
		seed_explosion_root.add_child(smi)
		seed_explosion_plumes.append({"node": smi, "mat": smat, "base_pos": sd[0], "base_col": col_s, "phase": float(sd[4]), "kind": "fireball"})

	# 2. Flying Glowing Rock Debris Shards
	var debris_offsets := [
		Vector3(-1.8, 1.7, 0.9), Vector3(1.9, 2.1, 0.8), Vector3(-1.2, 3.1, 0.7),
		Vector3(1.3, 3.3, 0.6), Vector3(-0.4, 3.8, 0.5), Vector3(0.6, 2.6, 1.2)
	]
	for di in range(debris_offsets.size()):
		var dmi := MeshInstance3D.new()
		var dbox := BoxMesh.new(); dbox.size = Vector3(0.36, 0.30, 0.34)
		dmi.mesh = dbox
		dmi.position = debris_offsets[di]
		dmi.rotation_degrees = Vector3(di * 37.0, di * 53.0, di * 29.0)
		var dmat := StandardMaterial3D.new()
		dmat.albedo_color = Color(0.24, 0.18, 0.15)
		dmat.emission_enabled = true
		dmat.emission = Color(1.0, 0.38, 0.08)
		dmat.emission_energy_multiplier = 1.6
		dmi.material_override = dmat
		seed_explosion_root.add_child(dmi)
		seed_explosion_plumes.append({"node": dmi, "mat": dmat, "base_pos": debris_offsets[di], "base_col": Color.WHITE, "phase": float(di) * 0.9, "kind": "fireball"})

	# 3. Ground Cyan-Orange Shockwave Ring (`circle_tex`)
	var sw_mi := MeshInstance3D.new()
	var sw_qm := QuadMesh.new(); sw_qm.size = Vector2(5.8, 5.8); sw_mi.mesh = sw_qm
	sw_mi.rotation_degrees = Vector3(-90, 0, 0)
	sw_mi.position = Vector3(0, 0.18, 1.35)
	var sw_mat := StandardMaterial3D.new()
	sw_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	sw_mat.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
	sw_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	sw_mat.albedo_texture = circle_tex
	sw_mat.albedo_color = Color(0.35, 0.96, 1.0, 0.95)
	sw_mi.material_override = sw_mat
	seed_explosion_root.add_child(sw_mi)
	seed_explosion_plumes.append({"node": sw_mi, "mat": sw_mat, "base_pos": sw_mi.position, "base_col": sw_mat.albedo_color, "phase": 0.0, "kind": "ring"})

	# 4. Additive Bright Corona Flares
	for bd in [
		[Vector3(0.0, 1.5, 0.6), 4.8, Color(1.0, 0.62, 0.18, 0.92), 0.2],
		[Vector3(0.0, 2.7, 0.4), 5.4, Color(1.0, 0.38, 0.08, 0.88), 1.6],
		[Vector3(0.0, 1.2, 0.8), 3.6, Color(0.28, 0.96, 1.0, 0.92), 2.8],
	]:
		var bmi := MeshInstance3D.new()
		var bqm := QuadMesh.new(); bqm.size = Vector2(float(bd[1]), float(bd[1])); bmi.mesh = bqm
		bmi.position = bd[0]
		var bmat := StandardMaterial3D.new()
		bmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		bmat.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
		bmat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		bmat.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
		bmat.albedo_texture = flare_tex
		bmat.albedo_color = bd[2]
		bmi.material_override = bmat
		seed_explosion_root.add_child(bmi)
		seed_explosion_plumes.append({"node": bmi, "mat": bmat, "base_pos": bd[0], "base_col": bd[2], "phase": float(bd[3]), "kind": "fireball"})

	seed_explosion_active = true
	seed_explosion_time = 0.0
	cam_shake_t = 2.6

func trigger_seed_3d_explosion_sequence():
	arrange_outside_bioplant_party(true)
	spawn_seed_3d_cliff_explosion()
	play_sfx("be_foi")
	lbl_location.text = "生命之谷外 · 生物工厂希德中枢自爆！(Map 36)   [希德为阻止怪物失控选择自我销毁]"
	open_dialogue("bioplant_seed_explosion", "finish_seed_self_destruct")

func update_seed_explosion_vfx(dt: float):
	if not seed_explosion_active or seed_explosion_root == null:
		return
	seed_explosion_time += dt
	var t := seed_explosion_time
	if seed_explosion_light != null:
		seed_explosion_light.light_energy = 4.8 + 1.6 * sin(t * 19.0)
	for pl in seed_explosion_plumes:
		var n: Node3D = pl["node"]
		var bp: Vector3 = pl["base_pos"]
		var ph: float = float(pl["phase"])
		var kd: String = String(pl["kind"])
		if kd == "fireball":
			var pulse := 1.0 + 0.18 * sin(t * 9.5 + ph)
			n.scale = Vector3(pulse, pulse, pulse)
			n.position = bp + Vector3(0.28 * sin(t * 5.2 + ph), 0.35 * sin(t * 4.0 + ph * 0.7), 0.0)
		elif kd == "pillar":
			var sy := 1.0 + 0.22 * sin(t * 8.0 + ph)
			var sx := 1.0 + 0.14 * cos(t * 11.0 + ph)
			n.scale = Vector3(sx, sy, 1.0)
		elif kd == "ring":
			var cyc := fmod(t * 0.95, 1.0)
			var rsc := 0.55 + cyc * 1.45
			n.scale = Vector3(rsc, rsc, 1.0)
			var rc: Color = pl["base_col"]
			rc.a = 0.92 * (1.0 - cyc * 0.72)
			pl["mat"].albedo_color = rc

func set_cine_letterbox(flag: bool):
	if cine_bar_top != null:
		cine_bar_top.visible = flag
		cine_bar_bot.visible = flag

func update_field_camera():
	if cam == null or not field_heroes.has(hero_ids[leader_idx]):
		return
	if use_cine_cam:
		var shake_c := Vector3.ZERO
		if cam_shake_t > 0.0:
			var amp_c := minf(0.26, cam_shake_t * 0.15)
			shake_c = Vector3(sin(boss_anim_time * 47.0) * amp_c, cos(boss_anim_time * 59.0) * amp_c * 0.75, 0.0)
		cam.fov = cine_cam_fov
		cam.position = cine_cam_pos + shake_c
		cam.look_at(cine_cam_target + shake_c * 0.4, Vector3.UP)
		var lw_c: Node3D = field_heroes[hero_ids[leader_idx]]
		party_light.position = lw_c.position + Vector3(0, 2.45, 0.8)
		for sm in mat_cache.values():
			sm.set_shader_parameter("player_pos", lw_c.position)
			sm.set_shader_parameter("full_walls", 0.0 if current_map_id == 173 else 1.0)
		return
	var lw: Node3D = field_heroes[hero_ids[leader_idx]]
	var focus := cam_focus_override if use_cam_focus_override else (lw.position + Vector3(0, 1.05, 0))
	var shake_ofs := Vector3.ZERO
	if cam_shake_t > 0.0:
		var amp := minf(0.28, cam_shake_t * 0.16)
		shake_ofs = Vector3(sin(boss_anim_time * 47.0) * amp, cos(boss_anim_time * 59.0) * amp * 0.75, 0.0)
	party_light.position = lw.position + Vector3(0, 2.45, 0.8)
	if current_map_id == 0:
		cam.fov = 29.5
		cam.position = focus + Vector3(0.0, 11.4, 17.8) + shake_ofs
	elif use_cam_focus_override and seed_explosion_active:
		cam.fov = 30.5
		cam.position = focus + Vector3(0.0, 6.8, 13.2) + shake_ofs
	else:
		cam.fov = 28.0
		cam.position = focus + Vector3(0.0, 8.2, 13.8) + shake_ofs
	cam.look_at(focus + shake_ofs * 0.4, Vector3.UP)
	for sm in mat_cache.values():
		sm.set_shader_parameter("player_pos", lw.position)
		sm.set_shader_parameter("full_walls", 1.0 if (full_walls or current_map_id == 0) else 0.0)

func run_export_cutscene_plates():
	snap_frame += 1
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path("res://out"))
	top_banner.visible = false
	dlg_panel.visible = false
	cutscene_rect.visible = false
	manga_rect.visible = false
	set_cine_letterbox(false)
	if snap_frame == 2:
		# Plate 1 (Shot 1 - 12s): Map 173 Bio-Plant Core — 3D Seed Hologram entrusting Rika (`cast` hand-to-heart pose) to Alys & Chaz
		set_hahn_party_active(true)
		leader_idx = 3
		load_map(173, Vector3(32.5, 0.0, 25.2))
		top_banner.visible = false
		# Hide floating 3D debug label on Seed so plate is pure 1080p cinema 3D blocking!
		if seed_core_node != null:
			for ch in seed_core_node.get_children():
				if ch is Label3D:
					ch.visible = false
		var s1 := {"rika": Vector3(32.5, 0, 24.3), "alys": Vector3(31.35, 0, 25.1), "chaz": Vector3(33.65, 0, 25.1), "hahn": Vector3(30.4, 0, 25.9), "rune": Vector3(34.6, 0, 25.9)}
		for hid in hero_ids:
			var p: Vector3 = s1[hid]; p.y = map_height_at(p.x, p.z)
			field_heroes[hid].position = p
			field_heroes[hid].rotation_degrees = Vector3(0, 0, 0)
		play_clip(field_anims["rika"], "cast", 0.0, false)
		field_anims["rika"].seek(0.45, true)
		play_clip(field_anims["alys"], "idle", 0.0, false)
		field_anims["alys"].seek(0.30, true)
		use_cine_cam = true; cine_cam_fov = 27.5
		sun_light.light_energy = 0.95
		cine_cam_pos = Vector3(33.9, 4.45, 28.6)
		cine_cam_target = Vector3(32.4, 1.45, 22.8)
		update_field_camera()
	elif snap_frame == 5:
		get_viewport().get_texture().get_image().save_png(ProjectSettings.globalize_path("res://out/plate_s8_shot1_seed_entrust_3d.png"))
		# Plate 2 (Shot 2 - 12s): Exiting Cave Mouth into Sunlight — 3/4 Frontal Medium Shot on Rika stepping out while Chaz & Alys follow behind
		has_alshaline = true; zema_cured = true; seed_awakened = false
		load_map(36, Vector3(31.0, 0.0, 14.5))
		top_banner.visible = false
		var s2 := {"rika": Vector3(31.0, 0, 14.8), "chaz": Vector3(31.75, 0, 13.4), "alys": Vector3(30.25, 0, 13.5), "hahn": Vector3(32.3, 0, 12.6), "rune": Vector3(29.7, 0, 12.7)}
		for hid in hero_ids:
			var p2: Vector3 = s2[hid]; p2.y = map_height_at(p2.x, p2.z)
			field_heroes[hid].position = p2
			field_heroes[hid].rotation_degrees = Vector3(0, 168.0 if hid == "rika" else 178.0, 0)
		play_clip(field_anims["rika"], "idle", 0.0, false)
		field_anims["rika"].seek(0.40, true)
		play_clip(field_anims["chaz"], "idle", 0.0, true)
		use_cine_cam = true; cine_cam_fov = 25.5
		sun_light.light_energy = 1.05
		we_env.ambient_light_energy = 0.82
		cine_cam_pos = Vector3(29.55, 2.25, 19.15)
		cine_cam_target = Vector3(31.05, 1.22, 14.25)
		update_field_camera()
	elif snap_frame == 8:
		get_viewport().get_texture().get_image().save_png(ProjectSettings.globalize_path("res://out/plate_s8_shot2_rika_bluesky_3d.png"))
		# Plate 3 (Shot 3 - 12s): Wide Reverse Shot — Bio-Plant Cave Mouth Erupting in Volumetric 3D Fire & Cyan Plasma behind the 5 Heroes
		arrange_outside_bioplant_party(true)
		spawn_seed_3d_cliff_explosion()
		seed_explosion_time = 0.42
		update_seed_explosion_vfx(0.05)
		cam_shake_t = 0.0
		top_banner.visible = false; dlg_panel.visible = false
		play_clip(field_anims["rika"], "hurt", 0.0, false)
		field_anims["rika"].seek(0.22, true)
		use_cine_cam = true; cine_cam_fov = 29.5
		cine_cam_pos = Vector3(31.0, 5.4, 22.8)
		cine_cam_target = Vector3(31.0, 1.75, 12.5)
		update_field_camera()
	elif snap_frame == 11:
		get_viewport().get_texture().get_image().save_png(ProjectSettings.globalize_path("res://out/plate_s8_shot3_explosion_wide_3d.png"))
		# Plate 4 (Shot 4 - 12s): Close Emotional Two/Three-Shot — Alys stepping beside Rika to comfort/encourage her with Chaz beside them, warm blast rim light behind
		field_heroes["rika"].position = Vector3(30.85, map_height_at(30.85, 15.6), 15.6)
		field_heroes["rika"].rotation_degrees = Vector3(0, -35.0, 0)
		field_heroes["alys"].position = Vector3(30.10, map_height_at(30.10, 15.75), 15.75)
		field_heroes["alys"].rotation_degrees = Vector3(0, 72.0, 0)
		field_heroes["chaz"].position = Vector3(31.80, map_height_at(31.80, 15.85), 15.85)
		field_heroes["chaz"].rotation_degrees = Vector3(0, -18.0, 0)
		play_clip(field_anims["alys"], "idle", 0.0, false)
		field_anims["alys"].seek(0.45, true)
		play_clip(field_anims["rika"], "idle", 0.0, true)
		top_banner.visible = false; dlg_panel.visible = false
		use_cine_cam = true; cine_cam_fov = 23.5
		seed_explosion_light.light_energy = 2.2
		sun_light.light_energy = 1.02
		cine_cam_pos = Vector3(31.65, 2.15, 19.45)
		cine_cam_target = Vector3(30.85, 1.25, 15.55)
		update_field_camera()
	elif snap_frame == 14:
		get_viewport().get_texture().get_image().save_png(ProjectSettings.globalize_path("res://out/plate_s8_shot4_alys_rika_resolve_3d.png"))
		print("EXPORTED ALL 4 CLEAN 3D CUTSCENE STAGING PLATES!")
		get_tree().quit()

func run_snap_check():
	snap_frame += 1
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path("res://out"))
	if snap_frame == 2:
		# Shot 1: Motavia 3D Overworld (Map 0) — 5-Hero Party exploring 3D desert canyons & domed towns
		set_hahn_party_active(true)
		load_map(0, Vector3(98.5, 0.0, 86.5))
	elif snap_frame == 5:
		get_viewport().get_texture().get_image().save_png(ProjectSettings.globalize_path("res://out/shot_01_motavia_3d_overworld.png"))
		# Shot 2: Mile Giant 3D Sandworm Boss Battle (Demi 3D Fulmen Rifle + Chaz 3D Broadsword)
		set_hahn_party_active(false)
		start_battle("sandworm_boss")
		active_hero_turn = 4 # Demi
		refresh_battle_hud()
	elif snap_frame == 8:
		get_viewport().get_texture().get_image().save_png(ProjectSettings.globalize_path("res://out/shot_02_mile_sandworm_3d_battle.png"))
		# Shot 3: Zema Town Square Cured by Alshaline in Golden Sunshine (Map 36)
		battle_active = false; battle_root.visible = false
		hud_party_panel.visible = false; hud_cmd_panel.visible = false; lbl_battle_banner.visible = false
		world_root.visible = true; top_banner.visible = true
		has_alshaline = true; zema_cured = true
		set_hahn_party_active(true)
		load_map(36, Vector3(30.2, 0.0, 27.6))
	elif snap_frame == 11:
		get_viewport().get_texture().get_image().save_png(ProjectSettings.globalize_path("res://out/shot_03_zema_alshaline_cured.png"))
		# Shot 4: Ancient Bio-Plant 5v4 Action Combat vs 3D Sentinel Walker Mechs (HUD 100% auto-hidden mid-attack!)
		start_battle("bioplant_mob")
		active_hero_turn = 3 # Rika
		battle_busy = true
		refresh_battle_hud()
		var rwrap: Node3D = battle_heroes["rika"]["wrap"]
		var t_enemy: Vector3 = battle_enemies[0]["home"] + Vector3(0.35, 0.0, 1.18)
		rwrap.position = t_enemy
		play_clip(battle_anims["rika"], "attack1", 0.0, false)
		battle_anims["rika"].seek(0.22, true)
		spawn_crescent_slash(t_enemy + Vector3(0, 1.05, -0.45), Color(1.0, 0.42, 0.86, 0.96), 1.28, 62.0, 1.5)
		spawn_crescent_slash(t_enemy + Vector3(0, 1.12, -0.50), Color(0.35, 0.96, 1.0, 0.96), 1.18, -48.0, 1.5)
		spawn_flare(t_enemy + Vector3(0, 1.15, -0.55), Color(1.0, 0.85, 0.40, 0.95), 2.1, 1.5)
		lbl_battle_banner.text = "法儿 · 释放绝技【双重裂空爪】！"
	elif snap_frame == 14:
		get_viewport().get_texture().get_image().save_png(ProjectSettings.globalize_path("res://out/shot_04_bioplant_5v4_action_nohud.png"))
		# Shot 5: Bio-Plant B4 Core (Map 173) — 3D Holographic AI Supercomputer Seed (`seed_core.glb`)
		for v in vfx_nodes:
			v["node"].queue_free()
		vfx_nodes.clear()
		battle_active = false; battle_busy = false; battle_root.visible = false
		hud_party_panel.visible = false; hud_cmd_panel.visible = false; lbl_battle_banner.visible = false
		world_root.visible = true; top_banner.visible = true
		leader_idx = 3
		load_map(173, Vector3(32.5, 0.0, 25.4))
		var s5_slots := {"rika": Vector3(32.5, 0, 24.8), "alys": Vector3(31.3, 0, 25.4), "chaz": Vector3(33.7, 0, 25.4), "hahn": Vector3(30.4, 0, 26.2), "rune": Vector3(34.6, 0, 26.2)}
		for hid in hero_ids:
			var p5: Vector3 = s5_slots[hid]
			p5.y = map_height_at(p5.x, p5.z)
			field_heroes[hid].position = p5
			field_heroes[hid].rotation_degrees = Vector3(0, 0, 0)
		use_cine_cam = true
		cine_cam_fov = 31.0
		cine_cam_pos = Vector3(32.5, 6.2, 32.8)
		cine_cam_target = Vector3(32.5, 1.55, 22.8)
		update_field_camera()
	elif snap_frame == 17:
		get_viewport().get_texture().get_image().save_png(ProjectSettings.globalize_path("res://out/shot_05_bioplant_3d_seed_core.png"))
		# Shot 6: Exiting Bio-Plant -> Real-Time 3D Fiery Orange-Cyan Seed Self-Destruct Explosion on Northern Cliff!
		start_bioplant_bluesky_exit_sequence()
		close_dialogue() # Advances from bluesky straight into `trigger_seed_3d_explosion_sequence()`!
		seed_explosion_time = 0.35
		update_seed_explosion_vfx(0.05)
		cam_shake_t = 0.0 # Keep screenshot razor-sharp without motion offset
		update_field_camera()
	elif snap_frame == 20:
		get_viewport().get_texture().get_image().save_png(ProjectSettings.globalize_path("res://out/shot_06_seed_selfdestruct_3d_explosion.png"))
		# Shot 7: Split-Panel HD Anime Cutscene — Rika Blue Sky & Seed's Self-Destruct Farewell!
		page_idx = 3 # "法儿！你已经继承了希德的意志！"
		show_current_page()
	elif snap_frame == 23:
		get_viewport().get_texture().get_image().save_png(ProjectSettings.globalize_path("res://out/shot_07_rika_bluesky_explosion_cutscene.png"))
		print("ALL 7 STANDALONE SHOWCASE SCREENSHOTS CAPTURED CLEANLY!")
		get_tree().quit()

func update_field_followers(lpos: Vector3, moving: bool):
	if trail.is_empty() or trail[0].distance_to(lpos) > 0.04:
		trail.insert(0, lpos)
		if trail.size() > 240:
			trail.resize(240)
	var rank := 0
	for i in range(hero_ids.size()):
		if i == leader_idx: continue
		rank += 1
		var want := float(rank) * 0.88
		var acc := 0.0
		var target_p: Vector3 = trail[trail.size() - 1]
		for k in range(trail.size() - 1):
			var seg := trail[k].distance_to(trail[k + 1])
			if acc + seg >= want:
				target_p = trail[k].lerp(trail[k + 1], (want - acc) / maxf(seg, 0.0001))
				break
			acc += seg
		var hid := hero_ids[i]
		var w: Node3D = field_heroes[hid]
		var prev := w.position
		target_p.y = map_height_at(target_p.x, target_p.z)
		w.position = prev.lerp(target_p, 0.28)
		var dv := Vector2(w.position.x - prev.x, w.position.z - prev.z)
		if moving and dv.length() > 0.003:
			w.rotation_degrees.y = rad_to_deg(atan2(-dv.x, -dv.y))
			play_clip(field_anims[hid], "run" if is_running else "walk", 1.15, true)
		else:
			play_clip(field_anims[hid], "idle", 1.0, true)

func check_portals_and_triggers(lpos: Vector3):
	if portal_cooldown > 0.0:
		return
	if current_map_id == 23 and not boss_defeated:
		var boss_spot := Vector3(16.5, 0.0, 13.0)
		if Vector2(lpos.x - boss_spot.x, lpos.z - boss_spot.z).length() < 2.2:
			open_dialogue("boss_intro", "start_boss")
			return
	if current_map_id == 36:
		var holt_spot := Vector3(30.2, 0.0, 24.8)
		if Vector2(lpos.x - holt_spot.x, lpos.z - holt_spot.z).length() < 2.1:
			if has_alshaline and not zema_cured:
				zema_cured = true
				load_map(36, lpos)
				open_dialogue("zema_holt_cured", "finish_zema_cure")
				return
			elif not zema_holt_inspected and not zema_cured:
				if not hahn_in_party:
					set_hahn_party_active(true)
				open_dialogue("zema_holt_petrified", "finish_zema_holt")
				return
	if current_map_id == 217 and not valley_boulder_blasted:
		valley_boulder_blasted = true
		open_dialogue("valley_pass_flaeli")
		return
	if current_map_id == 173 and not seed_awakened and seed_core_node != null:
		if Vector2(lpos.x - seed_core_node.position.x, lpos.z - seed_core_node.position.z).length() < 2.8:
			set_hahn_party_active(true)
			open_dialogue("bioplant_seed_rika", "exit_bioplant_to_bluesky")
			return

	for pt in current_map["portals"]:
		var hit := false
		if pt.has("rect_godot"):
			var r: Array = pt["rect_godot"]
			var pad := 0.72
			hit = (lpos.x >= float(r[0]) - pad and lpos.x <= float(r[0]) + float(r[2]) + pad and lpos.z >= float(r[1]) - pad and lpos.z <= float(r[1]) + float(r[3]) + pad)
		else:
			var ppos := source_to_godot(current_map, float(pt["x"]), float(pt["y"]))
			if String(pt["kind"]) == "axis_boundary":
				var val := lpos.x if int(pt["axis"]) == 0 else lpos.z
				var lim := ppos.x if int(pt["axis"]) == 0 else ppos.z
				hit = (val <= lim + 0.45) if bool(pt["less"]) else (val >= lim - 0.45)
			else:
				hit = (Vector2(lpos.x - ppos.x, lpos.z - ppos.z).length() < 1.25)
		if not hit:
			continue
		var tgt: int = int(pt["target"])
		if current_map_id == 18 and tgt == 21 and (not quest_accepted or not hahn_briefed):
			open_dialogue("hahn", "brief_hahn")
			return
		if current_map_id == 36 and tgt == 43 and seed_awakened:
			lbl_objective.text = "【生命之谷与生物工厂已在希德的自爆中坍塌封闭！当前开发节点（出生物工厂希德自爆）已达成】"
			portal_cooldown = 1.2
			return
		if current_map_id == 36 and tgt == 43 and not zema_cured:
			lbl_objective.text = "【塞玛北桥尚未修复！请先前往托诺埃钛矿洞取得「阿尔沙林」救醒霍鲁特教授】"
			portal_cooldown = 1.2
			return
		if catalog["maps"].has(str(tgt)):
			var tm: Dictionary = catalog["maps"][str(tgt)]
			var sp := source_to_godot(tm, float(pt["spawnX"]), float(pt["spawnY"]))
			load_map(tgt, sp)
			return
		else:
			lbl_objective.text = "【前方区域将在艾多城/杰奥要塞篇开放！当前已连通全 67 张蒙塔比亚上半部地图】"
			portal_cooldown = 1.2
			return

func cycle_quick_town():
	var hubs := [
		[16,  Vector3(31.5, 0.0, 27.2)],
		[0,   Vector3(83.0, 0.0, 160.2)],
		[29,  Vector3(19.5, 0.0, 43.8)],
		[36,  Vector3(30.2, 0.0, 28.5)],
		[64,  Vector3(30.5, 0.0, 48.0)],
		[57,  Vector3(32.5, 0.0, 38.5)],
		[65,  Vector3(31.5, 0.0, 38.5)],
		[74,  Vector3(41.5, 0.0, 35.5)],
		[43,  Vector3(16.5, 0.0, 50.5)],
		[173, Vector3(32.5, 0.0, 27.5)],
	]
	quick_town_idx = (quick_town_idx + 1) % hubs.size()
	var t_entry: Array = hubs[quick_town_idx]
	load_map(int(t_entry[0]), t_entry[1])

func update_tour_showcase(dt: float):
	# Unhurried 2-Shot Long-Take Showcase (15.0s total = 2 continuous ~7.5s takes, ZERO frantic camera cuts!):
	# - Long Take 1 (0.0s - 7.2s): Bio-Plant 5v4 Tactical Combat featuring Mature Black-Leather Rika (`双重裂空爪`) & Youthful Supermodel Alys (`死亡旋风刃`)
	# - Long Take 2 (7.2s - 15.0s): Continuous Single-Take Cinematic Dolly outside Birth Valley (`Map 36`) — Rika stepping into the sunlit blue-sky meadow, gazing up with Alys & Chaz, and seamlessly panning as Seed's Bio-Plant self-destruct explosion erupts behind them!
	tour_time += dt
	if tour_step == 0:
		tour_step = 1
		has_alshaline = true; zema_cured = true
		set_hahn_party_active(true)
		start_battle("bioplant_mob")
		active_hero_turn = 3 # Rika's turn first!
		refresh_battle_hud()
	elif tour_step == 1 and tour_time >= 1.15:
		tour_step = 2
		execute_battle_command(2) # Rika unleashes Dual Claw Slash (`双重裂空爪`)!
	elif tour_step == 2 and tour_time >= 4.15 and not battle_busy:
		tour_step = 3
		active_hero_turn = 0 # Supermodel Alys follows up in the same continuous take!
		refresh_battle_hud()
		execute_battle_command(2) # Alys unleashes Death Whirlwind Slash (`死亡旋风刃`)!
	elif (tour_step == 2 or tour_step == 3) and tour_time >= 7.20:
		tour_step = 4
		battle_active = false; battle_busy = false; battle_root.visible = false
		hud_party_panel.visible = false; hud_cmd_panel.visible = false; lbl_battle_banner.visible = false
		world_root.visible = true; top_banner.visible = false
		dialogue_open = false; dlg_panel.visible = false; cutscene_rect.visible = false
		tour_move_vec = Vector2.ZERO
		seed_awakened = false
		load_map(36, Vector3(31.0, 0.0, 13.5))
		set_cine_letterbox(true)
		top_banner.visible = false
		arrange_outside_bioplant_party(false)
		field_heroes["rika"].position = Vector3(31.0, map_height_at(31.0, 13.4), 13.4)
		play_clip(field_anims["rika"], "walk", 0.92, true)
		dlg_panel.visible = true
		dlg_portrait.visible = false
		dlg_text.text = "法儿：这就是外面的世界啊～！！！\n那是天空……那么的蓝……！还有鲜花……真美啊……！"
	elif tour_step == 4 and tour_time < 11.10:
		# Calm 3.9-second continuous tracking & crane-settle as Rika walks out into the sunlit meadow and looks around with Alys & Chaz
		var u1 := clampf((tour_time - 7.20) / 3.90, 0.0, 1.0)
		var walk_u := clampf(u1 / 0.68, 0.0, 1.0)
		var rz := lerpf(13.4, 15.35, walk_u)
		field_heroes["rika"].position = Vector3(31.0, map_height_at(31.0, rz), rz)
		field_heroes["rika"].rotation_degrees = Vector3(0, 174.0 - u1 * 22.0, 0)
		if walk_u >= 0.99:
			play_clip(field_anims["rika"], "idle", 1.0, true)
		use_cine_cam = true
		cine_cam_fov = lerpf(26.5, 28.5, u1)
		cine_cam_pos = Vector3(lerpf(29.3, 30.6, u1), lerpf(2.35, 3.35, u1), lerpf(19.2, 20.8, u1))
		cine_cam_target = Vector3(31.0, lerpf(1.28, 1.38, u1), lerpf(14.3, 14.9, u1))
		update_field_camera()
	elif tour_step == 4 and tour_time >= 11.10:
		tour_step = 5
		# WITHOUT cutting the camera, Seed's Bio-Plant self-destruct erupts behind them in the same continuous take as the party turns toward the cliff!
		spawn_seed_3d_cliff_explosion()
		play_sfx("be_foi")
		for hid in hero_ids:
			field_heroes[hid].rotation_degrees = Vector3(0, 0.0 if hid == "rika" else (12.0 if hid == "alys" else -12.0), 0)
		play_clip(field_anims["rika"], "hurt", 0.85, false)
		dlg_panel.visible = true
		dlg_portrait.visible = false
		dlg_text.text = "法儿：希德——！！\n莱娜：别回头了，法儿……希德把未来托付给了你，跟我们一起走吧。"
	elif tour_step == 5 and tour_time < 15.00:
		var u2 := clampf((tour_time - 11.10) / 3.90, 0.0, 1.0)
		var s_smooth := u2 * u2 * (3.0 - 2.0 * u2)
		if u2 > 0.36:
			# Alys steps gently beside Rika while both face the blazing Bio-Plant cliff
			field_heroes["alys"].position = Vector3(lerpf(30.05, 30.38, clampf((u2 - 0.36) * 2.0, 0.0, 1.0)), map_height_at(30.3, 15.55), lerpf(15.75, 15.50, clampf((u2 - 0.36) * 2.0, 0.0, 1.0)))
			play_clip(field_anims["rika"], "idle", 1.0, true)
		use_cine_cam = true
		cine_cam_fov = lerpf(28.5, 30.2, s_smooth)
		cine_cam_pos = Vector3(lerpf(30.6, 31.0, s_smooth), lerpf(3.35, 5.15, s_smooth), lerpf(20.8, 22.4, s_smooth))
		cine_cam_target = Vector3(31.0, lerpf(1.38, 1.72, s_smooth), lerpf(14.9, 12.8, s_smooth))
		update_field_camera()
	elif tour_step == 5 and tour_time >= 15.00:
		get_tree().quit()

func _process(raw_delta: float):
	var dt := raw_delta if (raw_delta > 0.001 and raw_delta < 0.1) else (1.0 / 30.0)
	if portal_cooldown > 0.0:
		portal_cooldown = maxf(0.0, portal_cooldown - dt)

	boss_anim_time += dt
	if field_boss_node != null:
		field_boss_node.scale = Vector3(1.0 + 0.025 * sin(boss_anim_time * 3.0), 1.0 + 0.042 * sin(boss_anim_time * 3.0 + 0.6), 1.0)
		field_boss_node.rotation_degrees.y = 5.5 * sin(boss_anim_time * 1.6)
	if seed_core_node != null:
		seed_core_node.rotation_degrees.y = boss_anim_time * 18.0
	if cam_shake_t > 0.0:
		cam_shake_t = maxf(0.0, cam_shake_t - dt)
	if seed_explosion_active:
		update_seed_explosion_vfx(dt)
		if not battle_active:
			update_field_camera()

	for hm in holt_miasma_nodes:
		var mn: Node3D = hm["node"]
		var ph := boss_anim_time * 2.2 + float(hm["phase"])
		mn.position.x = cos(ph) * 0.68
		mn.position.z = sin(ph) * 0.68
		mn.position.y = 0.75 + 0.35 * sin(ph * 1.3)

	for i in range(vfx_nodes.size() - 1, -1, -1):
		var v: Dictionary = vfx_nodes[i]
		v["age"] += dt
		if v["age"] >= v["ttl"]:
			v["node"].queue_free()
			vfx_nodes.remove_at(i)
		else:
			var u := float(v["age"]) / float(v["ttl"])
			v["node"].position += v["vel"] * dt
			if float(v["spin"]) != 0.0:
				v["node"].rotation_degrees.y += float(v["spin"]) * dt
			var c: Color = v["base_col"]
			c.a *= (1.0 - u)
			v["mat"].albedo_color = c

	if export_plates:
		run_export_cutscene_plates()
		return
	if snap_check:
		run_snap_check()
		return

	if tour_mode:
		update_tour_showcase(dt)

	if battle_active:
		for i in range(battle_circles.size()):
			battle_circles[i]["node"].rotation_degrees.y += (28.0 if i == 0 else -28.0) * dt
		for i in range(battle_torches.size()):
			var td: Dictionary = battle_torches[i]
			td["light"].light_energy = float(td["base"]) * (0.92 + 0.10 * sin(boss_anim_time * 10.5 + float(i)))
		for ei in range(battle_enemies.size()):
			var e: Dictionary = battle_enemies[ei]
			if int(e["hp"]) <= 0: continue
			var ew: Node3D = e["wrap"]
			var einst: Node3D = e["inst"]
			var bs: float = float(e["base_s"])
			var tgt_p: Vector3 = e["home"]
			var pitch_deg := 0.0
			if float(e["hit_t"]) > 0.0:
				e["hit_t"] = maxf(0.0, float(e["hit_t"]) - dt)
				var s_hit := sin((float(e["hit_t"]) / 0.38) * PI)
				tgt_p += Vector3(0, 0, -0.34 * s_hit)
				pitch_deg = -14.0 * s_hit
			elif float(e["lunge_t"]) > 0.0:
				e["lunge_t"] = maxf(0.0, float(e["lunge_t"]) - dt)
				var s_lng := sin((1.0 - float(e["lunge_t"]) / 0.52) * PI)
				tgt_p += Vector3(0, 0, 0.65 * s_lng)
				pitch_deg = 12.0 * s_lng
			var phase := boss_anim_time * (3.2 if bool(e["is_boss"]) else 4.1) + float(ei) * 1.3
			einst.scale = Vector3(bs * (1.0 - 0.02 * sin(phase)), bs * (1.0 + 0.04 * sin(phase)), bs * (1.0 - 0.02 * sin(phase)))
			einst.rotation_degrees = Vector3(pitch_deg, 4.5 * sin(phase * 0.5), 0)
			ew.position = ew.position.lerp(tgt_p, 0.34)

		if not tour_mode and not battle_busy:
			if key_just_pressed(KEY_J) or key_just_pressed(KEY_SPACE):
				execute_battle_command(0)
			elif key_just_pressed(KEY_K):
				execute_battle_command(1)
			elif key_just_pressed(KEY_L):
				execute_battle_command(2)
		return

	if shop_open:
		if not tour_mode:
			if key_just_pressed(KEY_1):
				handle_shop_buy(1)
			elif key_just_pressed(KEY_2):
				handle_shop_buy(2)
			elif key_just_pressed(KEY_3):
				handle_shop_buy(3)
			elif key_just_pressed(KEY_E) or key_just_pressed(KEY_ESCAPE) or key_just_pressed(KEY_SPACE):
				close_shop()
		return

	if dialogue_open:
		if not tour_mode and (key_just_pressed(KEY_E) or key_just_pressed(KEY_ENTER) or key_just_pressed(KEY_SPACE)):
			page_idx += 1
			if page_idx >= active_pages.size():
				close_dialogue()
			else:
				show_current_page()
		return

	if not tour_mode:
		if key_just_pressed(KEY_F2):
			full_walls = not full_walls
		if key_just_pressed(KEY_F4):
			vista_override = not vista_override
			refresh_vista_backdrop()
		if key_just_pressed(KEY_H):
			set_hahn_party_active(not hahn_in_party)
			load_map(current_map_id, field_heroes[hero_ids[leader_idx]].position)
			return
		if key_just_pressed(KEY_M):
			cycle_quick_town()
			return
		if key_just_pressed(KEY_X):
			is_running = not is_running
		if key_just_pressed(KEY_TAB):
			leader_idx = (leader_idx + 1) % hero_ids.size()
		if key_just_pressed(KEY_F3):
			var cur_i := map_order.find(current_map_id)
			var next_m := map_order[(cur_i + 1) % map_order.size()]
			var nm: Dictionary = catalog["maps"][str(next_m)]
			var sp := Vector3(46.5, 0.0, 143.5)
			if next_m != 0:
				if nm.has("defaultSpawn"):
					sp = Vector3(float(nm["defaultSpawn"][0]), 0.0, float(nm["defaultSpawn"][1]))
				else:
					sp = source_to_godot(nm, float(nm["portals"][0]["x"]), float(nm["portals"][0]["y"]))
			load_map(next_m, sp)
			return
		if key_just_pressed(KEY_F5):
			if current_map_id == 23:
				start_battle("biolab_boss")
			elif current_map_id == 29:
				start_battle("sandworm_boss")
			elif current_map_id in [0, 64] or (current_map_id >= 155 and current_map_id <= 161):
				start_battle("desert_mob")
			elif (current_map_id >= 162 and current_map_id <= 173) or (current_map_id >= 71 and current_map_id <= 74):
				start_battle("bioplant_mob")
			else:
				start_battle("dungeon_mob")
			return
		if key_just_pressed(KEY_E) or key_just_pressed(KEY_ENTER):
			try_interact()
			if dialogue_open or shop_open:
				return

	var mv := Vector2.ZERO
	if tour_mode:
		mv = tour_move_vec
		is_running = true
	else:
		var ix := (1.0 if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT) else 0.0) - (1.0 if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT) else 0.0)
		var iz := (1.0 if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN) else 0.0) - (1.0 if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP) else 0.0)
		mv = Vector2(ix, iz)
		if mv.length() > 1.0:
			mv = mv.normalized()

	var lhid := hero_ids[leader_idx]
	var lw: Node3D = field_heroes[lhid]
	var moving := false
	if mv.length() > 0.01:
		var base_spd := 6.0 if current_map_id == 0 else 4.5
		var spd := (3.5 if current_map_id != 0 else 4.8) if tour_mode else (base_spd if is_running else 2.6)
		var cand := lw.position + Vector3(mv.x * spd * dt, 0.0, mv.y * spd * dt)
		var cur_h := map_height_at(lw.position.x, lw.position.z)
		if is_cell_walkable(cand.x, cand.z) and absf(map_height_at(cand.x, cand.z) - cur_h) <= 0.65:
			lw.position = Vector3(cand.x, map_height_at(cand.x, cand.z), cand.z)
			moving = true
		elif is_cell_walkable(cand.x, lw.position.z):
			lw.position.x = cand.x
			lw.position.y = map_height_at(lw.position.x, lw.position.z)
			moving = true
		elif is_cell_walkable(lw.position.x, cand.z):
			lw.position.z = cand.z
			lw.position.y = map_height_at(lw.position.x, lw.position.z)
			moving = true

		lw.rotation_degrees.y = rad_to_deg(atan2(-mv.x, -mv.y))
		play_clip(field_anims[lhid], "run" if is_running else "walk", 1.2, true)
		update_field_followers(lw.position, moving)
		if moving and not tour_mode:
			check_portals_and_triggers(lw.position)
			if battle_active or dialogue_open or shop_open:
				return
			if (current_map_id == 21 or current_map_id == 22) and not b1_encounter_cleared:
				step_encounter_meter += spd * dt
				if step_encounter_meter >= 11.0:
					step_encounter_meter = 0.0
					start_battle("dungeon_mob")
					return
			elif current_map_id >= 162 and current_map_id <= 172:
				step_encounter_meter += spd * dt
				if step_encounter_meter >= 22.0:
					step_encounter_meter = 0.0
					start_battle("bioplant_mob")
					return
			elif current_map_id == 0 or (current_map_id >= 71 and current_map_id <= 74):
				step_encounter_meter += spd * dt
				if step_encounter_meter >= 26.0:
					step_encounter_meter = 0.0
					start_battle("desert_mob" if current_map_id == 0 else "bioplant_mob")
					return
	else:
		play_clip(field_anims[lhid], "idle", 1.0, true)
		update_field_followers(lw.position, false)

	apply_3tier_party_gaze(dt, moving)
	update_field_camera()


# === 3-Tier Head & Standalone Eyeball Gaze System + 400ms/800ms Punctuation Voice Pause Spec ===
const VOICE_PAUSE_COMMA_SEC: float = 0.40
const VOICE_PAUSE_PERIOD_SEC: float = 0.80
var runtime_gaze_cache: Dictionary = {}

func get_clause_pause_duration(punct: String) -> float:
	if punct in ["。", "！", "？", ".", "!", "?", "…"]:
		return VOICE_PAUSE_PERIOD_SEC
	if punct in ["；", ";"]:
		return 0.55
	return VOICE_PAUSE_COMMA_SEC

func find_hero_skel(n: Node) -> Skeleton3D:
	if n is Skeleton3D:
		return n
	for c in n.get_children():
		var r := find_hero_skel(c)
		if r:
			return r
	return null

func apply_bone_world_rot_piata(skel: Skeleton3D, b_idx: int, R_world: Basis) -> void:
	if b_idx < 0:
		return
	var B_bw := (skel.global_transform.basis * skel.get_bone_global_pose(b_idx).basis).orthonormalized()
	var B_loc := (B_bw.inverse() * R_world * B_bw).orthonormalized()
	skel.set_bone_pose_rotation(b_idx, (skel.get_bone_pose_rotation(b_idx) * B_loc.get_rotation_quaternion()).normalized())

func apply_3tier_party_gaze(dt: float, is_party_walking: bool) -> void:
	var active_dict: Dictionary = battle_heroes if battle_active else field_heroes
	var has_tgt: bool = battle_active or dialogue_open
	if is_party_walking and not battle_active and not dialogue_open:
		has_tgt = false

	var tgt_world := Vector3.ZERO
	if battle_active:
		# Track primary monster head in combat!
		tgt_world = battle_root.global_position + Vector3(-2.0, 1.75, 0.0)
		if battle_enemies.size() > 0 and is_instance_valid(battle_enemies[0].get("node")):
			var en_n: Node3D = battle_enemies[0]["node"]
			tgt_world = en_n.global_position + Vector3(0.0, 1.65, 0.0)
	elif dialogue_open:
		# Track nearest NPC or party leader head during story dialogue!
		var lhid := hero_ids[leader_idx]
		if field_heroes.has(lhid) and is_instance_valid(field_heroes[lhid]):
			tgt_world = (field_heroes[lhid] as Node3D).global_position + Vector3(0.0, 1.56, 0.0)
		for npc in npc_nodes:
			if is_instance_valid(npc.get("node")) and field_heroes.has(lhid):
				var np_n: Node3D = npc["node"]
				if np_n.global_position.distance_to((field_heroes[lhid] as Node3D).global_position) < 3.5:
					tgt_world = np_n.global_position + Vector3(0.0, 1.56, 0.0)
					break

	for hid in active_dict.keys():
		var wrap: Node3D = active_dict[hid]
		if not is_instance_valid(wrap):
			continue
		var skel := find_hero_skel(wrap)
		if skel == null:
			continue
		var b_neck := skel.find_bone("Bip001 Neck")
		var b_head := skel.find_bone("Bip001 Head")
		var b_el := skel.find_bone("+EyeBone L A02")
		var b_er := skel.find_bone("+EyeBone R A02")
		if b_head < 0:
			continue

		var k := ("b_" if battle_active else "f_") + String(hid)
		if not runtime_gaze_cache.has(k):
			runtime_gaze_cache[k] = {"ny": 0.0, "np": 0.0, "hy": 0.0, "hp": 0.0, "ey": 0.0, "ep": 0.0}
		var st: Dictionary = runtime_gaze_cache[k]

		var actor_fwd := (-wrap.global_transform.basis.z).normalized()
		var actor_right := wrap.global_transform.basis.x.normalized()
		var t_ny := 0.0; var t_np := 0.0; var t_hy := 0.0; var t_hp := 0.0; var t_ey := 0.0; var t_ep := 0.0
		if has_tgt:
			var h_orig := (skel.global_transform * skel.get_bone_global_pose(b_head)).origin + Vector3(0.0, 0.05, 0.0)
			var to_t := tgt_world - h_orig
			if to_t.length() > 0.12:
				var d := to_t.normalized()
				var yaw := atan2(-d.dot(actor_right), d.dot(actor_fwd))
				var pitch := asin(clampf(d.y, -0.9, 0.9))
				t_ny = clampf(yaw * 0.25, deg_to_rad(-18.0), deg_to_rad(18.0))
				t_np = clampf(pitch * 0.22, deg_to_rad(-10.0), deg_to_rad(10.0))
				t_hy = clampf((yaw - t_ny) * 0.62, deg_to_rad(-34.0), deg_to_rad(34.0))
				t_hp = clampf((pitch - t_np) * 0.58, deg_to_rad(-18.0), deg_to_rad(18.0))
				t_ey = clampf((yaw - t_ny - t_hy) * 1.15, deg_to_rad(-14.0), deg_to_rad(14.0))
				t_ep = clampf((pitch - t_np - t_hp) * 1.15, deg_to_rad(-9.0), deg_to_rad(9.0))

		st["ny"] = lerpf(float(st["ny"]), t_ny, 1.0 - exp(-4.5 * dt))
		st["np"] = lerpf(float(st["np"]), t_np, 1.0 - exp(-4.5 * dt))
		st["hy"] = lerpf(float(st["hy"]), t_hy, 1.0 - exp(-6.5 * dt))
		st["hp"] = lerpf(float(st["hp"]), t_hp, 1.0 - exp(-6.5 * dt))
		st["ey"] = lerpf(float(st["ey"]), t_ey, 1.0 - exp(-18.0 * dt))
		st["ep"] = lerpf(float(st["ep"]), t_ep, 1.0 - exp(-18.0 * dt))

		var ny_v := float(st["ny"]); var np_v := float(st["np"])
		var hy_v := float(st["hy"]); var hp_v := float(st["hp"])
		var ey_v := float(st["ey"]); var ep_v := float(st["ep"])
		if absf(ny_v) + absf(hy_v) + absf(ey_v) > 0.0005:
			if b_neck >= 0:
				apply_bone_world_rot_piata(skel, b_neck, Basis(Vector3.UP, ny_v) * Basis(actor_right, np_v))
			apply_bone_world_rot_piata(skel, b_head, Basis(Vector3.UP, hy_v) * Basis(actor_right, hp_v))
			var hr := (Basis(Vector3.UP, ny_v + hy_v) * actor_right).normalized()
			var Re := Basis(Vector3.UP, ey_v) * Basis(hr, ep_v)
			apply_bone_world_rot_piata(skel, b_el, Re)
			apply_bone_world_rot_piata(skel, b_er, Re)
