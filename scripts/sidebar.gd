@tool
extends Node2D


var tween: Tween;
var mentween: Tween;

enum MENU {
	GP,
	THINGER
};
var menu: MENU = MENU.GP;


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$border.scale.x = $back.scale.x + Global.borderw;
	settheme();
	setnum();
	
	startshop();
	
	Global.endround.connect(func():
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


func _process(delta: float) -> void:
	settheme();
	setnum();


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
