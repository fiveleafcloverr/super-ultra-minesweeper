extends Node2D


func _ready() -> void:
	$hitsparkscale/hitspark.rotation_degrees = randf_range(0, 360);
	$hitsparkscale/hitspark/animator.play("kabloo");



func finished(anim_name: StringName) -> void:
	if anim_name == "kabloo":
		queue_free();
