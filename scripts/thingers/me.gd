extends Node2D


var inarea: bool = false;
var happiness: float = 200;

var oldpos: Vector2;

var pawscn: PackedScene = preload("res://scenes/thingers/paw.tscn");
var cooldown: float = 0;
var petting: float = 0;

var display: float = 200;


func _ready():
	Global.maxtime *= 1.2;
	Global.endround.connect(func():
		happiness = 200;
		);
	Global.nextround.connect(func():
		happiness = 200;
		);


func _process(delta: float) -> void:
	petting -= 60 * delta;
	if !Global.lost and Global.started:
		happiness = max(0, happiness - 0.1 * 60 * delta);
		cooldown -= 60 * delta;
		if inarea and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			var change: float = (get_viewport().get_mouse_position() - oldpos).length();
			happiness = min(200, happiness + change * 0.4);
			if change > 0:
				if !$petsfx.playing:
					Global.playsound($petsfx, 0.2, 1);
				$colon3/me.play("joy!!");
				petting = 20;
		if randf_range(0, happiness) <= 0.3 and cooldown <= 0 and happiness <= 120:
			$paws.add_child(pawscn.instantiate());
			cooldown = 60;
	display += (happiness - display) / 35;
	$colon3/bar.scale.x = (min(happiness, display) / 200) * 48;
	$colon3/back.scale.x = (max(happiness, display) / 200) * 48;
	$colon3/bar.modulate = Global.getcol(Global.theme.gimmickmain);
	$colon3/back.modulate = Global.getcol(Global.theme.gimmick3);
	#$colon3/bar.position.y = 115 + (200 - happiness) / 4;
	oldpos = get_viewport().get_mouse_position();
	#tryanim("happy");
	if petting <= 0:
		if happiness <= 50:
			$colon3/me.play("angry");
		elif happiness <= 120:
			$colon3/me.play("sad");
		else:
			$colon3/me.play("happy");


#func tryanim(anim: String):
	#if $colon3/me.animation != anim:
		#$colon3/me.animation = anim;
		#$colon3/me.play(anim);
	#else:
		#if !$colon3/me.is_playing():
			#$colon3/me.animation = anim;
			#$colon3/me.play(anim);


func enter() -> void:
	inarea = true;

func exit() -> void:
	inarea = false;
