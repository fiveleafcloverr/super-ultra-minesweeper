extends Node2D


var boardscn: PackedScene = preload("res://scenes/board.tscn");
var timerscn: PackedScene = preload("res://scenes/timer.tscn");

var mainboard: Board;
var myboard: Board;
var tween: Tween;
var flipped: float = 1;
var timer2: MineTimer;


func _ready() -> void:
	myboard = boardscn.instantiate();
	add_child(myboard);
	mainboard = find_parent("main").find_child("board");
	myboard.position = mainboard.position;
	myboard.name = "board";
	mainboard.scale.x = -1;
	swapboards();
	
	timer2 = timerscn.instantiate();
	find_parent("main").add_child(timer2);
	var timer: MineTimer = find_parent("main").find_child("timer");
	timer2.position = timer.position;
	timer.position.y -= 8;
	timer2.position.y += 8;
	timer2.board = myboard;
	myboard.timer = timer2;
	
	Global.maxtime *= 1.8;
	
	Global.nextround.connect(func():
		myboard.won = false;
		mainboard.won = false;
		);
	

func _process(delta):
	
	if Input.is_action_just_pressed("boardflip") and (!tween or !tween.is_running()) and !Global.lost:
		
		if Global.hasthinger(Global.THINGERS.TYPER):
			var typer: Typer = find_parent("main").get_node("evils/typer");
			if typer.isup: return;
		
		flipped = -flipped;
		Global.playsound($swapsfx);
		var time: float = 0.3;
		if tween: tween.kill();
		tween = get_tree().create_tween().bind_node(self).set_trans(Tween.TRANS_EXPO);
		tween.tween_property(myboard, "scale", Vector2(flipped, 1), time);
		tween.parallel().tween_property(mainboard, "scale", Vector2(-flipped, 1), time);
		await get_tree().create_timer(time / 2).timeout;
		swapboards();
	
	if myboard.won and mainboard.won and !Global.lost and Global.started:
		Global.playsound(myboard.find_child("win"), 0);
		Global.win();
		

func swapboards():
	#swapping time!!
	var b1: Board;
	var b2: Board;
	if get_node("board") == myboard:
		b1 = myboard;
		b2 = mainboard;
	else:
		b1 = mainboard;
		b2 = myboard;
	b1.get_parent().remove_child(b1);
	b2.get_parent().remove_child(b2);
	find_parent("main").add_child(b1);
	find_parent("main").move_child(b1, 0);
	add_child(b2);
	b1.visible = true;
	b2.visible = false;
