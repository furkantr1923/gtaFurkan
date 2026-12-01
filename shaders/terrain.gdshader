// Arazi: splat haritası ile biyom karışımı, eğimde kaya, irtifada/kışta kar, yağmurda ıslaklık.
shader_type spatial;
render_mode diffuse_burley, specular_schlick_ggx;

global uniform float wetness;
global uniform float snow_amount;
global uniform vec4 season_tint;

uniform sampler2D splat : hint_default_black, filter_linear, repeat_disable;
uniform sampler2D tex_grass : source_color, filter_linear_mipmap_anisotropic, repeat_enable;
uniform sampler2D tex_forest : source_color, filter_linear_mipmap_anisotropic, repeat_enable;
uniform sampler2D tex_sand : source_color, filter_linear_mipmap_anisotropic, repeat_enable;
uniform sampler2D tex_desert : source_color, filter_linear_mipmap_anisotropic, repeat_enable;
uniform sampler2D tex_rock : source_color, filter_linear_mipmap_anisotropic, repeat_enable;
uniform sampler2D tex_pave : source_color, filter_linear_mipmap_anisotropic, repeat_enable;
uniform sampler2D nrm_grass : hint_normal, filter_linear_mipmap_anisotropic, repeat_enable;
uniform sampler2D nrm_rock : hint_normal, filter_linear_mipmap_anisotropic, repeat_enable;
uniform sampler2D macro_noise : hint_default_white, filter_linear_mipmap, repeat_enable;
uniform float world_size = 2048.0;
uniform float tile = 0.14;

varying vec3 wpos;
varying vec3 wnorm;

void vertex() {
	wpos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	wnorm = normalize((MODEL_MATRIX * vec4(NORMAL, 0.0)).xyz);
}

void fragment() {
	vec2 suv = (wpos.xz + world_size * 0.5) / world_size;
	vec4 sp = texture(splat, suv);
	vec2 uv = wpos.xz * tile;
	float macro = texture(macro_noise, wpos.xz * 0.0025).r;
	vec3 grass = texture(tex_grass, uv).rgb * season_tint.rgb;
	vec3 grass_far = texture(tex_grass, uv * 0.21).rgb * season_tint.rgb;
	grass = mix(grass, grass_far, 0.4);
	vec3 forest = texture(tex_forest, uv).rgb * mix(vec3(1.0), season_tint.rgb, 0.7);
	vec3 sand = texture(tex_sand, uv * 0.7).rgb;
	vec3 desert = texture(tex_desert, uv * 0.5).rgb;
	vec3 pave = texture(tex_pave, uv * 1.6).rgb;
	vec3 col = grass;
	col = mix(col, forest, sp.b);
	col = mix(col, desert, sp.g);
	col = mix(col, sand, sp.r);
	col = mix(col, pave, sp.a);
	col *= mix(0.82, 1.15, macro);
	vec3 n = abs(wnorm);
	n /= (n.x + n.y + n.z);
	vec3 rock = texture(tex_rock, wpos.zy * tile).rgb * n.x + texture(tex_rock, uv).rgb * n.y + texture(tex_rock, wpos.xy * tile).rgb * n.z;
	float slope = 1.0 - wnorm.y;
	float rockw = clamp(smoothstep(0.22, 0.42, slope) + smoothstep(80.0, 150.0, wpos.y) * 0.7 * (1.0 - sp.g), 0.0, 1.0);
	rockw *= (1.0 - sp.a);
	col = mix(col, rock, rockw);
	float flat_ = smoothstep(0.45, 0.8, wnorm.y);
	float snow = clamp(smoothstep(165.0, 200.0, wpos.y + macro * 20.0) + snow_amount * smoothstep(0.45, 0.85, wnorm.y) * (1.0 - sp.a * 0.7), 0.0, 1.0) * flat_;
	col = mix(col, vec3(0.9, 0.92, 0.96), snow);
	float wet = wetness * (1.0 - snow);
	ALBEDO = col * mix(1.0, 0.62, wet * 0.85);
	ROUGHNESS = mix(0.94, 0.3, wet * (0.35 + 0.65 * sp.a));
	SPECULAR = 0.35;
	vec3 nm = mix(texture(nrm_grass, uv).rgb, texture(nrm_rock, uv).rgb, rockw);
	NORMAL_MAP = mix(nm, vec3(0.5, 0.5, 1.0), snow * 0.8);
	NORMAL_MAP_DEPTH = 0.8;
}
