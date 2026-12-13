@tool
class_name Sidebar extends Node2D


var tween: Tween;
var mentween: Tween;

enum MENU {
	GP,
	THINGER,
	PAUSE,
	MAIN,
	WIN
};
var menu: MENU = MENU.MAIN;


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$border.scale.x = $back.scale.x + Global.borderw;
	settheme();
	setnum();
	
	Global.thingerpool.shuffle();
	for i: int in range($pick/thingers.get_child_count()):
		var t: ThingerUI = $pick/thingers.get_child(i);
		if i < Global.thingerpool.size():
			t.thinger = Global.thingerpool[i];
		else:
			t.visible = false;
	
	#startshop();
	
	$pause/thingers/resume/name.text = "resume";
	$pause/thingers/restart/name.text = "restart";
	$pause/thingers/quit/name.text = "quit";
	
	$mm/thingers/new/name.text = "new run";
	$mm/thingers/quit/name.text = "quit";
	
	$winmen/thingers/new/name.text = "menu";
	$winmen/thingers/quit/name.text = "quit";
	
	
	$pause/thingers/resume.click.connect(func():
		menu = MENU.GP;
		find_parent("main").process_mode = Node.PROCESS_MODE_INHERIT;
		swapmenu($pause, $gp);
		tween.parallel().tween_property($info, "position", Vector2(360, 34), 1.2);
		$info/name.text = "";
		$info/desc.text = "";
		);
	$pause/thingers/quit.click.connect(func():
		await $pause/thingers/quit/selectsfx.finished;
		get_tree().quit();
		);
	$pause/thingers/restart.click.connect(func():
		await $pause/thingers/restart/selectsfx.finished;
		Global.restart();
		$info/name.text = "";
		$info/desc.text = "";
		menu = MENU.THINGER;
		$mm.position.x = -80;
		$pick.position.x = 0;
		#Global.nextround.emit();
		#var main: Node2D = find_parent("main");
		#for child in main.get_node("evils").get_children():
			#child.queue_free();
		#main.get_node("board").genBoard(9, 9, 10);
		);
	
	
	$mm/thingers/quit.click.connect(func():
		await $mm/thingers/quit/selectsfx.finished;
		get_tree().quit();
		);
	$mm/thingers/new.click.connect(func():
		menu = MENU.THINGER;
		swapmenu($mm, $pick);
		#Global.nextround.emit();
		);
	
	$winmen/thingers/quit.click.connect(func():
		await $winmen/thingers/quit/selectsfx.finished;
		get_tree().quit();
		);
	$winmen/thingers/new.click.connect(func():
		await $winmen/thingers/new/selectsfx.finished;
		Global.restart();
		#menu = MENU.MAIN;
		#swapmenu($winmen, $mm);
		#Global.nextround.emit();
		#var main: Node2D = find_parent("main");
		#for child in main.get_node("evils").get_children():
			#child.queue_free();
		#main.get_node("board").genBoard(9, 9, 10);
		);
	
	$info/name.text = "super ultra minesweeper";
	$info/desc.text = "super ultra mega hyper high cortisol stress inducing minesweeper the game the movie the sequel to the prequel";
	
	
	Global.endround.connect(func():
		if Global.winning: return;
		startshop();
		);
	
	Global.nextround.connect(func():
		#if menu == MENU.THINGER:
			#Global.playsound($endsfx, 0.2);
		menu = MENU.GP;
		swapmenu($pick, $gp);
		tween.parallel().tween_property($info, "position", Vector2(360, 34), 1.2);
		#if mentween: mentween.kill();
		#mentween = get_tree().create_tween().bind_node(self).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT);
		#mentween.tween_property($info, "position", Vector2(360, 34), 1.2);
		);


func startshop():
	$roundn.text = str(Global.round) + "/11";
	menu = MENU.THINGER;
	swapmenu($gp, $pick);
	tween.parallel().tween_property($info, "position", Vector2(140, 34), 0.6);
	Global.playsound($endsfx, 0.2);
	#if mentween: mentween.kill();
	#mentween = get_tree().create_tween().bind_node(self).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT);
	#mentween.tween_interval(0.4);
	#mentween.tween_property($info, "position", Vector2(140, 34), 0.6);

	Global.thingerpool.shuffle();
	for i: int in range($pick/thingers.get_child_count()):
		var t: ThingerUI = $pick/thingers.get_child(i);
		if i < Global.thingerpool.size():
			t.thinger = Global.thingerpool[i];
		else:
			t.visible = false;


