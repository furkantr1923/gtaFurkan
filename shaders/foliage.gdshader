// Ağaç yaprakları: rüzgârda salınım, mevsim rengi, kışın kar örtüsü.
shader_type spatial;
render_mode diffuse_lambert_wrap, specular_disabled, cull_disabled;

global uniform float wind_strength;
global uniform float world_time;
global uniform vec4 season_tint;
global uniform float snow_amount;
global uniform float wetness;

uniform sampler2D leaves : source_color, filter_linear_mipmap, repeat_enable;
uniform vec3 base_color : source_color = vec3(1.0);
uniform float evergreen = 0.0;

varying float vh;
varying vec3 wn;

void vertex() {
	vec3 w = (MODEL_MATRIX * vec4(0.0, 0.0, 0.0, 1.0)).xyz;
	float sway = sin(world_time * (1.2 + wind_strength) + w.x * 0.1 + w.z * 0.13) * (0.05 + wind_strength * 0.25);
	VERTEX.x += sway * max(VERTEX.y - 1.0, 0.0) * 0.15;
	VERTEX.z += sway * 0.6 * max(VERTEX.y - 1.0, 0.0) * 0.12;
	vh = VERTEX.y;
	wn = (MODEL_MATRIX * vec4(NORMAL, 0.0)).xyz;
}

void fragment() {
	vec3 tex = texture(leaves, UV * 2.0).rgb;
	vec3 tint = mix(season_tint.rgb, vec3(1.0), evergreen * 0.8);
	vec3 col = tex * base_color * tint * COLOR.rgb;
	float snow = snow_amount * smoothstep(0.2, 0.8, normalize(wn).y);
	col = mix(col, vec3(0.88, 0.9, 0.94), snow * 0.85);
	ALBEDO = col;
	ROUGHNESS = mix(0.85, 0.4, wetness);
	BACKLIGHT = vec3(0.25, 0.3, 0.12);
}
