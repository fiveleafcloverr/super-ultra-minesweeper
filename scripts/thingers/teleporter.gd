extends Node2D


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position = get_viewport().get_mouse_position();


func _ready() -> void:
	#Global.maxtime *= 1.2;
	Global.endround.connect(func():
		if $animator.is_playing():
			$animator.stop();
			$animator.play("end");
		if $teleportsfx.playing:
			$teleportsfx.stop();
			Global.playsound($cancelsfx);
		);
	Global.lose.connect(func():
		if $animator.is_playing():
			$animator.stop();
			$animator.play("end");
		if $teleportsfx.playing:
			$teleportsfx.stop();
			Global.playsound($cancelsfx);
		);
	#Global.nextround.connect(func():
		#$animator.stop();
		#$animator.play("end");
		#$teleportsfx.stop();
		#Global.playsound($cancelsfx);
		#);



func timeout() -> void:
	if !Global.lost and Global.started:
		$animator.play("teleport");
		Global.playsound($teleportsfx, 0);
	$cooldown.wait_time = randf_range(7.4, 10.6);
	$cooldown.start();


func finished(anim_name: StringName) -> void:
	if anim_name == "teleport":
		#Input.mouse_mode = Input.MOUSE_MODE_HIDDEN;
		var board: Board = find_parent("main").get_node("board");
		var xpos: float = board.global_position.x;
		var ypos: float = board.global_position.y;
		xpos += randf_range(-board.find_child("border").global_scale.x / 2 + Global.borderw, board.find_child("border").global_scale.x / 2 - Global.borderw);
		ypos += randf_range(-board.find_child("border").global_scale.y / 2 + Global.borderw, board.find_child("border").global_scale.y / 2 - Global.borderw);
		get_window().warp_mouse(Vector2(xpos, ypos));
		#Input.mouse_mode = Input.MOUSE_MODE_CONFINED;
		#Input.mouse_mode = Input.MOUSE_MODE_VISIBLE;
		$animator.play("end");