func swapmenu(from: Control, to: Control):
	if tween: tween.kill();
	tween = get_tree().create_tween().bind_node(self).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT);
	tween.tween_property(from, "position", Vector2(-80, 0), 0.6);
	tween.parallel().tween_property(to, "position", Vector2(0, 0), 0.6);


func gomenu():
	menu = MENU.WIN;
	swapmenu($gp, $winmen);
	tween.parallel().tween_property($info, "position", Vector2(140, 34), 0.6);
	Global.playsound($endsfx, 0.2);
	$info/name.text = "you killed him D:";
	$info/desc.text = "hooray!! hooray!! yippee!! you win!! that guy was really evil actually good thing you took him out\n\nthanks for playing!! :3";


func _process(delta: float) -> void:
	settheme();
	setnum();
	
	if Engine.is_editor_hint(): return;
	
	if Input.is_action_just_pressed("pause"):
		if menu == MENU.GP:
			menu = MENU.PAUSE;
			find_parent("main").process_mode = Node.PROCESS_MODE_DISABLED;
			swapmenu($gp, $pause);
			tween.parallel().tween_property($info, "position", Vector2(140, 34), 0.6);
			Global.playsound($endsfx, 0.2);
			$info/name.text = "paused";
			$info/desc.text = "no you dont get to see the board thats cheating >:(";
		elif menu == MENU.PAUSE:
			menu = MENU.GP;
			find_parent("main").process_mode = Node.PROCESS_MODE_INHERIT;
			swapmenu($pause, $gp);
			tween.parallel().tween_property($info, "position", Vector2(360, 34), 1.2);
			Global.playsound($endsfx, 0.2);
			$info/name.text = "";
			$info/desc.text = "";
	


func setnum():
	if Engine.is_editor_hint(): return;
	var board: Board = find_parent("main").get_node("board");
	# mines
	$"gp/mines/front/3".frame = board.flags % 10;
	$"gp/mines/front/2".visible = board.flags >= 10;
	$"gp/mines/front/2".frame = floor(board.flags / 10) % 10;
	$"gp/mines/front/1".visible = board.flags >= 100;
	$"gp/mines/front/1".frame = floor(board.flags / 100) % 10;
	
	# timer
	var seconds: float = board.timer.time / 60;
	$"gp/time/front/3".frame = (seconds * 10 as int) % 10;
	$"gp/time/front/2".frame = seconds as int % 10;
	$"gp/time/front/1".visible = seconds >= 10;
	$"gp/time/front/1".frame = floor(seconds / 10 as int) % 10;
	#if $"gp/time/front/3".frame == 0 and !$clicksfx.playing:
		#Global.playsound($clicksfx);


func settheme():
	$border.modulate = Global.getcol(Global.theme.border);
	$back.modulate = Global.getcol(Global.theme.uimain);
	$gp/minesback.modulate = Global.getcol(Global.theme.uialt);
	$gp/timeback.modulate = Global.getcol(Global.theme.uialt);
	$gp/mines/back.modulate = Global.getcol(Global.theme.counterback);
	$gp/mines/front.modulate = Global.getcol(Global.theme.counterfront);
	$gp/time/back.modulate = Global.getcol(Global.theme.counterback);
	$gp/time/front.modulate = Global.getcol(Global.theme.counterfront);
	$sweeper/circle.scale.x = 48 + Global.borderw;
	$sweeper/circle.scale.y = 48 + Global.borderw;
	$sweeper/circle.modulate = Global.getcol(Global.theme.uialt);
	$info/back.modulate = Global.getcol(Global.theme.border);
	$info/nameplate.modulate = Global.getcol(Global.theme.uimain);
	$info/nameplate.position = Vector2(Global.borderw / 2, Global.borderw / 2);
	$info/descplate.modulate = Global.getcol(Global.theme.uimain);
	$info/descplate.position = Vector2(Global.borderw / 2, $info/nameplate.position.y + $info/nameplate.scale.y + Global.borderw / 2);
	$info/descplate.scale.y = $info/back.scale.y - $info/descplate.position.y - Global.borderw / 2;
	#$info/name.position.y = ($info/nameplate.scale.y - 8) / 2 + $info/nameplate.position.y;
	#$info/name.position.x = $info/name.position.y;
	#var off: float = $info/name.position.y - $info/nameplate.position.y;
	#$info/desc.position.x = $info.name.position.x;
	#$info
