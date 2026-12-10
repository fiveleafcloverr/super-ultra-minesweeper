@tool
extends Node2D


@export var width: float = 12;
@export var speed: float = 0.1;

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x += speed * delta * 60;
	if position.x >= width:
		position.x -= width;
