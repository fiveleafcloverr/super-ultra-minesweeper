class_name MenuUI extends Button


var tween: Tween;
var nameplate: Label;
var descplate: Label;

signal click;
@export var nametext: String = "";
@export var desctext: String = "";


func _ready():
	nameplate = find_parent("sidebar").get_node("info").get_node("name");
	descplate = find_parent("sidebar").get_node("info").get_node("desc");


func clicked():
	
	#if !Global.lost: return;
	#find_parent("menu").visible = false;
	Global.lost = false;
	#var board: Board = find_parent("main").get_node("board");
	
	Global.playsound($selectsfx, 0.05);
	$flash.visible = true;
	#if find_parent("main").get_node("shake") != null:
	(find_parent("main").get_node("shake") as Shake).shake(2);
	await get_tree().create_timer(Global.hitlag).timeout;
	$flash.visible = false;
	
	click.emit();
	

func mouseenter() -> void:
	if tween:
		tween.kill();
	tween = get_tree().create_tween().bind_node(self).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT);
	tween.tween_property($hover, "scale", Vector2(($name.label_settings as LabelSettings).font.get_string_size($name.text).x / 2, 1), 0.4);
	#(find_parent("menu").find_child("name") as Label).text = thinger.name;
	#(find_parent("menu").find_child("desc") as Label).text = thinger.desc;
	if nametext != "": nameplate.text = nametext;
	if desctext != "": descplate.text = desctext;
	Global.playsound($hoversfx, 0.3);

func mouseexit() -> void:
	if tween:
		tween.kill();
	tween = get_tree().create_tween().bind_node(self).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT);
	tween.tween_property($hover, "scale", Vector2(0, 1), 0.4);
	#(find_parent("menu").find_child("name") as Label).text = "";
	#(find_parent("menu").find_child("desc") as Label).text = "";
	if nametext != "": nameplate.text = "";
	if desctext != "": descplate.text = "";
