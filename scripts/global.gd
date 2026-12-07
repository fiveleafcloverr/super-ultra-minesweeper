@tool
extends Node


var GRIDSIZE: int = 24;
var lost: bool = false;
var maxtime: int = 1000;
var time: int = maxtime;
var timegain: int = 30;

enum TILETYPES {
	EMPTY,
	MINE
};

const THINGERS: Array[Thinger] = [
	preload("res://thingers/dualboard.tres"),
	preload("res://thingers/me.tres"),
	preload("res://thingers/bulby.tres"),
];

var thingerpool: Array[Thinger] = THINGERS.duplicate();


func addtime(amount: int):
	time = min(maxtime, time + amount);


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if Input.is_key_pressed(KEY_ESCAPE):
		get_tree().quit();
	if !Engine.is_editor_hint() and Input.is_key_pressed(KEY_R):
		lost = false;
		time = maxtime;
		get_tree().reload_current_scene();
	
