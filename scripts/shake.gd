class_name Shake extends Camera2D


# name clashed  so idk what to call it
var n: float = 0;


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position = Vector2(320 + randf_range(-n, n), 180 + randf_range(-n, n));
	n = max(n - 0.3, 0);

func shake(amount: float):
	n = amount;
