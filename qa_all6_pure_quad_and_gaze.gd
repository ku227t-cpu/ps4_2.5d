extends Node3D

var cam: Camera3D
var stage_root: Node3D
var frame_cnt: int = 0
var shot_idx: int = 0
var out_dir: String = "res://out/tripo_downloads/"

func find_anim(n: Node) -> AnimationPlayer:
	if n is AnimationPlayer:
		return n
	for c in n.get_children():
		var r = find_anim(c)
		if r:
			return r
	return null

func find_skel(n: Node) -> Skeleton3D:
	if n is Skeleton3D:
		return n
	for c in n.get_children():
		var r = find_skel(c)
		if r:
			return r
	return null

func apply_bone_world_delta_rot(skel: Skeleton3D, b_idx: int, R_world_delta: Basis) -> void:
	if b_idx < 0:
		return
	var B_bone_world := (skel.global_transform.basis * skel.get_bone_global_pose(b_idx).basis).orthonormalized()
	var B_local_delta := (B_bone_world.inverse() * R_world_delta * B_bone_world).orthonormalized()
	var q_cur := skel.get_bone_pose_rotation(b_idx)
	skel.set_bone_pose_rotation(b_idx, (q_cur * B_local_delta.get_rotation_quaternion()).normalized())

func apply_3tier_gaze(actor: Node3D, target_world: Vector3, weight: float) -> void:
	if weight <= 0.001:
		return
	var skel := find_skel(actor)
	if skel == null:
		return
	var b_neck := skel.find_bone("Bip001 Neck")
	var b_head := skel.find_bone("Bip001 Head")
	var b_eyel := skel.find_bone("+EyeBone L A02")
	var b_eyer := skel.find_bone("+EyeBone R A02")
	if b_head < 0:
		return

	var actor_fwd := (-actor.global_transform.basis.z).normalized()
	var actor_right := actor.global_transform.basis.x.normalized()
	var head_origin := (skel.global_transform * skel.get_bone_global_pose(b_head)).origin + Vector3(0.0, 0.04, 0.0)
	var to_tgt := target_world - head_origin
	if to_tgt.length() < 0.05:
		return
	var dir := to_tgt.normalized()

	var f_dot := dir.dot(actor_fwd)
	var r_dot := dir.dot(actor_right)
	var total_yaw := atan2(-r_dot, f_dot)
	var total_pitch := asin(clampf(dir.y, -0.92, 0.92))

	var ny := clampf(total_yaw * 0.25 * weight, deg_to_rad(-18.0), deg_to_rad(18.0))
	var np_a := clampf(total_pitch * 0.22 * weight, deg_to_rad(-10.0), deg_to_rad(10.0))
	if b_neck >= 0:
		var Rn := Basis(Vector3.UP, ny) * Basis(actor_right, np_a)
		apply_bone_world_delta_rot(skel, b_neck, Rn)

	var hy := clampf((total_yaw - ny) * 0.62 * weight, deg_to_rad(-32.0), deg_to_rad(32.0))
	var hp_a := clampf((total_pitch - np_a) * 0.60 * weight, deg_to_rad(-18.0), deg_to_rad(18.0))
	var Rh := Basis(Vector3.UP, hy) * Basis(actor_right, hp_a)
	apply_bone_world_delta_rot(skel, b_head, Rh)

	var rem_yaw := clampf((total_yaw - ny - hy) * 1.15 * weight, deg_to_rad(-14.0), deg_to_rad(14.0))
	var rem_pitch := clampf((total_pitch - np_a - hp_a) * 1.15 * weight, deg_to_rad(-9.0), deg_to_rad(9.0))
	var cur_head_right := (Basis(Vector3.UP, ny + hy) * actor_right).normalized()
	var Re := Basis(Vector3.UP, rem_yaw) * Basis(cur_head_right, rem_pitch)
	apply_bone_world_delta_rot(skel, b_eyel, Re)
	apply_bone_world_delta_rot(skel, b_eyer, Re)

func spawn_actor(glb_path: String, pos: Vector3, yaw_deg: float, clip: String, anim_time: float) -> Node3D:
	var ps = load(glb_path)
	var inst = ps.instantiate()
	inst.position = pos
	inst.rotation_degrees.y = yaw_deg
	stage_root.add_child(inst)
	var ap = find_anim(inst)
	if ap and ap.has_animation(clip):
		ap.play(clip)
		ap.seek(anim_time, true)
		ap.speed_scale = 0.0
	return inst

