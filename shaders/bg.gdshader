shader_type canvas_item;

uniform sampler2D screen : hint_screen_texture, repeat_disable, filter_nearest;
uniform sampler2D bg;
uniform float blend = 1;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	vec4 scol = textureLod(screen, SCREEN_UV, 0);
	vec4 bcol = textureLod(bg, UV, 0);
	COLOR = mix(scol * bcol * 2.0, scol, blend);
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
