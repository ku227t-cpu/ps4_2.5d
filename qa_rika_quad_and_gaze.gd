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

# Universal Axis-Invariant 3-Tier Gaze Solver (`Bip001 Neck` + `Bip001 Head` + `+EyeBone L/R A02`):
# Works identically across ANY Genshin skeleton bone-local orientation via similarity transform `B_bone^-1 * R_world * B_bone`,
# modifying ONLY `set_bone_pose_rotation` (zero translation detachment, zero upside-down bone flips!).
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

	# Actor forward in world space: in our glTF models, character faces local -Z!
	var actor_fwd := (-actor.global_transform.basis.z).normalized()
	var actor_right := actor.global_transform.basis.x.normalized()
	var head_origin := (skel.global_transform * skel.get_bone_global_pose(b_head)).origin + Vector3(0.0, 0.04, 0.0)
	var to_tgt := target_world - head_origin
	if to_tgt.length() < 0.05:
		return
	var dir := to_tgt.normalized()

	# Project target onto actor's horizontal plane for yaw, and vertical angle for pitch:
	var f_dot := dir.dot(actor_fwd)
	var r_dot := dir.dot(actor_right)
	# Positive yaw around Vector3.UP turns actor_fwd toward -actor_right (actor's left)!
	var total_yaw := atan2(-r_dot, f_dot)
	var total_pitch := asin(clampf(dir.y, -0.92, 0.92)) # Positive pitch = look up (+Y); rotating around `actor_right` by +angle pitches local -Z UP!

	# Tier 1: Neck (25% share, clamped +-18 deg yaw, +-10 deg pitch)
	var ny := clampf(total_yaw * 0.25 * weight, deg_to_rad(-18.0), deg_to_rad(18.0))
	var np_a := clampf(total_pitch * 0.22 * weight, deg_to_rad(-10.0), deg_to_rad(10.0))
	if b_neck >= 0:
		var Rn := Basis(Vector3.UP, ny) * Basis(actor_right, np_a)
		apply_bone_world_delta_rot(skel, b_neck, Rn)

	# Tier 2: Head (additional 45% share -> cumulative ~70%, clamped +-32 deg yaw, +-18 deg pitch)
	var hy := clampf((total_yaw - ny) * 0.62 * weight, deg_to_rad(-32.0), deg_to_rad(32.0))
	var hp_a := clampf((total_pitch - np_a) * 0.60 * weight, deg_to_rad(-18.0), deg_to_rad(18.0))
	var Rh := Basis(Vector3.UP, hy) * Basis(actor_right, hp_a)
	apply_bone_world_delta_rot(skel, b_head, Rh)

	# Tier 3: Standalone Eyeballs (+EyeBone L/R A02) — fast ocular lead covering remaining gaze angle!
	# Clamped strictly to +-14 deg yaw and +-9 deg pitch so irises never roll into unnatural white-eye corners!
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
	if ap:
		if ap.has_animation(clip):
			ap.play(clip)
			ap.seek(anim_time, true)
			ap.speed_scale = 0.0
	return inst

func _ready() -> void:
	process_priority = 50
	get_window().size = Vector2i(1920, 1080)
	var env = Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color(0.11, 0.13, 0.18)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.75, 0.80, 0.88)
	env.ambient_light_energy = 0.44
	env.tonemap_mode = Environment.TONE_MAPPER_ACES
	var we = WorldEnvironment.new()
	we.environment = env
	add_child(we)

	var key_light = DirectionalLight3D.new()
	key_light.rotation_degrees = Vector3(-28, 26, 0)
	key_light.light_color = Color(1.0, 0.96, 0.91)
	key_light.light_energy = 0.85
	key_light.shadow_enabled = true
	add_child(key_light)

	var fill_light = DirectionalLight3D.new()
	fill_light.rotation_degrees = Vector3(-14, -135, 0)
	fill_light.light_color = Color(0.70, 0.82, 1.0)
	fill_light.light_energy = 0.36
	add_child(fill_light)

	var rim_light = DirectionalLight3D.new()
	rim_light.rotation_degrees = Vector3(-22, 165, 0)
	rim_light.light_color = Color(0.95, 0.88, 1.0)
	rim_light.light_energy = 0.42
	add_child(rim_light)

	var floor_mi = MeshInstance3D.new()
	var pm = PlaneMesh.new()
	pm.size = Vector2(18, 12)
	floor_mi.mesh = pm
	var fmat = StandardMaterial3D.new()
	fmat.albedo_color = Color(0.15, 0.17, 0.22)
	fmat.roughness = 0.45
	fmat.metallic = 0.12
	floor_mi.material_override = fmat
	add_child(floor_mi)

	cam = Camera3D.new()
	cam.fov = 28.0
	add_child(cam)

	stage_root = Node3D.new()
	add_child(stage_root)
	setup_shot(0)

