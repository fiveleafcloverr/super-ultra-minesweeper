@tool
extends MeshInstance2D



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	modulate = Global.getcol(Global.theme.bg);
