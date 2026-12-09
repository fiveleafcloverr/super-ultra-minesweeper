@tool
class_name MineTimer extends Node2D


@export var board: Board;
var time: float = Global.maxtime;
var stime: float = Global.maxtime;
@export var width: float = 200;


func _ready():
	Global.nextround.connect(func():
		time = Global.maxtime;
		$bar.scale.x = (time / Global.maxtime) * width;
		);


func _process(delta: float) -> void:
	if !Global.lost and Global.started and !Engine.is_editor_hint():
		time -= 60 * delta;
		if time <= 0:
			find_parent("main").get_node("board").blowup();
	
	stime += (time - stime) / 25;
	$bar.modulate = Global.theme.back2;
	$back.modulate = Global.theme.cover2;
	$bar.scale.x = (min(time, stime) / Global.maxtime) * width;
	$back.scale.x = (max(time, stime) / Global.maxtime) * width;
	#$bar.scale.x = (time / Global.maxtime) * 250;

func addtime(amount: int):
	time = min(Global.maxtime, time + amount);
