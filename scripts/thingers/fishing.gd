@tool
extends Node2D


@export var angle: float = 0;
@export var dist: float = 16;
@export var barheight: float = 80;

var dragging: bool = false;

var maxtime: float = 360;
var time: float = 0;
var stime: float = 0;

var fishing: bool = false;
var maxfish: float = 180;
var fishamount: float = maxfish;
@export var circrad: float = 12;


func _ready() -> void:
	settheme();
	setbar();
	#fishing = true;
	Global.maxtime *= 1.3;
	time = maxtime;
	fishamount = 0;


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	settheme();
	
	if !Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		dragging = false;
	
	if fishing:
		time = max(0, time - 60 * delta);
	
	if dragging:
		var mangle = ($rod.global_position as Vector2).angle_to_point(get_viewport().get_mouse_position());
		mangle = rad_to_deg(mangle);
		mangle += 90;
		fishamount = min(maxfish, fishamount + max(angle_difference(angle, mangle), 0));
		angle = mangle;
	
	if time == 0 and !Engine.is_editor_hint():
		(find_parent("main").get_node("board") as Board).timer.time -= 60 * delta;
	
	stime += (time - stime) / 25;
	
	setbar();
	queue_redraw();


func setbar():
	$rod/bar.scale.y = (stime / maxtime) * barheight;


func settheme():
	$rod/circle.modulate = Global.getcol(Global.theme.gimmickmain);
	$rod/circle2.modulate = Global.getcol(Global.theme.gimmick3);
	$rod/border.modulate = Global.getcol(Global.theme.border);
	$rod/border.scale.x = $rod/circle.scale.x + Global.borderw;
	$rod/border.scale.y = $rod/circle.scale.y + Global.borderw;
	$rod/handle/border.scale.x = $rod/handle/circle.scale.x + Global.borderw;
	$rod/handle/border.scale.y = $rod/handle/circle.scale.y + Global.borderw;
	$rod/handle/circle.modulate = Global.getcol(Global.theme.gimmickmain);
	$rod/handle.position.x = sin(deg_to_rad(angle)) * dist;
	$rod/handle.position.y = -cos(deg_to_rad(angle)) * dist;
	$rod/handle2.modulate = Global.getcol(Global.theme.gimmick3);
	$rod/border2.modulate = Global.getcol(Global.theme.border);
	$rod/border2.scale.x = $rod/handle2.scale.x + Global.borderw;
	$rod/bar.modulate = Global.getcol(Global.theme.gimmickmain);
	$rod/border3.modulate = Global.getcol(Global.theme.border);
	$rod/border3.scale.x = $rod/bar.scale.x + Global.borderw;
	$rod/border3.scale.y = barheight + Global.borderw / 2;
	$rod/barback.modulate = Global.getcol(Global.theme.gimmickalt);
	$rod/barback.scale.x = $rod/bar.scale.x;
	$rod/barback.scale.y = barheight;


func clicked(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			dragging = true;

func _draw():
	draw_circle($fish.position, ((maxfish - fishamount) / maxfish) * circrad, Color.WHITE, false, 1);
