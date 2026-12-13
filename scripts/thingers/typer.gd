@tool
class_name Typer extends Node2D


@export var length: int = 8;
var offset: int = 0;
@export var lscale: int = 8;

@export var strings: Array[String] = [];

var text: int = 0;

var letterscn: PackedScene = preload("res://scenes/thingers/letter.tscn");


var tween: Tween;
var isup: bool = false;


func _ready():
	Global.maxtime *= 1.8;
	settheme();
	Global.endround.connect(func():
		down();
		);
	Global.lose.connect(func():
		down();
		);


func _process(delta: float) -> void:
	settheme();


func down():
	if tween:
		tween.kill();
	Global.mlock = false;
	tween = get_tree().create_tween().bind_node(self).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO);
	tween.tween_property(self, "position", Vector2(200, 200), 0.6);
	if isup:
		Global.playsound($slide);
	$cooldown.start();
	isup = false;


func up():
	if tween:
		tween.kill();
	Global.mlock = true;
	tween = get_tree().create_tween().bind_node(self).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO);
	tween.tween_property(self, "position", Vector2(200, 164), 0.6);
	if !isup:
		Global.playsound($slide);
	isup = true;
	starttext();


func starttext():
	offset = 0;
	text = randi_range(0, strings.size() - 1);
	for letter in $letters.get_children():
		letter.queue_free();
	for i in strings[text].length():
		var char: String = strings[text][i];
		var scn: Node2D = letterscn.instantiate();
		$letters.add_child(scn);
		scn.position.x = i * lscale;
		scn.get_node("letter").text = char;
		scn.get_node("scale/square").modulate = Global.getcol(Global.theme.cover1) if (i % 2) else Global.getcol(Global.theme.cover2);
		scn.get_node("scale/click").modulate = scn.get_node("scale/square").modulate;


func typeletter():
	var l: Letter = $letters.get_child(0);
	l.reparent($fx);
	l.dofx();
	offset += 1;
	if !Engine.is_editor_hint():
		var timer: MineTimer = find_parent("main").get_node("board").timer;
		timer.time = min(Global.maxtime, timer.time + 8);
	if offset >= strings[text].length():
		down();


func _unhandled_input(event: InputEvent) -> void:
	if offset >= strings[text].length(): return;
	if event is InputEventKey:
		if event.pressed:
			var key: String = String.chr(event.unicode);
			if key.to_lower() == strings[text][offset].to_lower():
				typeletter();


func settheme():
	$back.scale.x = length * lscale + Global.borderw;
	$back.scale.y = lscale + Global.borderw;
	$back.modulate = Global.getcol(Global.theme.border);
	$letters.position.x = $back.scale.x / -2 + Global.borderw / 2 + lscale / 2;
	for i in range($letters.get_child_count()):
		var l: Node2D = $letters.get_child(i);
		l.visible = true if (i < length and i >= 0) else false;
		l.position.x = (i) * lscale;


func timeout() -> void:
	$cooldown.wait_time = randf_range(16.4, 22.2);
	if !Global.lost and Global.started:
		up();
	else:
		$cooldown.start();
