extends Node2D


var timer: int = 90;
var pos: Vector2;

func _ready():
	Global.playsound($pawsfx, 0.2, 0.9);
	var board: Board = find_parent("main").get_node("board");
	pos = Vector2(randi_range(0, board.width - 1), randi_range(0, board.height - 1));
	while (board.getnode(pos.x, pos.y) as Tile).revealed:
		pos = Vector2(randi_range(0, board.width - 1), randi_range(0, board.height - 1));
	#scale.x = Global.GRIDSIZE;
	#scale.y = Global.GRIDSIZE;
	global_position = board.getnode(pos.x, pos.y).global_position;
	Global.nextround.connect(func():
		$animator.stop();
		$animator.play("kill");
		);
	Global.endround.connect(func():
		$animator.stop();
		$animator.play("kill");
		);
	Global.lose.connect(func():
		$animator.stop();
		$animator.play("kill");
		);
	$animator.play("paw");
	$flash.scale.x = Global.GRIDSIZE;
	$flash.scale.y = Global.GRIDSIZE;

#func _process(delta):
	#if !Global.lost:
		#timer -= 1;
		#$ghost1.position.x = timer / scale.x / 2;
		#$ghost2.position.x = -timer / scale.x / 2;
		#if timer <= 0:
			#var board: Board = find_parent("main").get_node("board");
			#board.getnode(pos.x, pos.y).reveal();
			#queue_free();

func _process(delta):
	if Engine.is_editor_hint(): return;
	var board: Board = find_parent("main").get_node("board");
	global_position = board.getnode(pos.x, pos.y).global_position;


func finished(anim_name: StringName) -> void:
	if anim_name == "paw":
		var board: Board = find_parent("main").get_node("board");
		if !board.blowingup and !Global.lost:
			var tile: Tile = board.getnode(pos.x, pos.y);
			if tile.flagged:
				$flash.visible = true;
				Global.playsound($failsfx, 0.3);
				(find_parent("main").get_node("shake") as Shake).shake(1);
				await get_tree().create_timer(Global.hitlag * 2).timeout;
				$flash.visible = false;
			else:
				tile.clickthing();
		
	queue_free();
