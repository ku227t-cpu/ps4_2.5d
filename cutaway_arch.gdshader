shader_type spatial;
render_mode cull_disabled, depth_draw_opaque, specular_schlick_ggx;

uniform sampler2D tex_albedo : source_color, filter_linear_mipmap_anisotropic;
uniform sampler2D tex_normal : hint_normal, filter_linear_mipmap_anisotropic;
uniform float normal_strength = 1.32;
uniform vec3 player_pos = vec3(0.0);
uniform float full_walls = 0.0;
uniform vec3 scene_tint = vec3(1.0, 1.0, 1.0);

varying vec3 v_world_pos;

float hash31(vec3 p) {
	p = fract(p * 0.3183099 + vec3(0.1, 0.2, 0.3));
	p *= 17.0;
	return fract(p.x * p.y * p.z * (p.x + p.y + p.z));
}

void vertex() {
	v_world_pos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

void fragment() {
	vec4 tex = texture(tex_albedo, UV);
	if (tex.a < 0.32) {
		discard;
	}

	vec3 base_col = tex.rgb * COLOR.rgb * scene_tint;

	// Subtle HD-2.5D height & contact richness: gentle ground-contact AO + warm sunlit elevation lift + micro stone/metal variation
	float micro = (hash31(floor(v_world_pos * 14.0)) - 0.5) * 0.035;
	float h_ao = mix(0.90, 1.05, clamp(v_world_pos.y * 0.28, 0.0, 1.0));
	base_col = clamp(base_col * h_ao + micro * base_col, vec3(0.0), vec3(1.5));

	// Clean diorama architectural plinth slice for foreground walls blocking the room
	if (COLOR.a > 0.45 && full_walls < 0.5) {
		float dz = v_world_pos.z - (player_pos.z - 0.35);
		float dx = abs(v_world_pos.x - player_pos.x);
		if (dz > 0.0 && dx < 9.2) {
			float edge_relax = smoothstep(6.8, 9.2, dx);
			float cut_h = player_pos.y + mix(0.48, 2.8, edge_relax);
			if (v_world_pos.y > cut_h) {
				discard;
			}
			if (v_world_pos.y > cut_h - 0.12) {
				base_col *= 0.56;
			}
		}
	}

	// Derive material roughness/metallic response so sci-fi metal panels & wet stone catch crisp HD-2.5D highlights
	float luma = dot(tex.rgb, vec3(0.299, 0.587, 0.114));
	float cool_metal = clamp((tex.b - tex.r) * 1.6, 0.0, 1.0);

	ALBEDO = base_col;
	NORMAL_MAP = texture(tex_normal, UV).rgb;
	NORMAL_MAP_DEPTH = normal_strength;
	ROUGHNESS = clamp(0.76 - 0.28 * cool_metal - 0.10 * smoothstep(0.55, 0.90, luma), 0.30, 0.84);
	METALLIC = clamp(0.05 + 0.32 * cool_metal, 0.04, 0.45);
	SPECULAR = 0.56;
}
