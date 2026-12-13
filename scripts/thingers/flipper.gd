@tool
extends Node2D


var flipped: bool = false;
var oldpos: Vector2 = Vector2(160, 90);

@export var height: float = 24;

var stime: float = 0;


func _ready() -> void:
	Global.maxtime *= 1.3;
	oldpos = get_viewport().get_mouse_position();
	Global.endround.connect(func():
		$timer.stop();
		flipped = false;
		$flipsfx.stop();
		);
	Global.nextround.connect(func():
		$timer.stop();
		flipped = false;
		$flipsfx.stop();
		);
	Global.lose.connect(func():
		$timer.stop();
		flipped = false;
		$flipsfx.stop();
		);


func _physics_process(delta: float) -> void:
	
	if Global.started and $timer.is_stopped() and !Engine.is_editor_hint() and !Global.lost:
		$timer.start();
	
	if flipped and !Engine.is_editor_hint():
		var change: Vector2 = get_viewport().get_mouse_position() - oldpos;
		var pos: Vector2 = get_viewport().get_mouse_position();
		pos = oldpos - change;
		var pad: float = 0;
		if pos.x > pad and pos.x < 320 - pad and pos.y > pad and pos.y < 180 - pad:
			get_window().warp_mouse(oldpos + Vector2(-change.x, -change.y));
	
	oldpos = get_viewport().get_mouse_position();
	setbar();
	
	if Engine.is_editor_hint(): return;
	if !$timer.is_stopped() and !$flipsfx.playing and $timer.time_left <= 1.5:
		Global.playsound($flipsfx, 0);


func setbar():
	var time: float = $timer.time_left;
	if $timer.is_stopped():
		time = $timer.wait_time;
	stime += (time * 60 - stime) / 25;
	$bar/bar.modulate = Global.getcol(Global.theme.gimmickmain);
	$bar/back.modulate = Global.getcol(Global.theme.gimmick3);
	$bar/back.scale.y = (max(time, stime / 60) / $timer.wait_time) * height;
	$bar/bar.scale.y = (min(time, stime / 60) / $timer.wait_time) * height;


func timeout() -> void:
	if !Global.lost:
		(find_parent("main").get_node("shake") as Shake).shake(1);
		flipped = !flipped;
		if flipped:
			$timer.wait_time = 5;
		else:
			$timer.wait_time = 20;
		$timer.start();
