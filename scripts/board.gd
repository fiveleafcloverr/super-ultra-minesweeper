@tool
class_name Board extends Node2D


var tilegrid: Array[Array] = [];
var nodegrid: Array[Array] = [];
var width: int = 0;
var height: int = 0;
var mines: int = 0;
var placed: bool = false;
var won: bool = false;
var timer: MineTimer;
var sfxcooldown: float = 0;
var flags: int = 0;
var blowingup: bool = false;

var tilescn: PackedScene = preload("res://scenes/tile.tscn");

var dir: int = 0;
var tween: Tween;


func genBoard(w: int, h: int, m: int):
	
	Global.GRIDSIZE = 12;
	if h > 10 or w > 16:
		Global.GRIDSIZE = 8;
		if h > 16 or w > 24:
			Global.GRIDSIZE = 6;
		
	
	width = w;
	height = h;
	mines = min(m, w * h - 9);
	flags = mines;
	placed = false;
	won = false;
	$border.scale.x = Global.GRIDSIZE * w + Global.borderw;
	$border.scale.y = Global.GRIDSIZE * h + Global.borderw;
	$border.modulate = Global.getcol(Global.theme.border);
	
	for tile: Tile in $tiles.get_children():
		tile.queue_free();
	
	# initialise board
	tilegrid = [];
	nodegrid = [];
	for i in range(w):
		tilegrid.append([]);
		nodegrid.append([]);
		for j in range(h):
			tilegrid[i].append(Global.TILETYPES.EMPTY);
			var scn: Tile = tilescn.instantiate();
			# change some tile stuff
			scn.position = Vector2(i - (w) / 2 + 0.5 * ((w + 1) % 2), j - (h) / 2 + 0.5 * ((h + 1) % 2)) * Global.GRIDSIZE;
			#scn.find_child("scale").modulate = Color.WHITE if (i + j) % 2 else Color(0.8, 0.8, 0.8, 1.0);
			#scn.find_child("mines").modulate = Color.WHITE if (i + j) % 2 else Color(0.8, 0.8, 0.8, 1.0);
			#var s: Node = scn.find_child("scale");
			#var l: Node = scn.find_child("mines");
			#s.modulate = Global.colour;
			#l.modulate = Global.colour;
			#if (i + j) % 2:
				#s.modulate = s.modulate.lerp(Color.BLACK, 1.0);
				#l.modulate = l.modulate.lerp(Color.BLACK, 0.2);
			scn.pos = Vector2(i, j);
			$tiles.add_child(scn);
			nodegrid[i].append(scn);


func placemines():
	
	placed = true;
	
	# place mines
	var m: int = mines;
	while m > 0:
		var pos := Vector2(randi_range(0, width - 1), randi_range(0, height - 1));
		if gettile(pos.x, pos.y) == Global.TILETYPES.EMPTY:
			
			# check its not next to a revealed tile
			var tiles := getnodeneighbours(pos.x, pos.y);
			var valid = true;
			for tile: Tile in tiles:
				if tile != null and tile.revealed: valid = false;
			
			if valid and !getnode(pos.x, pos.y).revealed:
				settile(pos.x, pos.y, Global.TILETYPES.MINE);
				m -= 1;
	
	# generate tile thingies
	for row in nodegrid:
		for tile: Tile in row:
			tile.calcneighbours();


func settile(x: int, y: int, tile: Global.TILETYPES):
	if x in range(width) and y in range(height):
		tilegrid[x][y] = tile;

func gettile(x: int, y: int) -> Global.TILETYPES:
	if x in range(width) and y in range(height):
		return tilegrid[x][y];
	return Global.TILETYPES.EMPTY;

func setnode(x: int, y: int, node: Tile):
	if x in range(width) and y in range(height):
		nodegrid[x][y] = node;

func getnode(x: int, y: int) -> Tile:
	if x in range(width) and y in range(height):
		return nodegrid[x][y];
	return null;


func gettileneighbours(x: int, y: int) -> Array[Global.TILETYPES]:
	var result: Array[Global.TILETYPES];
	result.append(gettile(x, y - 1));
	result.append(gettile(x + 1, y - 1));
	result.append(gettile(x + 1, y));
	result.append(gettile(x + 1, y + 1));
	result.append(gettile(x, y + 1));
	result.append(gettile(x - 1, y + 1));
	result.append(gettile(x - 1, y));
	result.append(gettile(x - 1, y - 1));
	return result;

func getnodeneighbours(x: int, y: int) -> Array[Node2D]:
	var result: Array[Node2D];
	result.append(getnode(x, y - 1));
	result.append(getnode(x + 1, y - 1));
	result.append(getnode(x + 1, y));
	result.append(getnode(x + 1, y + 1));
	result.append(getnode(x, y + 1));
	result.append(getnode(x - 1, y + 1));
	result.append(getnode(x - 1, y));
	result.append(getnode(x - 1, y - 1));
	return result;


func checkwin():
	won = true;
	for row in nodegrid:
		for tile: Tile in row:
			if !tile.ismine and !tile.revealed:
				won = false;
	
	if won:
		if !Global.hasthinger(Global.THINGERS.DUALBOARD):
			Global.playsound($win, 0);
			Global.win();


func blowup():
	Global.lose.emit();
	blowingup = true;
	Global.lost = true;
	if !placed:
		placemines();
	var minelist: Array[Tile];
	for row in nodegrid:
		for tile: Tile in row:
			if tile.ismine and !tile.revealed:
				minelist.append(tile);
	minelist.shuffle();
	for tile: Tile in minelist:
		if tile.flagged: tile.flag();
		tile.clicks = 0;
		await get_tree().create_timer(max(0.9 / mines, 0.01)).timeout;
		tile.reveal();
	blowingup = false;


func funi():
	z_index = 4096;
	$border.visible = false;
	for row in nodegrid:
		for tile: Tile in row:
			if !tile.revealed:
				tile.funiing = true;
			else:
				tile.visible = false;

func unfuni():
	z_index = 0;
	$border.visible = true;
	for row in nodegrid:
		for tile: Tile in row:
			if !tile.revealed:
				tile.funiing = false;
			else:
				tile.visible = true;
	genBoard(9, 9, 10);


func _process(delta: float) -> void:
	$border.modulate = Global.getcol(Global.theme.border);
	sfxcooldown -= 60 * delta;


func _ready() -> void:
	timer = find_parent("main").find_child("timer");
	genBoard(9, 9, 10);
	Global.nextround.connect(func():
		genBoard(9, 9, 10);
		);
	
	if Engine.is_editor_hint():
		getnode(width / 2, height / 2).reveal();
