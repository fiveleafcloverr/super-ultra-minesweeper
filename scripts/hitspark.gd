extends Node2D


func _ready() -> void:
	$hitsparkscale/hitspark/animator.play("kabloo2");



func finished(anim_name: StringName) -> void:
	if anim_name == "kabloo2":
		queue_free();
