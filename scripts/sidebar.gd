@tool
extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$border.scale.x = $back.scale.x + Global.borderw;
	$border.modulate = Global.theme.border;
	$back.modulate = Global.theme.uimain;
	Global.endround.connect(func():
		$ui/roundn.text = str(Global.round) + "/11";
		)


func _process(delta: float) -> void:
	$border.modulate = Global.theme.border;
	$back.modulate = Global.theme.uimain;