func setup_shot(idx: int) -> void:
	for c in stage_root.get_children():
		c.queue_free()
	if idx == 0:
		spawn_actor("res://models/chaz.glb", Vector3(-2.55, 0, 0), 180.0, "idle", 0.3)
		spawn_actor("res://models/rika.glb", Vector3(-1.50, 0, 0), 180.0, "idle", 0.3)
		spawn_actor("res://models/rika.glb", Vector3(-0.55, 0, 0), 142.0, "idle", 0.3)
		spawn_actor("res://models/rika.glb", Vector3(0.40, 0, 0), 0.0, "idle", 0.3)
		spawn_actor("res://models/rika.glb", Vector3(1.40, 0, 0), 155.0, "attack1", 0.38)
		spawn_actor("res://models/alys.glb", Vector3(2.48, 0, 0), 180.0, "idle", 0.3)
		cam.fov = 28.0
		cam.look_at_from_position(Vector3(0.0, 1.08, 6.35), Vector3(0.0, 0.90, 0.0), Vector3.UP)
	elif idx == 1:
		# 3-State Macro Portrait:
		# Left (-0.52): Walking -> Straight Ahead Gaze
		# Center (0.00): Cutscene -> Head & Standalone Eyeballs Looking toward Screen-Left Speaker!
		# Right (+0.52): Combat -> Head & Standalone Eyeballs Looking toward Screen-Right Tall Monster Head!
		var r_walk = spawn_actor("res://models/rika.glb", Vector3(-0.54, 0, 0), 180.0, "walk", 0.25)
		var r_left = spawn_actor("res://models/rika.glb", Vector3(0.0, 0, 0), 180.0, "idle", 0.30)
		var r_right = spawn_actor("res://models/rika.glb", Vector3(0.54, 0, 0), 180.0, "idle", 0.30)
		cam.fov = 19.5
		cam.look_at_from_position(Vector3(0.0, 1.48, 2.05), Vector3(0.0, 1.45, 0.0), Vector3.UP)
		set_meta("r_walk", r_walk)
		set_meta("r_left", r_left)
		set_meta("r_right", r_right)
		set_meta("gaze_applied", false)

func _process(_dt: float) -> void:
	frame_cnt += 1
	if shot_idx == 1 and frame_cnt >= 2:
		var rl: Node3D = get_meta("r_left")
		var rr: Node3D = get_meta("r_right")
		if is_instance_valid(rl):
			var sk_l := find_skel(rl)
			if sk_l: sk_l.reset_bone_poses()
			var ap_l := find_anim(rl)
			if ap_l: ap_l.advance(0.0)
			# Look clearly toward Screen-Left speaker (-X in world = character's Right, +X in world = character's Left)
			apply_3tier_gaze(rl, Vector3(-1.45, 1.44, 1.10), 1.0)
		if is_instance_valid(rr):
			var sk_r := find_skel(rr)
			if sk_r: sk_r.reset_bone_poses()
			var ap_r := find_anim(rr)
			if ap_r: ap_r.advance(0.0)
			# Look clearly toward Screen-Right-Up tall monster head (+X, +Y in world)
			apply_3tier_gaze(rr, Vector3(1.85, 2.05, 1.10), 1.0)

	if frame_cnt == 6:
		var img := get_viewport().get_texture().get_image()
		if shot_idx == 0:
			img.save_png(out_dir + "qa_rika_quad_turnaround_mocap.png")
			shot_idx = 1
			frame_cnt = 0
			setup_shot(1)
		elif shot_idx == 1:
			img.save_png(out_dir + "qa_rika_eyeball_gaze_3states.png")
			get_tree().quit()
