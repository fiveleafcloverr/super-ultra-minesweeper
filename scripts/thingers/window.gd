@tool
extends Node2D


func _ready() -> void:
	settheme();
	$animator.play("open");
	Global.playsound($spawn, 0.1);
	Global.endround.connect(func():
		$animator.stop();
		$animator.play("close");
		Global.playsound($closesfx2, 0.1);
		);
	Global.lose.connect(func():
		$animator.stop();
		$animator.play("close");
		Global.playsound($closesfx2, 0.1);
		);
	Global.nextround.connect(func():
		$animator.stop();
		$animator.play("close");
		Global.playsound($closesfx2, 0.1);
		);


func settheme():
	$back.modulate = Global.getcol(Global.theme.gimmickalt);
	$close.modulate = Global.getcol(Global.theme.gimmickmain);


func _process(delta: float) -> void:
	settheme();


func open() -> void:
	OS.shell_open("https://purple-checkers.itch.io/overclock");

func close() -> void:
	$animator.play("close");
	Global.playsound($closesfx, 0.1);


func finished(anim_name: StringName) -> void:
	if anim_name == "close":
		queue_free();
