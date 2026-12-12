shader_type canvas_item;

uniform sampler2D screen_tex : hint_screen_texture, filter_linear_mipmap;
uniform float strength = 1.0;
uniform float focus_y = 0.52;
uniform float focus_band = 0.24;

void fragment() {
	vec2 uv = SCREEN_UV;
	vec2 px = SCREEN_PIXEL_SIZE;

	// Smooth miniature-diorama HD-2.5D tilt-shift bokeh disc blur outside the central focus band
	float dist_focus = max(0.0, abs(uv.y - focus_y) - focus_band);
	float blur_amt = smoothstep(0.0, 0.28, dist_focus) * 4.2 * strength;

	vec3 col = texture(screen_tex, uv).rgb;
	if (blur_amt > 0.04) {
		vec3 acc = col * 0.16;
		float wsum = 0.16;
		// 12-tap Vogel golden-angle disc kernel for smooth creamy miniature bokeh!
		for (int i = 0; i < 12; i++) {
			float fi = float(i) + 0.5;
			float r = sqrt(fi / 12.0) * blur_amt;
			float ang = fi * 2.39996323;
			vec2 off = vec2(cos(ang), sin(ang)) * px * r;
			vec3 s = texture(screen_tex, clamp(uv + off, vec2(0.001), vec2(0.999))).rgb;
			// Slight bokeh highlight boost
			float lum = dot(s, vec3(0.299, 0.587, 0.114));
			float bw = 1.0 + smoothstep(0.65, 1.0, lum) * 0.45;
			acc += s * bw;
			wsum += bw;
		}
		col = acc / wsum;
	}

	// Subtle cinematic edge vignette
	vec2 d = (uv - vec2(0.5)) * vec2(1.04, 1.14);
	float vig = clamp(1.0 - dot(d, d) * 0.26 * clamp(strength, 0.5, 1.2), 0.72, 1.0);
	COLOR = vec4(col * vig, 1.0);
}
