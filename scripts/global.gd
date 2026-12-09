@tool
extends Node


var GRIDSIZE: int = 24;
var lost: bool = false;
var maxtime: int = 600;
var timegain: int = 30;
var round: int = 0;
var hitlag: float = 0.07;
var started: bool = false;
var colour: Color = Color.RED;

signal nextround;

enum TILETYPES {
	EMPTY,
	MINE
};

var THINGERS: Dictionary[String, Thinger] = {
	DUALBOARD = load("res://thingers/dualboard.tres"),
	ME = load("res://thingers/me.tres"),
	BULBY = load("res://thingers/bulby.tres"),
};

var THEMES := {
	RED = load("res://themes/red.tres"),
}

var theme: UITheme = THEMES.RED;

var thingerpool: Array[Thinger] = THINGERS.values();
var thingersihave: Array[Thinger] = [];

func hasthinger(thinger: Thinger):
	return thingersihave.has(thinger);


func win():
	lost = true;
	var menu: Menu = get_parent().get_child(1).find_child("menu");
	menu.visible = true;
	menu.reroll();
	round += 1;
	started = false;


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if Input.is_key_pressed(KEY_ESCAPE):
		get_tree().quit();
	if !Engine.is_editor_hint() and Input.is_key_pressed(KEY_R):
		lost = false;
		get_tree().reload_current_scene();
		thingerpool = THINGERS.values();
		thingersihave = [];
		maxtime = 600;
	
