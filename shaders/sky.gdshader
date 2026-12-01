// Gökyüzü: gün/gece gradyanı, gün batımı, güneş diski, yıldızlar ve bulut örtüsü.
shader_type sky;
render_mode use_half_res_pass;

global uniform float night_factor;
global uniform float world_time;

uniform vec3 day_top : source_color = vec3(0.16, 0.36, 0.7);
uniform vec3 day_horizon : source_color = vec3(0.6, 0.72, 0.86);
uniform vec3 night_top : source_color = vec3(0.01, 0.015, 0.035);
uniform vec3 night_horizon : source_color = vec3(0.04, 0.05, 0.09);
uniform vec3 sunset_color : source_color = vec3(0.98, 0.5, 0.22);
uniform float cloud_cover = 0.2;
uniform float storm = 0.0;
uniform float fog_amount = 0.0;
uniform vec3 sun_dir = vec3(0.0, 1.0, 0.0);
uniform sampler2D cloud_noise : filter_linear_mipmap, repeat_enable;

float hash3(vec3 p) {
	p = fract(p * 0.3183099 + 0.1);
	p *= 17.0;
	return fract(p.x * p.y * p.z * (p.x + p.y + p.z));
}

void sky() {
	vec3 d = EYEDIR;
	float h = clamp(d.y, -0.2, 1.0);
	vec3 top = mix(day_top, night_top, night_factor);
	vec3 hor = mix(day_horizon, night_horizon, night_factor);
	vec3 col = mix(hor, top, pow(max(h, 0.0), 0.55));
	vec3 sd = normalize(sun_dir);
	float sun_h = sd.y;
	float sunset = clamp(1.0 - abs(sun_h) * 4.0, 0.0, 1.0) * (1.0 - night_factor * 0.6);
	float toward = pow(max(dot(d, sd), 0.0), 3.0);
	col = mix(col, sunset_color, sunset * (0.35 + 0.65 * toward) * (1.0 - smoothstep(0.0, 0.5, h)));
	if (!AT_HALF_RES_PASS) {
		float sun = smoothstep(0.9993, 0.9997, dot(d, sd)) * step(-0.05, sun_h);
		col += vec3(1.0, 0.92, 0.75) * sun * 18.0 * (1.0 - cloud_cover * 0.8);
		col += vec3(1.0, 0.8, 0.55) * pow(max(dot(d, sd), 0.0), 120.0) * 0.6 * (1.0 - night_factor);
		// ay
		vec3 md = -sd;
		float moon = smoothstep(0.9994, 0.9997, dot(d, md));
		col += vec3(0.8, 0.85, 0.95) * moon * 2.0 * night_factor * (1.0 - cloud_cover);
		// yıldızlar
		vec3 sp = floor(d * 380.0);
		float star = step(0.9975, hash3(sp)) * night_factor * smoothstep(0.0, 0.3, h) * (1.0 - cloud_cover);
		col += vec3(star) * (0.6 + 0.4 * sin(world_time * 2.0 + hash3(sp + 4.0) * 30.0));
	}
	// bulutlar
	if (h > 0.0) {
		vec2 cuv = d.xz / (h + 0.12) * 0.25 + vec2(world_time * 0.003, world_time * 0.0015);
		float c = texture(cloud_noise, cuv).r * 0.65 + texture(cloud_noise, cuv * 2.3).g * 0.35;
		float dens = smoothstep(1.0 - cloud_cover * 0.95 - 0.05, 1.05 - cloud_cover * 0.5, c);
		dens *= smoothstep(0.0, 0.12, h);
		vec3 ccol = mix(vec3(0.95, 0.95, 0.97), vec3(0.32, 0.34, 0.38), storm);
		ccol = mix(ccol, vec3(0.05, 0.06, 0.08), night_factor * 0.9);
		ccol = mix(ccol, sunset_color * 0.9, sunset * 0.5);
		col = mix(col, ccol, dens);
	}
	col = mix(col, mix(vec3(0.6, 0.64, 0.68), vec3(0.06, 0.07, 0.09), night_factor), fog_amount * (1.0 - smoothstep(0.0, 0.45, h)));
	col = mix(col, col * 0.5, storm * 0.5);
	COLOR = col;
}
