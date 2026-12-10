class_name ThingerUI extends Button


var thinger: Thinger:
	set(value):
		thinger = value;
		$name.text = value.name;


var tween: Tween;
var nameplate: Label;
var descplate: Label;


func _ready():
	nameplate = find_parent("sidebar").get_node("info").get_node("name");
	descplate = find_parent("sidebar").get_node("info").get_node("desc");


func clicked():
	
	#find_parent("menu").visible = false;
	Global.lost = false;
	#var board: Board = find_parent("main").get_node("board");
	if thinger.scn != null:
		find_parent("main").get_node("evils").add_child(thinger.scn.instantiate());
	Global.thingerpool.erase(thinger);
	Global.thingersihave.append(thinger);
	Global.nextround.emit();
	

func mouseenter() -> void:
	if tween:
		tween.kill();
	tween = get_tree().create_tween().bind_node(self).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT);
	tween.tween_property($hover, "scale", Vector2(($name.label_settings as LabelSettings).font.get_string_size($name.text).x / 2, 1), 0.4);
	#(find_parent("menu").find_child("name") as Label).text = thinger.name;
	#(find_parent("menu").find_child("desc") as Label).text = thinger.desc;
	nameplate.text = thinger.name;
	descplate.text = thinger.desc;

func mouseexit() -> void:
	if tween:
		tween.kill();
	tween = get_tree().create_tween().bind_node(self).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT);
	tween.tween_property($hover, "scale", Vector2(0, 1), 0.4);
	#(find_parent("menu").find_child("name") as Label).text = "";
	#(find_parent("menu").find_child("desc") as Label).text = "";
	nameplate.text = "";
	descplate.text = "";
