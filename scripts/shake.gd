class_name Shake extends Camera2D


# name clashed  so idk what to call it
var n: float = 0;


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position = Vector2(160 + randf_range(-n, n), 90 + randf_range(-n, n));
	n = max(n - 0.3, 0);

func shake(amount: float):
	n = amount;
	position = Vector2(160 + max(randf_range(-n, n), 1), 90 + max(randf_range(-n, n), 1));
