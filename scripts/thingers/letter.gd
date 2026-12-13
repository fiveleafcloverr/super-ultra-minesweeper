class_name Letter extends Node2D



func dofx():
	$scale/square.modulate = Color.WHITE;
	$hitsparkscale/hitspark.rotation = randf_range(0, 360);
	$hitsparkscale/hitspark/animator.play("hit");
	(find_parent("main").get_node("shake") as Shake).shake(1.5);
	Global.playsound($typesfx, 0.6);
	await get_tree().create_timer(Global.hitlag).timeout;
	$scale/square.visible = false;
	$letter.visible = false;
	$scale/click.emitting = true;