func _ready() -> void:
	process_priority = 50
	get_window().size = Vector2i(1920, 1080)
	var env = Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color(0.10, 0.12, 0.17)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.78, 0.83, 0.90)
	env.ambient_light_energy = 0.48
	env.tonemap_mode = Environment.TONE_MAPPER_ACES
	var we = WorldEnvironment.new()
	we.environment = env
	add_child(we)

	var key_light = DirectionalLight3D.new()
	key_light.rotation_degrees = Vector3(-26, 24, 0)
	key_light.light_color = Color(1.0, 0.96, 0.91)
	key_light.light_energy = 0.88
	key_light.shadow_enabled = true
	add_child(key_light)

	var fill_light = DirectionalLight3D.new()
	fill_light.rotation_degrees = Vector3(-12, -135, 0)
	fill_light.light_color = Color(0.72, 0.84, 1.0)
	fill_light.light_energy = 0.38
	add_child(fill_light)

	var rim_light = DirectionalLight3D.new()
	rim_light.rotation_degrees = Vector3(-20, 165, 0)
	rim_light.light_color = Color(0.95, 0.88, 1.0)
	rim_light.light_energy = 0.42
	add_child(rim_light)

	var floor_mi = MeshInstance3D.new()
	var pm = PlaneMesh.new()
	pm.size = Vector2(20, 14)
	floor_mi.mesh = pm
	var fmat = StandardMaterial3D.new()
	fmat.albedo_color = Color(0.14, 0.16, 0.21)
	fmat.roughness = 0.45
	fmat.metallic = 0.12
	floor_mi.material_override = fmat
	add_child(floor_mi)

	cam = Camera3D.new()
	cam.fov = 27.0
	add_child(cam)

	stage_root = Node3D.new()
	add_child(stage_root)
	setup_shot(0)

var gaze_pairs: Array = []

