@tool
class_name MineTimer extends Node2D


@export var board: Board;
var time: float = Global.maxtime;
var stime: float = Global.maxtime;
@export var width: float = 200;


func _ready():
	setbar();
	Global.nextround.connect(func():
		time = Global.maxtime;
		setbar();
		);
	Global.endround.connect(func():
		time = Global.maxtime;
		setbar();
		);


func _process(delta: float) -> void:
	if !Global.lost and Global.started and !Engine.is_editor_hint():
		tick(delta);
	
	stime += (time - stime) / 25;
	setbar();
	#$bar.scale.x = (time / Global.maxtime) * 250;

func tick(delta: float):
	time -= 60 * delta;
	if time <= 0:
		find_parent("main").get_node("board").blowup();

func setbar():
	$bar.modulate = Global.getcol(Global.theme.gimmickmain);
	$back.modulate = Global.getcol(Global.theme.gimmick3);
	$bar.scale.x = (min(time, stime) / Global.maxtime) * width;
	$back.scale.x = (max(time, stime) / Global.maxtime) * width;

func addtime(amount: int):
	time = min(Global.maxtime, time + amount);
