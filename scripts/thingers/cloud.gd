extends Node2D


var dropscn: PackedScene = preload("res://scenes/thingers/drop.tscn");


func _ready() -> void:
	Global.maxtime *= 1.2;


func _process(delta: float) -> void:
	if randf_range(0, 1) <= 0.1:
		var scn: Node2D = dropscn.instantiate();
		$rain.add_child(scn);
		scn.position.x = randf_range(16, 304);