func setup_shot(idx: int) -> void:
	for c in stage_root.get_children():
		c.queue_free()
	gaze_pairs.clear()
	if idx == 0:
		# Shot 0: All 6 Pure-Skeleton P2.0 Quad Heroes Standing Front/3-4 Lineup (Height & Silhouette Check)
		spawn_actor("res://models/demi.glb", Vector3(-2.65, 0, 0), 172.0, "idle", 0.30)
		spawn_actor("res://models/rika.glb", Vector3(-1.58, 0, 0), 176.0, "idle", 0.30)
		spawn_actor("res://models/chaz.glb", Vector3(-0.52, 0, 0), 180.0, "idle", 0.30)
		spawn_actor("res://models/alys.glb", Vector3(0.54, 0, 0), 184.0, "idle", 0.30)
		spawn_actor("res://models/hahn.glb", Vector3(1.62, 0, 0), 186.0, "idle", 0.30)
		spawn_actor("res://models/rune.glb", Vector3(2.70, 0, 0), 188.0, "idle", 0.30)
		cam.fov = 27.5
		cam.look_at_from_position(Vector3(0.0, 1.12, 6.75), Vector3(0.0, 0.94, 0.0), Vector3.UP)
	elif idx == 1:
		# Shot 1: All 6 Heroes Back View + Dynamic Genshin Mocap Action Check
		spawn_actor("res://models/demi.glb", Vector3(-2.65, 0, 0), 12.0, "idle", 0.30)
		spawn_actor("res://models/rika.glb", Vector3(-1.58, 0, 0), 152.0, "attack1", 0.38)
		spawn_actor("res://models/chaz.glb", Vector3(-0.52, 0, 0), 148.0, "attack1", 0.42)
		spawn_actor("res://models/alys.glb", Vector3(0.54, 0, 0), 14.0, "walk", 0.25)
		spawn_actor("res://models/hahn.glb", Vector3(1.62, 0, 0), 160.0, "cast", 0.45)
		spawn_actor("res://models/rune.glb", Vector3(2.70, 0, 0), 165.0, "cast", 0.50)
		cam.fov = 28.0
		cam.look_at_from_position(Vector3(0.0, 1.15, 6.85), Vector3(0.0, 0.94, 0.0), Vector3.UP)
	elif idx == 2:
		# Shot 2: Close-up Macro Bust Row 1 — Demi, Rika, Chaz (each shown Straight vs Active 3-Tier Eyeball Gaze!)
		# Raise shorter/taller models on Y offsets so all 6 heads align on a single clean horizontal macro portrait strip!
		var d0 = spawn_actor("res://models/demi.glb", Vector3(-1.35, 0.14, 0), 180.0, "idle", 0.30)
		var d1 = spawn_actor("res://models/demi.glb", Vector3(-0.85, 0.14, 0), 180.0, "idle", 0.30)
		var r0 = spawn_actor("res://models/rika.glb", Vector3(-0.26, 0.07, 0), 180.0, "idle", 0.30)
		var r1 = spawn_actor("res://models/rika.glb", Vector3(0.24, 0.07, 0), 180.0, "idle", 0.30)
		var c0 = spawn_actor("res://models/chaz.glb", Vector3(0.84, 0.12, 0), 180.0, "idle", 0.30)
		var c1 = spawn_actor("res://models/chaz.glb", Vector3(1.34, 0.12, 0), 180.0, "idle", 0.30)
		gaze_pairs.append([d1, Vector3(-2.35, 1.72, 1.05)])
		gaze_pairs.append([r1, Vector3(1.65, 1.92, 1.05)])
		gaze_pairs.append([c1, Vector3(-0.20, 1.75, 1.05)])
		cam.fov = 20.5
		cam.look_at_from_position(Vector3(0.0, 1.61, 4.45), Vector3(0.0, 1.56, 0.0), Vector3.UP)
	elif idx == 3:
		# Shot 3: Close-up Macro Bust Row 2 — Alys, Hahn, Rune (each shown Straight vs Active 3-Tier Eyeball Gaze!)
		var a0 = spawn_actor("res://models/alys.glb", Vector3(-1.36, 0.09, 0), 180.0, "idle", 0.30)
		var a1 = spawn_actor("res://models/alys.glb", Vector3(-0.84, 0.09, 0), 180.0, "idle", 0.30)
		var h0 = spawn_actor("res://models/hahn.glb", Vector3(-0.26, 0.03, 0), 180.0, "idle", 0.30)
		var h1 = spawn_actor("res://models/hahn.glb", Vector3(0.26, 0.03, 0), 180.0, "idle", 0.30)
		var u0 = spawn_actor("res://models/rune.glb", Vector3(0.84, -0.02, 0), 180.0, "idle", 0.30)
		var u1 = spawn_actor("res://models/rune.glb", Vector3(1.36, -0.02, 0), 180.0, "idle", 0.30)
		gaze_pairs.append([a1, Vector3(0.55, 1.85, 1.05)])
		gaze_pairs.append([h1, Vector3(-1.25, 1.68, 1.05)])
		gaze_pairs.append([u1, Vector3(0.05, 1.82, 1.05)])
		cam.fov = 21.0
		cam.look_at_from_position(Vector3(0.0, 1.66, 4.55), Vector3(0.0, 1.60, 0.0), Vector3.UP)

func _process(_dt: float) -> void:
	frame_cnt += 1
	if frame_cnt >= 2 and gaze_pairs.size() > 0:
		for pair in gaze_pairs:
			var act: Node3D = pair[0]
			var tgt: Vector3 = pair[1]
			if is_instance_valid(act):
				var sk := find_skel(act)
				if sk: sk.reset_bone_poses()
				var ap := find_anim(act)
				if ap: ap.advance(0.0)
				apply_3tier_gaze(act, tgt, 1.0)

	if frame_cnt == 6:
		var img := get_viewport().get_texture().get_image()
		if shot_idx == 0:
			img.save_png(out_dir + "qa_all6_quad_front_lineup.png")
			shot_idx = 1; frame_cnt = 0; setup_shot(1)
		elif shot_idx == 1:
			img.save_png(out_dir + "qa_all6_quad_mocap_action.png")
			shot_idx = 2; frame_cnt = 0; setup_shot(2)
		elif shot_idx == 2:
			img.save_png(out_dir + "qa_all6_eyegaze_macro_row1.png")
			shot_idx = 3; frame_cnt = 0; setup_shot(3)
		elif shot_idx == 3:
			img.save_png(out_dir + "qa_all6_eyegaze_macro_row2.png")
			get_tree().quit()
