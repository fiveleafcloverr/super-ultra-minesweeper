@tool
class_name Tile extends Node2D

var pos: Vector2;
var revealed: bool = false;
var board: Board;
var mines: int = 0;
var flagged: bool = false;
var ismine: bool = false;

var clicks: int = 0;
var sus: bool = false;

var hsp: float = 0;
var vsp: float = 0;
var funiing: bool = false;


func _ready() -> void:
	hsp = randi_range(0, 1) * 2 - 1;
	hsp *= 2;
	if !Engine.is_editor_hint() or (Engine.is_editor_hint() and get_tree().edited_scene_root != self):
		$scale.scale.x = Global.GRIDSIZE;
		$scale.scale.y = Global.GRIDSIZE;
		$hitsparkscale.scale.x = Global.GRIDSIZE;
		$hitsparkscale.scale.y = Global.GRIDSIZE;
		$mines.frame_coords.y = max(1, Global.GRIDSIZE / 8) - 1;
		$flag.frame_coords.y  = max(1, Global.GRIDSIZE / 8) - 1;
		$mine.frame_coords.y  = max(1, Global.GRIDSIZE / 8) - 1;
		
		if Global.hasthinger(Global.THINGERS.BRUSH) and randf_range(0, 1) <= 0.1:
			sus = true;
			clicks = 2;
		
		settheme();
		
		
	board = find_parent("board");
	
	#var tiles := board.gettileneighbours(pos.x, pos.y);
	#var n: int;
	#for tile in tiles:
		#if tile == Global.TILETYPES.MINE:
			#n += 1;
	

func settheme():
	var alt: bool = (pos.x + pos.y) as int % 2;
	if sus: alt = !alt;
	$scale/square.modulate = Global.getcol(Global.theme.cover1) if alt else Global.getcol(Global.theme.cover2);
	$scale/click.modulate = Global.getcol(Global.theme.cover1) if alt else Global.getcol(Global.theme.cover2);
	$scale/back.modulate = Global.getcol(Global.theme.back1) if alt else Global.getcol(Global.theme.back2);
	$mines.modulate = Global.getcol(Global.theme.number1) if alt else Global.getcol(Global.theme.number2);
	$flag.modulate = Global.getcol(Global.theme.flag);
	$mine.modulate = Global.getcol(Global.theme.mine);


func _process(delta):
	if Engine.is_editor_hint():
		settheme();
	else:
		if Global.hasthinger(Global.THINGERS.MEMORY):
			if $scale/hover.visible:
				$mines.modulate.a = 1;
			else:
				$mines.modulate.a = max(0, $mines.modulate.a - 0.002);
		if funiing:
			$scale/hover.visible = false;
			vsp += 0.2 * 60 * delta;
			global_position.y += vsp * 60 * delta;
			global_position.x += hsp * 60 * delta;
			if global_position.x <= 0 or global_position.x >= 320:
				hsp *= -1;
				global_position.x = clamp(global_position.x, 0, 320);
				Global.playsound($clicksfx);
			if global_position.y <= 0 or global_position.y >= 180:
				vsp = randf_range(-5, -7);
				global_position.y = clamp(global_position.y, 0, 180);
				Global.playsound($clicksfx);


func calcneighbours():
	var tiles := board.gettileneighbours(pos.x, pos.y);
	for tile in tiles:
		if tile == Global.TILETYPES.MINE:
			mines += 1;
	$mines.frame_coords.x = mines;
	if Global.hasthinger(Global.THINGERS.INCREMENTER) and mines != 0:
		$mines.frame_coords.x += 1;
	
	if board.gettile(pos.x, pos.y) == Global.TILETYPES.MINE:
		$mines.frame_coords.x = 0;
		$mine.visible = true;
		ismine = true;
	
	#if board.gettile(pos.x, pos.y) == Global.TILETYPES.MINE:
		#flagged = true;
		#$scale/flag.visible = true;


func clicked(event: InputEvent) -> void:
	if Global.mlock or Global.winning: return;
	if event is InputEventMouseButton and !Global.lost:
		if event.pressed:
			if event.button_index == MOUSE_BUTTON_MASK_LEFT:
				clickthing();
			if event.button_index == MOUSE_BUTTON_MASK_RIGHT or event.button_index == MOUSE_BUTTON_MASK_MIDDLE:
				if Global.hasthinger(Global.THINGERS.FLAGS) and randf_range(0, 1) <= 0.3:
					Global.playsound($failsfx);
					return;
				var oldf = board.flags;
				flag();
				if oldf > 0 or board.flags > 0:
					if !revealed:
						flagfx();
			

func clickthing():
	if revealed: chord();
	else:
		reveal();
		if !flagged and !ismine:
			hitfx();


