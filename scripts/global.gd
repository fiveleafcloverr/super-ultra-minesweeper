@tool
extends Node


var GRIDSIZE: int = 12;
var lost: bool = true;
var maxtime: int = 600;
var timegain: int = 30;
var round: int = 1;
var hitlag: float = 0.07;
var started: bool = false;
var borderw: float = 6;
var mlock: bool = false;

signal nextround;
signal endround;
signal lose;

enum TILETYPES {
	EMPTY,
	MINE
};

var THINGERS: Dictionary[String, Thinger] = {
	DUALBOARD = load("res://thingers/dualboard.tres"),
	ME = load("res://thingers/me.tres"),
	BULBY = load("res://thingers/bulby.tres"),
	TELEPORTER = load("res://thingers/teleporter.tres"),
	MEMORY = load("res://thingers/memory.tres"),
	TYPER = load("res://thingers/typer.tres"),
	FISHING = load("res://thingers/fishing.tres"),
	FLAGS = load("res://thingers/flags.tres"),
	BRUSH = load("res://thingers/brush.tres"),
	FLIPPER = load("res://thingers/flipper.tres"),
	#CLOUD = load("res://thingers/cloud.tres"),
	INCREMENTER = load("res://thingers/incrementer.tres"),
};

var THEMES := {
	RED = load("res://themes/red.tres"),
}

var theme: UITheme = THEMES.RED;

func getcol(index: int):
	return theme.palette[index];

var thingerpool: Array[Thinger] = THINGERS.values();
var thingersihave: Array[Thinger] = [];

func hasthinger(thinger: Thinger):
	return thingersihave.has(thinger);


func playsound(snd: AudioStreamPlayer, range: float = 0.4, offset: float = 1):
	snd.pitch_scale = randf_range(offset - range / 2, offset + range / 2);
	snd.play();


func win():
	lost = true;
	#var menu: Menu = get_parent().get_child(1).find_child("menu");
	#menu.visible = true;
	#menu.reroll();
	round += 1;
	started = false;
	await get_tree().create_timer(0.5).timeout;
	endround.emit();


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if Input.is_key_pressed(KEY_ESCAPE):
		get_tree().quit();
	if !Engine.is_editor_hint() and Input.is_key_pressed(KEY_TAB):
		lost = false;
		get_tree().reload_current_scene();
		thingerpool = THINGERS.values();
		thingersihave = [];
		maxtime = 600;
		round = 1;
		started = false;
