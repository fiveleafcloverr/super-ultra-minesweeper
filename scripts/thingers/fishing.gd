@tool
extends Node2D


@export var angle: float = 0;
@export var dist: float = 16;
@export var barheight: float = 80;

var dragging: bool = false;

var maxtime: float = 420;
var time: float = 0;
var stime: float = 0;

var fishing: bool = false;
var maxfish: float = 30;
var fishamount: float = maxfish;
@export var circrad: float = 0;
var fishx: float = 0;
var fishy: float = 0;


func _ready() -> void:
	settheme();
	setbar();
	#fishing = true;
	Global.maxtime *= 1.4;
	time = maxtime;
	fishamount = 0;
	#startfish();
	Global.lose.connect(func():
		kill();
		);
	Global.endround.connect(func():
		kill();
		);
	Global.nextround.connect(func():
		kill();
		);


func kill():
	if fishing:
		$fish/animator.play("kill");
		fishing = false;
		$cooldown.start();
		time = maxtime;


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	settheme();
	
	if !Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		dragging = false;
	
	if fishing:
		time = max(0, time - 60 * delta);
		if time == 0 and !Engine.is_editor_hint():
			(find_parent("main").get_node("board") as Board).timer.tick(delta);
	
	if dragging:
		var mangle = ($rod.global_position as Vector2).angle_to_point(get_viewport().get_mouse_position());
		mangle = rad_to_deg(mangle);
		mangle += 90;
		mangle = round(mangle / 15) * 15;
		if mangle != angle:
			$click.pitch_scale = 0.7 + sin(deg_to_rad(mangle + 90)) * 0.15;
			if !$click.playing:
				$click.play();
		if fishing:
			fishamount = min(maxfish, fishamount + max(abs(angle_difference(deg_to_rad(angle), deg_to_rad(mangle))), 0));
		angle = mangle;
	
	stime += (time - stime) / 25;
	
	if !Engine.is_editor_hint() and fishing:
		$fish.position.x += fishx;
		$fish.position.y += fishy;
		
		if $fish.position.x <= boardl() or $fish.position.x >= boardr():
			fishx = -fishx;
			$fish.position.x = clamp($fish.position.x, boardl(), boardr());
			(find_parent("main").get_node("shake") as Shake).shake(1);
			Global.playsound($bounce);
		if $fish.position.y <= boardu() or $fish.position.y >= boardd():
			fishy = -fishy;
			$fish.position.y = clamp($fish.position.y, boardu(), boardd());
			(find_parent("main").get_node("shake") as Shake).shake(1);
			Global.playsound($bounce);
		
		if fishamount >= maxfish:
			var board: Board = find_parent("main").get_node("board");
			var corner: Vector2 = board.getnode(0, 0).global_position - Vector2(Global.GRIDSIZE / 2, Global.GRIDSIZE / 2);
			var pos: Vector2;
			pos.x = floor(($fish.position.x - corner.x) / Global.GRIDSIZE);
			pos.y = floor(($fish.position.y - corner.y) / Global.GRIDSIZE);
			pos.x = clamp(pos.x, 0, board.width - 1);
			pos.y = clamp(pos.y, 0, board.height - 1);
			var tile: Tile = board.getnode(pos.x, pos.y);
			if tile.flagged:
				tile.flag();
			tile.reveal();
			$fish/animator.play("kill2");
			fishamount = 0;
			fishing = false;
			time = maxtime;
			$cooldown.start();
			(find_parent("main").get_node("shake") as Shake).shake(2);
			Global.playsound($catch, 0.05);
	
	setbar();
	queue_redraw();


func startfish():
	Global.playsound($spawn);
	fishing = true;
	$fish/animator.play("spawn");
	var dir: float = 45 + randf_range(-20, 20);
	dir += randi_range(0, 3) * 90;
	var sp: float = 0.3;
	fishx = sin(deg_to_rad(dir)) * sp;
	fishy = cos(deg_to_rad(dir)) * sp;
	if !Engine.is_editor_hint():
		$fish.position.x = randf_range(boardl(), boardr());
		$fish.position.y = randf_range(boardu(), boardd());


func boardl():
	var board: Board = find_parent("main").get_node("board");
	return board.position.x - (board.width * Global.GRIDSIZE) / 2;

func boardr():
	var board: Board = find_parent("main").get_node("board");
	return board.position.x + (board.width * Global.GRIDSIZE) / 2;

func boardu():
	var board: Board = find_parent("main").get_node("board");
	return board.position.y - (board.height * Global.GRIDSIZE) / 2;

func boardd():
	var board: Board = find_parent("main").get_node("board");
	return board.position.y + (board.height * Global.GRIDSIZE) / 2;

func boardbounds():
	var board: Board = find_parent("main").get_node("board");
	return Vector2(board.width * Global.GRIDSIZE / 2, board.height * Global.GRIDSIZE / 2);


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
	if circrad <= 0: return;
	draw_circle($fish.position, ((maxfish - fishamount) / maxfish) * circrad, Color.WHITE, false, 1);


func timeout() -> void:
	$cooldown.wait_time = randf_range(9.6, 16.4);
	if !Global.lost and Global.started:
		startfish();
	else:
		$cooldown.start();
