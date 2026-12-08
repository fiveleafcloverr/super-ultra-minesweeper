extends Node2D


var timer: int = 90;
var pos: Vector2;

func _ready():
	var board: Board = find_parent("main").get_node("board");
	pos = Vector2(randi_range(0, board.width - 1), randi_range(0, board.height - 1));
	while (board.getnode(pos.x, pos.y) as Tile).revealed:
		pos = Vector2(randi_range(0, board.width - 1), randi_range(0, board.height - 1));
	scale.x = Global.GRIDSIZE;
	scale.y = Global.GRIDSIZE;
	position = board.getnode(pos.x, pos.y).position;
	global_position += Vector2(320, 180);
	Global.nextround.connect(func():
		queue_free();
		)

func _process(delta):
	if !Global.lost:
		timer -= 1;
		$ghost1.position.x = timer / scale.x / 2;
		$ghost2.position.x = -timer / scale.x / 2;
		if timer <= 0:
			var board: Board = find_parent("main").get_node("board");
			board.getnode(pos.x, pos.y).reveal();
			queue_free();
