extends Node2D


var hitsparkscn: PackedScene = preload("");


func blowup():
	pass;


func clicked(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	var board: Board = find_parent("main").get_node("board");
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and !board.blowingup and Global.started:
			if event.is_released():
				Global.started = false;
				Global.lost = false;
				Global.nextround.emit();
				Global.playsound($reset);
				(find_parent("main").get_node("shake") as Shake).shake(2);
			else:
				Global.playsound($tap);
