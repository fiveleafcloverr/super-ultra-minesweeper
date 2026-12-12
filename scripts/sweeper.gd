extends Node2D




func clicked(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	var board: Board = find_parent("main").get_node("board");
	if event is InputEventMouseButton:
		if event.is_released():
			if event.button_index == MOUSE_BUTTON_LEFT and !board.blowingup and Global.started:
				Global.started = false;
				Global.lost = false;
				Global.nextround.emit();
				(find_parent("main").get_node("shake") as Shake).shake(2);
