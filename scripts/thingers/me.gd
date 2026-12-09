extends Node2D


var inarea: bool = false;
var happiness: float = 200;

var oldpos: Vector2;

var pawscn: PackedScene = preload("res://scenes/thingers/paw.tscn");
var cooldown = 0;


func _ready():
	Global.maxtime *= 1.2;
	Global.nextround.connect(func():
		happiness = 200;
		);


func _process(delta: float) -> void:
	if !Global.lost:
		happiness = max(0, happiness - 0.2 * 60 * delta);
		cooldown -= 60 * delta;
		if inarea and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			happiness = min(200, happiness + (get_viewport().get_mouse_position() - oldpos).length() * 0.1);
		if randf_range(0, happiness) <= 0.6 and cooldown <= 0 and happiness <= 150:
			$paws.add_child(pawscn.instantiate());
			cooldown = 30;
	$colon3/bar.scale.y = happiness / 2;
	$colon3/bar.position.y = 115 + (200 - happiness) / 4;
	oldpos = get_viewport().get_mouse_position();


func enter() -> void:
	inarea = true;

func exit() -> void:
	inarea = false;
