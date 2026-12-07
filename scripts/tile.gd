@tool
class_name Tile extends Node2D

var pos: Vector2;
var revealed: bool = false;
var board: Board;
var mines: int = 0;
var flagged: bool = false;
var ismine: bool = false;


func _ready() -> void:
	$scale.scale.x = Global.GRIDSIZE;
	$scale.scale.y = Global.GRIDSIZE;
	($mines.label_settings as LabelSettings).font_size = Global.GRIDSIZE;
	board = find_parent("board");
	
	#var tiles := board.gettileneighbours(pos.x, pos.y);
	#var n: int;
	#for tile in tiles:
		#if tile == Global.TILETYPES.MINE:
			#n += 1;
	

func calcneighbours():
	var tiles := board.gettileneighbours(pos.x, pos.y);
	for tile in tiles:
		if tile == Global.TILETYPES.MINE:
			mines += 1;
	if mines == 0:
		$mines.visible = false;
	else:
		$mines.text = str(mines);
	
	if board.gettile(pos.x, pos.y) == Global.TILETYPES.MINE:
		$mines.visible = false;
		$scale/mine.visible = true;
		ismine = true;
	
	#if board.gettile(pos.x, pos.y) == Global.TILETYPES.MINE:
		#flagged = true;
		#$scale/flag.visible = true;


func clicked(event: InputEvent) -> void:
	if event is InputEventMouseButton and !Global.lost:
		if event.pressed:
			if event.button_index == MOUSE_BUTTON_MASK_LEFT:
				if revealed: chord();
				else: reveal();
			if event.button_index == MOUSE_BUTTON_MASK_RIGHT:
				flag();
			


func flag():
	if !revealed:
		flagged = !flagged;
		$scale/flag.visible = flagged;


func reveal():
	# reveal normally
	if !flagged and !revealed:
		
		$scale/square.visible = false;
		revealed = true;
		$scale/click.emitting = true;
		
		if !ismine:
			if !board.placed:
				board.placemines();
				
			board.checkwin();
			
			board.timer.addtime(Global.timegain);
			
			if mines == 0:
				var tiles := board.getnodeneighbours(pos.x, pos.y);
				for tile: Tile in tiles:
					if tile != null and !tile.revealed:
						tile.reveal();
		else:
			if !Global.lost:
				Global.lost = true;
				board.blowup();
	
func chord():
	if revealed:
		var tiles := board.getnodeneighbours(pos.x, pos.y);
		
		var flags = 0;
		for tile: Tile in tiles:
			if tile != null and tile.flagged:
				flags += 1;
		
		if flags == mines:
			for tile: Tile in tiles:
				if tile != null and !tile.revealed:
					tile.reveal();
		
	
