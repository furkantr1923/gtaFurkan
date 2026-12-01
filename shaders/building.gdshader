// Binalar (MultiMesh): örnek başına boyut INSTANCE_CUSTOM.xyz, tohum .w. Cephe dokusu alfa kanalında pencere maskesi.
// Gece rastgele pencereler yanar (emisyon). Çatıda kar, yağmurda ıslaklık.
shader_type spatial;
render_mode diffuse_burley, specular_schlick_ggx;

global uniform float wetness;
global uniform float snow_amount;
global uniform float night_factor;

uniform sampler2D facade : source_color, filter_linear_mipmap_anisotropic, repeat_enable;
uniform sampler2D roof_tex : source_color, filter_linear_mipmap_anisotropic, repeat_enable;
uniform vec2 bay = vec2(7.0, 6.4);
uniform float lit_ratio = 0.45;
uniform vec3 window_light : source_color = vec3(1.0, 0.78, 0.48);
uniform float ground_floor_shop = 0.0;

varying vec3 lp;
varying vec3 ln;
varying vec4 cust;
varying vec4 icol;

float hash(vec2 p) {
	return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

void vertex() {
	cust = INSTANCE_CUSTOM;
	icol = COLOR;
	lp = VERTEX * cust.xyz;
	ln = NORMAL;
}

void fragment() {
	vec3 col;
	float rough = 0.8;
	float metal = 0.0;
	vec3 emit = vec3(0.0);
	float h = cust.y;
	float hy = lp.y + h * 0.5;
	if (abs(ln.y) > 0.5) {
		col = texture(roof_tex, lp.xz * 0.15).rgb;
		col = mix(col, vec3(0.9, 0.92, 0.95), snow_amount * step(0.5, ln.y));
	} else {
		vec2 fuv = (abs(ln.x) > 0.5) ? vec2(lp.z * sign(ln.x), hy) : vec2(-lp.x * sign(ln.z), hy);
		vec2 uvp = fuv / bay;
		vec4 f = texture(facade, uvp);
		col = f.rgb * mix(vec3(1.0), icol.rgb, 0.55);
		float win = 1.0 - smoothstep(0.6, 0.8, f.a);
		// kat bandı: zemin kat dükkan vitrini
		if (ground_floor_shop > 0.5 && hy < 3.6) {
			float pane = step(0.08, fract(fuv.x / 3.5)) * step(fract(fuv.x / 3.5), 0.92) * step(0.4, hy) * step(hy, 3.1);
			col = mix(col * 0.6, vec3(0.12, 0.15, 0.18), pane);
			win = pane;
		}
		vec2 cell = floor(uvp * 2.0) + vec2(cust.w * 17.0, 0.0);
		float lit = step(1.0 - lit_ratio, hash(cell));
		float flicker = 0.85 + 0.15 * hash(cell + 3.1);
		emit = window_light * win * lit * night_factor * 0.85 * flicker;
		if (ground_floor_shop > 0.5 && hy < 3.6) {
			emit = window_light * win * night_factor * 1.3;
		}
		rough = mix(0.85, 0.12, win);
		metal = win * 0.3;
		// zemin seviyesinde kir
		col *= mix(0.7, 1.0, smoothstep(0.0, 1.2, hy));
	}
	float wet = wetness * 0.8;
	ALBEDO = col * mix(1.0, 0.72, wet);
	ROUGHNESS = mix(rough, rough * 0.4, wet);
	METALLIC = metal;
	EMISSION = emit;
}
