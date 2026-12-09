@tool
extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$border.scale.x = $back.scale.x + Global.borderw;
	settheme();
	Global.endround.connect(func():
		$ui/roundn.text = str(Global.round) + "/11";
		)


func _process(delta: float) -> void:
	settheme();


func settheme():
	$border.modulate = Global.theme.border;
	$back.modulate = Global.theme.uimain;
	$minesback.modulate = Global.theme.uialt;
	$timeback.modulate = Global.theme.uialt;