func flag():
	if !revealed:
		if !flagged and board.flags <= 0: return;
		flagged = !flagged;
		$flag.visible = flagged;
		if flagged:
			board.flags -= 1;
		else:
			board.flags += 1;


func reveal():
	# reveal normally
	if !flagged and !revealed:
		
		if clicks > 0:
			clicks -= 1;
			#var oldmod: Color = $scale.modulate;
			#var oldsqrmod: Color = $scale/square.modulate;
			$scale/square.modulate = Color.WHITE;
			$scale.modulate = Color.WHITE;
			#$hitsound.pitch_scale = randf_range(0.8, 1.2);
			#$hitsound.play();
			#$hitsparkscale/hitspark.rotation = randf_range(0, 360);
			#$hitsparkscale/hitspark/animator.play("hit");
			#(find_parent("main").find_child("shake") as Shake).shake(1.5);
			await get_tree().create_timer(Global.hitlag).timeout;
			#$scale.modulate = oldmod;
			#$scale/square.modulate = oldsqrmod;
			settheme();
			return;
		
		revealed = true;
		
		if !ismine:
			if !board.placed:
				board.placemines();
				Global.started = true;
				
			board.checkwin();
			
			if !Engine.is_editor_hint(): board.timer.addtime(Global.timegain);
			
			$mines.modulate.a = 1;
			
			if mines == 0:
				var tiles := board.getnodeneighbours(pos.x, pos.y);
				for tile: Tile in tiles:
					if tile != null and !tile.revealed:
						tile.reveal();
		else:
			if !Global.lost:
				await minefx();
				Global.lost = true;
				find_parent("main").get_node("board").blowup();
				return;
			minefx();
		
		# visual stuff
		$scale/square.modulate = Color.WHITE;
		var oldmod: Color = $scale.modulate;
		$scale.modulate = Color.WHITE;
		await get_tree().create_timer(Global.hitlag).timeout;
		$scale.modulate = oldmod;
		$scale/square.visible = false;
		$scale/click.emitting = true;
	
func chord():
	if revealed:
		var tiles := board.getnodeneighbours(pos.x, pos.y);
		
		var flags = 0;
		for tile: Tile in tiles:
			if tile != null and tile.flagged:
				flags += 1;
		
		var revealedany: bool = false;
		if flags == mines:
			for tile: Tile in tiles:
				if tile != null and !tile.revealed and !tile.flagged:
					tile.reveal();
					revealedany = true;
					
		# visuals
		if revealedany:
			hitfx();
		#await get_tree().create_timer(Global.hitlag).timeout;


func flagfx():
	$flagsfx.pitch_scale = randf_range(0.8, 1.2);
	$flagsfx.play();
	#(find_parent("main").find_child("shake") as Shake).shake(1);
	#var oldcol: Color =  $scale/flag.modulate;
	#$scale/flag.modulate = Color.WHITE;
	#await get_tree().create_timer(Global.hitlag).timeout;
	#$scale/flag.modulate = oldcol;


func minefx():
	
	# normal effects
	if Global.lost:
		if board.sfxcooldown <= 0:
			$minesfx.pitch_scale = randf_range(0.8, 1.2);
			$minesfx.play();
			board.sfxcooldown = 4;
		(find_parent("main").find_child("shake") as Shake).shake(3);
		$hitsparkscale/hitspark.rotation_degrees = randf_range(0, 360);
		$hitsparkscale/hitspark/animator.play("hit");
	else:
		Global.lost = true;
		$minesfx2.pitch_scale = randf_range(0.8, 1.2);
		$minesfx2.play();
		$scale/square.modulate = Color.WHITE;
		var oldmod: Color = $scale.modulate;
		$scale.modulate = Color.WHITE;
		$hitsparkscale/hitspark.rotation_degrees = randf_range(0, 360);
		$hitsparkscale/hitspark/animator.play("kabloo2");
		await get_tree().create_timer(0.22).timeout;
		$scale.modulate = oldmod;
		$scale/square.visible = false;
		$scale/click.emitting = true;


func hitfx():
	$hitsound.pitch_scale = randf_range(0.8, 1.2);
	$hitsound.play();
	$hitsparkscale/hitspark.rotation_degrees = randf_range(0, 360);
	$hitsparkscale/hitspark/animator.play("hit");
	(find_parent("main").find_child("shake") as Shake).shake(1.5);


func enter() -> void:
	if funiing: return;
	$scale/hover.visible = true;
	#if Global.hasthinger(Global.THINGERS.MEMORY) and mines > 0:
		#Global.playsound($clicksfx, 0.3, 0.7);

func exit() -> void:
	$scale/hover.visible = false;
