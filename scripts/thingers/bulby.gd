extends Node2D


var winscn: PackedScene = preload("res://scenes/thingers/window.tscn");


func _ready() -> void:
	Global.maxtime *= 1.1;
	#Global.nextround.connect(func():
		#get_parent().move_child(self, 0);
		#);


func timeout() -> void:
	if !Global.lost and Global.started:
		var scn: Node2D = winscn.instantiate();
		$windows.add_child(scn);
		var board: Board = find_parent("main").get_node("board");
		var xpos: float = board.global_position.x;
		var ypos: float = board.global_position.y;
		xpos += randf_range(-board.find_child("border").global_scale.x / 2 + Global.borderw, board.find_child("border").global_scale.x / 2 - Global.borderw);
		ypos += randf_range(-board.find_child("border").global_scale.y / 2 + Global.borderw, board.find_child("border").global_scale.y / 2 - Global.borderw);
		scn.global_position = Vector2(xpos, ypos);
		scn.global_position.x = clamp(scn.position.x, 48, 320 - 48);
		scn.global_position.y = clamp(scn.position.y, 32, 180 - 32);
		pass;
	$cooldown.wait_time = randf_range(8.2, 13.4);
	$cooldown.start();
