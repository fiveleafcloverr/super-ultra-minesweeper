class_name ThingerUI extends Button


var thinger: Thinger:
	set(value):
		thinger = value;
		$name.text = value.name;


func clicked():
	
	find_parent("menu").visible = false;
	Global.lost = false;
	Global.time = Global.maxtime;
	var board: Board = find_parent("main").find_child("board");
	if thinger.scn != null:
		find_parent("main").find_child("evils").add_child(thinger.scn.instantiate());
	Global.thingerpool.erase(thinger);
	Global.thingersihave.append(thinger);
	board.genBoard(10, 10, 10);
	

func mouseenter() -> void:
	(find_parent("menu").find_child("name") as Label).text = thinger.name;
	(find_parent("menu").find_child("desc") as Label).text = thinger.desc;

func mouseexit() -> void:
	(find_parent("menu").find_child("name") as Label).text = "";
	(find_parent("menu").find_child("desc") as Label).text = "";
