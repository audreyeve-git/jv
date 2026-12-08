shader_type canvas_item;

uniform vec4 glow_color : source_color = vec4(0.9, 0.7, 1.0, 1.0);
uniform float speed : hint_range(0.5, 5.0) = 2.0;
uniform float ring_count : hint_range(1.0, 10.0) = 4.0;

void fragment() {
	vec4 color = texture(TEXTURE, UV);
	float dist = distance(UV, vec2(0.5));
	float wave = 0.5 + 0.5 * sin(dist * ring_count * 6.28 - TIME * speed);
	color.rgb = mix(color.rgb, glow_color.rgb, wave * 0.6);
	color.a *= 0.6 + 0.4 * wave;
	COLOR = color;
}