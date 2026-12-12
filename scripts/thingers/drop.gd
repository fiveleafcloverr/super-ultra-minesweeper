extends Node2D


var dropping: bool = false;
var vsp: float = 100;


func _ready() -> void:
	$animator.play("spawn");
	$drop.modulate = Global.getcol(Global.theme.gimmickmain);


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if dropping:
		vsp += 650 * delta;
		position.y += vsp * delta;
	
	if position.y >= 200:
		queue_free();


func finished(anim_name: StringName) -> void:
	if anim_name == "spawn":
		dropping = true;
