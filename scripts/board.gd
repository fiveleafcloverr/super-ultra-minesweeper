@tool
class_name Board extends Node2D


enum TILETYPES {
	EMPTY,
	MINE
}


var tilegrid: Array[Array] = [];
var nodegrid: Array[Array] = [];

var tilescn: PackedScene = preload("res://scenes/tile.tscn");


func genBoard(w: int, h: int):
	tilegrid = [];
	nodegrid = [];
	for i in range(w):
		tilegrid.append([]);
		nodegrid.append([]);
		for j in range(h):
			tilegrid[i].append(TILETYPES.EMPTY);
			var scn: Tile = tilescn.instantiate();
			$tiles.add_child(scn);
			nodegrid[i].append(scn);
			scn.position = Vector2(i - (w) / 2 + 0.5, j - (h) / 2 + 0.5) * Global.GRIDSIZE;
			scn.modulate = Color.WHITE if (i + j) % 2 else Color.GRAY;
			scn.pos = Vector2(i, j);


func _ready() -> void:
	genBoard(8, 8);


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
