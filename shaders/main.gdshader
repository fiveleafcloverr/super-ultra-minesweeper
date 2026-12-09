shader_type canvas_item;

uniform sampler2D screen: hint_screen_texture, filter_nearest, repeat_disable;
uniform vec4 blendcol;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	vec4 col = textureLod(screen, SCREEN_UV, 0);
	if (col.r == col.g && col.g == col.b) {
		col *= blendcol;
	}
	COLOR = col;
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
