// Mini harita: dairesel maske, dönme, yakınlaştırma ve kenarlık.
shader_type canvas_item;
uniform sampler2D map_tex : filter_linear_mipmap;
uniform vec2 center_uv = vec2(0.5);
uniform float zoom = 0.1;        // görünen alan / harita boyu
uniform float rot = 0.0;
uniform vec4 border_color : source_color = vec4(0.85, 0.64, 0.25, 1.0);
uniform float circular = 1.0;
void fragment() {
	vec2 p = UV - 0.5;
	float r = length(p);
	if (circular > 0.5 && r > 0.5) {
		discard;
	}
	float c = cos(rot);
	float s = sin(rot);
	vec2 q = vec2(p.x * c - p.y * s, p.x * s + p.y * c);
	vec2 uv = center_uv + q * zoom;
	vec4 col = texture(map_tex, uv);
	if (uv.x < 0.0 || uv.y < 0.0 || uv.x > 1.0 || uv.y > 1.0) {
		col = vec4(0.06, 0.1, 0.16, 1.0);
	}
	col.rgb *= 1.15;
	float edge = smoothstep(0.47, 0.49, r) * circular;
	col = mix(col, border_color, edge);
	col.a = 0.94;
	COLOR = col;
}
