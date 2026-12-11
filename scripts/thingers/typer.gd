@tool
extends Node2D


@export var length: int = 8;
var offset: int = 0;
@export var lscale: int = 8;

@export var strings: Array[String] = [];

var text: int = 0;

var letterscn: PackedScene = preload("res://scenes/thingers/letter.tscn");


func _ready():
	text = randi_range(0, strings.size() - 1);
	starttext();
	settheme();

func _process(delta: float) -> void:
	settheme();


func starttext():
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
