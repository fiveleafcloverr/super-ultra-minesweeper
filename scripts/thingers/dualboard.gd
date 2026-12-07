extends Node2D


var boardscn: PackedScene = preload("res://scenes/board.tscn");

var mainboard: Board;
var myboard: Board;
var tween: Tween;
var flipped: float = 1;


func _ready() -> void:
	myboard = boardscn.instantiate();
	add_child(myboard);
	myboard.position = Vector2(320, 180);
	mainboard = find_parent("main").find_child("board");
	mainboard.scale.x = -1;
	swapboards();

func _process(delta):
	
	if Input.is_action_just_pressed("boardflip") and (!tween or !tween.is_running()) and !Global.lost:
		
		flipped = -flipped;
		var time: float = 0.3;
		if tween: tween.kill();
		tween = get_tree().create_tween().bind_node(self).set_trans(Tween.TRANS_EXPO);
		tween.tween_property(myboard, "scale", Vector2(flipped, 1), time);
		tween.parallel().tween_property(mainboard, "scale", Vector2(-flipped, 1), time);
		await get_tree().create_timer(time / 2).timeout;
		swapboards();
	
	if myboard.won and mainboard.won and !Global.lost:
		Global.lost = true;
		var menu: Menu = find_parent("main").find_child("menu");
		menu.visible = true;
		menu.reroll();
		

func swapboards():
	#swapping time!!
	var b1: Board;
	var b2: Board;
	if get_child(1) == myboard:
		b1 = myboard;
		b2 = mainboard;
	else:
		b1 = mainboard;
		b2 = myboard;
	b1.get_parent().remove_child(b1);
	b2.get_parent().remove_child(b2);
	find_parent("main").add_child(b1);
	add_child(b2);
