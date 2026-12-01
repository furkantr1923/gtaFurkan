// Gece yanan lambalar (sokak lambası, tabelalar): emisyon night_factor ile ölçeklenir.
shader_type spatial;
render_mode diffuse_burley;
global uniform float night_factor;
uniform vec3 lamp_color : source_color = vec3(1.0, 0.8, 0.5);
uniform float energy = 4.0;
uniform float always_on = 0.0;
void fragment() {
	float on = max(night_factor, always_on);
	ALBEDO = mix(lamp_color * 0.35, lamp_color, on);
	EMISSION = lamp_color * energy * on;
	ROUGHNESS = 0.3;
}
