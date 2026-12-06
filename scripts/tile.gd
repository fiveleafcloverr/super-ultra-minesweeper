@tool
class_name Tile extends Node2D

var pos: Vector2;
var revealed: bool = false;

func _ready() -> void:
	$scale.scale.x = Global.GRIDSIZE;
	$scale.scale.y = Global.GRIDSIZE;


func reveal():
	$scale/square.visible = false;
	revealed = true;
