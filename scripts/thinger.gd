extends Button



func clicked():
	
	find_parent("menu").visible = false;
	Global.lost = false;
	Global.time = Global.maxtime;
	var board: Board = find_parent("main").find_child("board");
	board.genBoard(10, 10, 10);
	
