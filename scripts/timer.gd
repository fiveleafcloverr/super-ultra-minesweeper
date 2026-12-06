extends Node2D


@export var board: Board;


func _ready() -> void:
	pass # Replace with function body.


func _process(delta: float) -> void:
	if !Global.lost:
		Global.time -= 1;
		$bar.scale.x = ((Global.time as float) / Global.maxtime) * 500;
		if Global.time <= 0:
			board.blowup();
