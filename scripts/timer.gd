class_name MineTimer extends Node2D


@export var board: Board;
var time: float = Global.maxtime;


func _ready():
	Global.nextround.connect(func():
		time = Global.maxtime;
		$bar.scale.x = (time / Global.maxtime) * 500;
		);


func _process(delta: float) -> void:
	if !Global.lost and Global.started:
		time -= 60 * delta;
		$bar.scale.x = ((time as float) / Global.maxtime) * 250;
		if time <= 0:
			find_parent("main").get_node("board").blowup();

func addtime(amount: int):
	time = min(Global.maxtime, time + amount);
