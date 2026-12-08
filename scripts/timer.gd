class_name MineTimer extends Node2D


@export var board: Board;
var time: int = Global.maxtime;


func _ready():
	Global.nextround.connect(func():
		time = Global.maxtime;
		$bar.scale.x = ((time as float) / Global.maxtime) * 500;
		);


func _process(delta: float) -> void:
	if !Global.lost and Global.started:
		time -= 1;
		$bar.scale.x = ((time as float) / Global.maxtime) * 500;
		if time <= 0:
			find_parent("main").get_node("board").blowup();

func addtime(amount: int):
	time = min(Global.maxtime, time + amount);
