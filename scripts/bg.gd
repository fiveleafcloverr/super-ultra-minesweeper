@tool
extends Node2D


func setback():
	$back.modulate = Global.getcol(Global.theme.bgback);
	if haschild("front"):
		$front.modulate = Global.getcol(Global.theme.bgfront);
	if !haschild("front") or get_node("front").scene_file_path != Global.theme.background.resource_path:
		if haschild("front"):
			get_node("front").queue_free();
		var scn: Node = Global.theme.background.instantiate();
		add_child(scn);
		scn.name = "front";
		scn.modulate = Global.getcol(Global.theme.bgfront);


func _ready():
	setback();

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	setback();


func haschild(name: String) -> bool:
	for child in get_children():
		if child.name == name:
			return true;
	return false;
