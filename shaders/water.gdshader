// Su: derinliğe göre renk/şeffaflık, kaydırmalı normal haritaları, kıyıda köpük, Fresnel.
shader_type spatial;
render_mode blend_mix, cull_disabled, diffuse_burley, specular_schlick_ggx, depth_draw_opaque;

global uniform float world_time;
global uniform float wind_strength;
global uniform float night_factor;

uniform sampler2D normal_tex : hint_normal, filter_linear_mipmap, repeat_enable;
uniform sampler2D depth_tex : hint_depth_texture, filter_linear_mipmap;
uniform vec3 shallow : source_color = vec3(0.16, 0.36, 0.38);
uniform vec3 deep : source_color = vec3(0.03, 0.09, 0.14);

void vertex() {
	vec3 w = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	VERTEX.y += sin(w.x * 0.08 + world_time * 1.3) * 0.06 * (0.5 + wind_strength) + cos(w.z * 0.11 + world_time * 1.1) * 0.05 * (0.5 + wind_strength);
}

void fragment() {
	vec3 wpos = (INV_VIEW_MATRIX * vec4(VERTEX, 1.0)).xyz;
	float sp = 0.02 + wind_strength * 0.03;
	vec2 uv1 = wpos.xz * 0.05 + vec2(world_time * sp, world_time * sp * 0.6);
	vec2 uv2 = wpos.xz * 0.09 - vec2(world_time * sp * 0.7, -world_time * sp);
	vec3 n = normalize(texture(normal_tex, uv1).rgb + texture(normal_tex, uv2).rgb - 1.0);
	NORMAL_MAP = mix(vec3(0.5, 0.5, 1.0), n * 0.5 + 0.5, 0.6 + wind_strength * 0.3);
	float depth_raw = texture(depth_tex, SCREEN_UV).r;
	vec4 ndc = vec4(SCREEN_UV * 2.0 - 1.0, depth_raw, 1.0);
	vec4 world = INV_PROJECTION_MATRIX * ndc;
	float scene_z = -world.z / world.w;
	float surf_z = -VERTEX.z;
	float d = clamp(scene_z - surf_z, 0.0, 60.0);
	float t = 1.0 - exp(-d * 0.18);
	vec3 col = mix(shallow, deep, t);
	float foam = (1.0 - smoothstep(0.0, 0.9, d)) * (0.6 + 0.4 * texture(normal_tex, uv1 * 3.0).r);
	col = mix(col, vec3(0.85, 0.9, 0.92), foam * 0.7);
	ALBEDO = col * mix(1.0, 0.35, night_factor);
	ALPHA = clamp(0.55 + t * 0.45 + foam * 0.3, 0.0, 0.97);
	ROUGHNESS = 0.06;
	SPECULAR = 0.6;
	METALLIC = 0.0;
}
