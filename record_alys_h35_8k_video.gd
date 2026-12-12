extends Node3D

var cam: Camera3D
var stage_root: Node3D
var frames_dir: String = "res://out/alys_h35_frames/"
var frame_idx: int = 0
const FPS: float = 20.0
const TOTAL_FRAMES: int = 160 # 8.0s at 20 FPS

var macro_actor: Node3D
var act_walk: Node3D
var act_run: Node3D
var act_atk: Node3D
var gaze_st := {"ny": 0.0, "np": 0.0, "hy": 0.0, "hp": 0.0, "ey": 0.0, "ep": 0.0}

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

func update_smooth_gaze(actor: Node3D, target_world: Vector3, dt: float) -> void:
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
	var dir := (target_world - head_origin).normalized()

	var total_yaw := atan2(-dir.dot(actor_right), dir.dot(actor_fwd))
	var total_pitch := asin(clampf(dir.y, -0.90, 0.90))

	var t_ny := clampf(total_yaw * 0.25, deg_to_rad(-18.0), deg_to_rad(18.0))
	var t_np := clampf(total_pitch * 0.22, deg_to_rad(-10.0), deg_to_rad(10.0))
	var t_hy := clampf((total_yaw - t_ny) * 0.62, deg_to_rad(-32.0), deg_to_rad(32.0))
	var t_hp := clampf((total_pitch - t_np) * 0.58, deg_to_rad(-18.0), deg_to_rad(18.0))
	var t_ey := clampf((total_yaw - t_ny - t_hy) * 1.20, deg_to_rad(-14.0), deg_to_rad(14.0))
	var t_ep := clampf((total_pitch - t_np - t_hp) * 1.20, deg_to_rad(-9.0), deg_to_rad(9.0))

	var ae := 1.0 - exp(-18.0 * dt)
	var ah := 1.0 - exp(-6.5 * dt)
	var an := 1.0 - exp(-4.5 * dt)
	gaze_st["ny"] = lerpf(float(gaze_st["ny"]), t_ny, an)
	gaze_st["np"] = lerpf(float(gaze_st["np"]), t_np, an)
	gaze_st["hy"] = lerpf(float(gaze_st["hy"]), t_hy, ah)
	gaze_st["hp"] = lerpf(float(gaze_st["hp"]), t_hp, ah)
	var lag := (t_ny + t_hy) - (float(gaze_st["ny"]) + float(gaze_st["hy"]))
	t_ey = clampf(t_ey + lag * 0.65, deg_to_rad(-14.5), deg_to_rad(14.5))
	gaze_st["ey"] = lerpf(float(gaze_st["ey"]), t_ey, ae)
	gaze_st["ep"] = lerpf(float(gaze_st["ep"]), t_ep, ae)

	if b_neck >= 0:
		apply_bone_world_delta_rot(skel, b_neck, Basis(Vector3.UP, float(gaze_st["ny"])) * Basis(actor_right, float(gaze_st["np"])))
	apply_bone_world_delta_rot(skel, b_head, Basis(Vector3.UP, float(gaze_st["hy"])) * Basis(actor_right, float(gaze_st["hp"])))
	var chr := (Basis(Vector3.UP, float(gaze_st["ny"]) + float(gaze_st["hy"])) * actor_right).normalized()
	var Re := Basis(Vector3.UP, float(gaze_st["ey"])) * Basis(chr, float(gaze_st["ep"]))
	apply_bone_world_delta_rot(skel, b_eyel, Re)
	apply_bone_world_delta_rot(skel, b_eyer, Re)

func set_clip_time(actor: Node3D, clip: String, t: float) -> void:
	var sk := find_skel(actor)
	if sk:
		sk.reset_bone_poses()
	var ap := find_anim(actor)
	if ap and ap.has_animation(clip):
		var alen := maxf(ap.get_animation(clip).length, 0.1)
		ap.play(clip)
		ap.seek(fposmod(t, alen), true)
		ap.speed_scale = 0.0

func _ready() -> void:
	process_priority = 50
	get_window().size = Vector2i(1920, 1080)
	DirAccess.make_dir_recursive_absolute(frames_dir)

	var env = Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color(0.13, 0.15, 0.20)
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
	fmat.albedo_color = Color(0.17, 0.19, 0.25)
	fmat.roughness = 0.55
	floor_mi.material_override = fmat
	add_child(floor_mi)

	cam = Camera3D.new()
	add_child(cam)
	stage_root = Node3D.new()
	add_child(stage_root)

	var ps: PackedScene = load("res://models/alys.glb")
	macro_actor = ps.instantiate()
	macro_actor.rotation_degrees.y = 180.0
	stage_root.add_child(macro_actor)

	act_walk = ps.instantiate()
	act_walk.position = Vector3(-1.15, 0, 0)
	act_walk.rotation_degrees.y = 152.0
	stage_root.add_child(act_walk)

	act_run = ps.instantiate()
	act_run.position = Vector3(0.0, 0, 0)
	act_run.rotation_degrees.y = 140.0
	stage_root.add_child(act_run)

	act_atk = ps.instantiate()
	act_atk.position = Vector3(1.18, 0, 0)
	act_atk.rotation_degrees.y = 162.0
	stage_root.add_child(act_atk)

func _process(_dt: float) -> void:
	if frame_idx > TOTAL_FRAMES:
		get_tree().quit()
		return
	var t := float(frame_idx) / FPS
	if t < 4.2:
		macro_actor.visible = true
		act_walk.visible = false
		act_run.visible = false
		act_atk.visible = false
		set_clip_time(macro_actor, "idle", t)
		var tgt := Vector3(0.0, 1.56, 2.0)
		if t < 1.3:
			tgt = Vector3(-1.35, 1.48, 1.05) # Dart eyes + turn head to Left Speaker
		elif t < 2.8:
			tgt = Vector3(1.55, 2.05, 1.05)  # Sweep eyes first + turn head to Right-Up Boss!
		else:
			tgt = Vector3(0.0, 1.55, 2.20)   # Return smoothly to look straight into camera!
		update_smooth_gaze(macro_actor, tgt, 1.0 / FPS)
		cam.fov = 18.0
		cam.look_at_from_position(Vector3(0.0, 1.53, 1.55), Vector3(0.0, 1.49, 0.0), Vector3.UP)
	else:
		macro_actor.visible = false
		act_walk.visible = true
		act_run.visible = true
		act_atk.visible = true
		var mt := t - 4.2
		act_walk.rotation_degrees.y = 152.0 + mt * 38.0 # Slow turntable while walking to inspect 360-deg hair/back/boots!
		set_clip_time(act_walk, "walk", mt * 1.05)
		set_clip_time(act_run, "run", mt * 0.95)
		set_clip_time(act_atk, "attack1", mt * 0.85)
		cam.fov = 26.0
		cam.look_at_from_position(Vector3(0.0, 1.08, 4.85), Vector3(0.0, 0.90, 0.0), Vector3.UP)

	if frame_idx >= 1:
		var img := get_viewport().get_texture().get_image()
		img.save_jpg("%sframe_%04d.jpg" % [frames_dir, frame_idx - 1], 0.96)
	frame_idx += 1
