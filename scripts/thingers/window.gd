extends Node2D


func _ready() -> void:
	$animator.play("open");
	Global.endround.connect(func():
		$animator.stop();
		$animator.play("close");
		);
	Global.lose.connect(func():
		$animator.stop();
		$animator.play("close");
		);


func open() -> void:
	OS.shell_open("https://fiveleafclover.xyz");

func close() -> void:
	$animator.play("close");


func finished(anim_name: StringName) -> void:
	if anim_name == "close":
		queue_free();
