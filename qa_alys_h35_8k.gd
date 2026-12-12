extends Node3D

var cam: Camera3D
var stage_root: Node3D
var frame_cnt: int = 0
var shot_idx: int = 0
var out_dir: String = "res://out/tripo_downloads/"
var gaze_pairs: Array = []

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
	env.background_color = Color(0.14, 0.16, 0.21)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.88, 0.90, 0.96)
	env.ambient_light_energy = 0.62
	env.tonemap_mode = Environment.TONE_MAPPER_ACES
	var we = WorldEnvironment.new()
	we.environment = env
	add_child(we)

	var key_light = DirectionalLight3D.new()
	key_light.rotation_degrees = Vector3(-24, 22, 0)
	key_light.light_color = Color(1.0, 0.97, 0.93)
	key_light.light_energy = 0.78
	key_light.shadow_enabled = true
	add_child(key_light)

	var fill_light = DirectionalLight3D.new()
	fill_light.rotation_degrees = Vector3(-10, -135, 0)
	fill_light.light_color = Color(0.76, 0.86, 1.0)
	fill_light.light_energy = 0.36
	add_child(fill_light)

	var floor_mi = MeshInstance3D.new()
	var pm = PlaneMesh.new()
	pm.size = Vector2(18, 12)
	floor_mi.mesh = pm
	var fmat = StandardMaterial3D.new()
	fmat.albedo_color = Color(0.18, 0.20, 0.26)
	fmat.roughness = 0.55
	floor_mi.material_override = fmat
	add_child(floor_mi)

	cam = Camera3D.new()
	cam.fov = 26.0
	add_child(cam)

	stage_root = Node3D.new()
	add_child(stage_root)
	setup_shot(0)

func setup_shot(idx: int) -> void:
	for c in stage_root.get_children():
		c.queue_free()
	gaze_pairs.clear()
	if idx == 0:
		# Shot 0: 5-Pose Full-Body Genshin Mocap Showcase on H3.5 + 8K Alys!
		# Front Idle, 3/4 Walk, Back View (checking back-hair & coat seam!), Run Stride, Combat Attack1!
		spawn_actor("res://models/alys.glb", Vector3(-2.15, 0, 0), 180.0, "idle", 0.30)
		spawn_actor("res://models/alys.glb", Vector3(-1.08, 0, 0), 148.0, "walk", 0.22)
		var back_turn = spawn_actor("res://models/alys.glb", Vector3(0.0, 0, 0), 8.0, "idle", 0.30)
		spawn_actor("res://models/alys.glb", Vector3(1.08, 0, 0), 135.0, "run", 0.18)
		var atk_a = spawn_actor("res://models/alys.glb", Vector3(2.18, 0, 0), 156.0, "attack1", 0.42)
		# Turn back-view Alys's head 30 deg sideways so we explicitly verify ZERO back-hair tearing!
		gaze_pairs.append([back_turn, Vector3(1.5, 1.55, -0.8)])
		gaze_pairs.append([atk_a, Vector3(0.8, 1.65, 1.5)])
		cam.fov = 26.5
		cam.look_at_from_position(Vector3(0.0, 1.12, 6.20), Vector3(0.0, 0.92, 0.0), Vector3.UP)
	elif idx == 1:
		# Shot 1: Extreme 1080p Macro 3-State Portrait (8K Eyeliner + Standalone Sapphire Eyeballs!)
		# Left: Straight Ahead (Walking) | Center: Looking Left (Dialogue) | Right: Looking Right-Up (Boss Combat)
		spawn_actor("res://models/alys.glb", Vector3(-0.48, 0, 0), 180.0, "walk", 0.25)
		var a_left = spawn_actor("res://models/alys.glb", Vector3(0.0, 0, 0), 180.0, "idle", 0.30)
		var a_right = spawn_actor("res://models/alys.glb", Vector3(0.48, 0, 0), 180.0, "idle", 0.30)
		gaze_pairs.append([a_left, Vector3(-1.55, 1.48, 1.05)])
		gaze_pairs.append([a_right, Vector3(1.85, 2.15, 1.05)])
		cam.fov = 18.5
		cam.look_at_from_position(Vector3(0.0, 1.53, 2.52), Vector3(0.0, 1.49, 0.0), Vector3.UP)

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
			img.save_png(out_dir + "qa_alys_h35_8k_mocap_5poses.png")
			shot_idx = 1; frame_cnt = 0; setup_shot(1)
		elif shot_idx == 1:
			img.save_png(out_dir + "qa_alys_h35_8k_eyegaze_macro.png")
			get_tree().quit()
