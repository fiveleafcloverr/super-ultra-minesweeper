@tool
extends Node2D


func _ready() -> void:
	settheme();
	$animator.play("open");
	Global.endround.connect(func():
		$animator.stop();
		$animator.play("close");
		);
	Global.lose.connect(func():
		$animator.stop();
		$animator.play("close");
		);


func settheme():
	$back.modulate = Global.getcol(Global.theme.gimmickalt);
	$close.modulate = Global.getcol(Global.theme.gimmickmain);


func _process(delta: float) -> void:
	settheme();


func open() -> void:
	OS.shell_open("https://fiveleafclover.xyz");

func close() -> void:
	$animator.play("close");


func finished(anim_name: StringName) -> void:
	if anim_name == "close":
		queue_free();
