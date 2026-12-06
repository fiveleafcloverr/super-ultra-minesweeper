@tool
extends Node


var GRIDSIZE: int = 24;
var lost: bool = false;

enum TILETYPES {
	EMPTY,
	MINE
}


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if Input.is_key_pressed(KEY_ESCAPE):
		get_tree().quit();
	if Input.is_key_pressed(KEY_R):
		lost = false;
		get_tree().reload_current_scene();
	
