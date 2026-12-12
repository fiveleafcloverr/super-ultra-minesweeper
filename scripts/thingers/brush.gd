@tool
extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.maxtime *= 1.1;


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	settheme();


func settheme():
	$brush/brush.modulate = Global.getcol(Global.theme.gimmickmain);
	$brush/handle.modulate = Global.getcol(Global.theme.gimmickalt);
	$brush/border1.modulate = Global.getcol(Global.theme.border);
	$brush/border2.modulate = Global.getcol(Global.theme.border);
	$brush/border1.scale = $brush/brush.scale + Vector2(Global.borderw, Global.borderw);
	$brush/border2.scale = $brush/handle.scale + Vector2(Global.borderw, Global.borderw);
