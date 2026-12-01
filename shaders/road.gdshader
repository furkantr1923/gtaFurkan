// Yol: asfalt + ABD tarzı şerit çizgileri (sarı orta çift çizgi, beyaz kesikli/kenar), yağmurda su birikintileri.
// UV.x = merkezden yanal mesafe (m), UV.y = boyuna mesafe (m)
// COLOR.r = yol genişliği / 40, COLOR.g = işaret tipi (0 yok, 0.25 şehir, 0.5 otoyol, 0.75 toprak, 1 yaya geçidi), COLOR.b = yön başına şerit / 4
shader_type spatial;
render_mode diffuse_burley, specular_schlick_ggx;

global uniform float wetness;
global uniform float snow_amount;

uniform sampler2D tex_asphalt : source_color, filter_linear_mipmap_anisotropic, repeat_enable;
uniform sampler2D nrm_asphalt : hint_normal, filter_linear_mipmap_anisotropic, repeat_enable;
uniform sampler2D tex_dirt : source_color, filter_linear_mipmap_anisotropic, repeat_enable;
uniform sampler2D macro_noise : hint_default_white, filter_linear_mipmap, repeat_enable;

float band(float x, float c, float w) {
	float fw = fwidth(x) * 1.2;
	return smoothstep(c - w * 0.5 - fw, c - w * 0.5, x) * (1.0 - smoothstep(c + w * 0.5, c + w * 0.5 + fw, x));
}

void fragment() {
	float W = COLOR.r * 40.0;
	float typ = COLOR.g;
	float lanes = floor(COLOR.b * 4.0 + 0.5);
	float x = UV.x;
	float ax = abs(x);
	float y = UV.y;
	vec2 tuv = vec2(x, y) * 0.22;
	vec3 base = texture(tex_asphalt, tuv).rgb;
	float macro = texture(macro_noise, vec2(x, y) * 0.01 + COLOR.r).r;
	base *= mix(0.85, 1.12, macro);
	float mark_white = 0.0;
	float mark_yellow = 0.0;
	if (typ > 0.6 && typ < 0.9) {
		base = texture(tex_dirt, tuv * 0.8).rgb * 0.9;
	} else if (typ > 0.9) {
		// yaya geçidi şeritleri
		mark_white = step(0.5, fract(x / 1.2)) * step(0.6, 1.0 - abs(fract(y) - 0.5) * 0.0);
	} else if (typ > 0.1) {
		mark_yellow = band(ax, 0.16, 0.12);
		mark_white = band(ax, W * 0.5 - 0.35, 0.15);
		if (lanes > 1.5) {
			float lane_w = (W * 0.5) / lanes;
			float dash = step(fract(y / 9.0), 0.45);
			mark_white += band(ax, lane_w, 0.13) * dash;
		}
	}
	float wear = smoothstep(0.25, 0.75, texture(macro_noise, vec2(x * 0.3, y * 0.05)).g);
	vec3 col = base;
	col = mix(col, vec3(0.85, 0.85, 0.82), clamp(mark_white, 0.0, 1.0) * mix(0.9, 0.55, wear));
	col = mix(col, vec3(0.86, 0.66, 0.18), mark_yellow * mix(0.9, 0.6, wear));
	float puddle = smoothstep(0.55, 0.7, texture(macro_noise, vec2(x, y) * 0.035).b) * wetness;
	float wet = clamp(wetness * 0.8 + puddle, 0.0, 1.0);
	col = mix(col, col * 0.55, wet * 0.7);
	col = mix(col, vec3(0.88, 0.9, 0.93), snow_amount * 0.55 * (1.0 - smoothstep(0.0, W * 0.3, ax)) * 0.6 + snow_amount * 0.35);
	ALBEDO = col;
	ROUGHNESS = mix(0.88, 0.08, wet);
	SPECULAR = mix(0.4, 0.7, wet);
	NORMAL_MAP = mix(texture(nrm_asphalt, tuv).rgb, vec3(0.5, 0.5, 1.0), puddle);
}
