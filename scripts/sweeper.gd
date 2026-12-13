extends Node2D


var hitsparkscn: PackedScene = preload("res://scenes/hitspark.tscn");

var blowingup: bool = false;
var cooldown: float = 0;
var blownup: float = 0;
var vsp: float = -4;


func blowup():
	blowingup = true;


func _process(delta: float) -> void:
	if blowingup:
		cooldown -= 60 * delta;
		var sh: float = 4;
		$face.position = Vector2(randf_range(-sh, sh), randf_range(-sh, sh));
		(find_parent("main").get_node("shake") as Shake).shake(sh);
		if cooldown <= 0:
			for i in range(1):
				var scn: Node2D = hitsparkscn.instantiate();
				$kabloo.add_child(scn);
				var dir: float = randf_range(0, 360);
				scn.position.x = sin(deg_to_rad(dir)) * 20;
				scn.position.y = cos(deg_to_rad(dir)) * 20;
			cooldown = 8;
			blownup += 1;
			if blownup >= 20:
				Global.playsound($superdie, 0);
			else:
				Global.playsound($blow, 0.3, 0.6 + blownup * 0.01);
	if blownup >= 20:
		blowingup = false;
		vsp += 0.2 * 60 * delta;
		$face.position.x += 1 * delta * 60;
		$face.position.y += vsp * delta * 60;


func clicked(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if blowingup: return;
	var sidebar: Sidebar = find_parent("sidebar");
	if sidebar.menu == sidebar.MENU.PAUSE: return;
	var board: Board = find_parent("main").get_node("board");
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and !board.blowingup and Global.started:
			if event.is_released():
				$face.modulate = Color.GRAY;
				Global.started = false;
				Global.lost = false;
				Global.nextround.emit();
				Global.playsound($reset);
				(find_parent("main").get_node("shake") as Shake).shake(2);
			else:
				$face.modulate = Color.WEB_GRAY;
				Global.playsound($tap);


func enter() -> void:
	$face.modulate = Color.GRAY;

func exit() -> void:
	$face.modulate = Color.WHITE;
