@tool
extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$border.scale.x = $back.scale.x + Global.borderw;
	settheme();
	setnum();
	Global.endround.connect(func():
		$ui/roundn.text = str(Global.round) + "/11";
		)


func _process(delta: float) -> void:
	settheme();
	setnum();


func setnum():
	if Engine.is_editor_hint(): return;
	var board: Board = find_parent("main").get_node("board");
	# mines
	$"mines/front/3".frame = board.flags % 10;
	$"mines/front/2".visible = board.flags >= 10;
	$"mines/front/2".frame = floor(board.flags / 10) % 10;
	$"mines/front/1".visible = board.flags >= 100;
	$"mines/front/1".frame = floor(board.flags / 100) % 10;
	
	# timer
	var seconds: float = board.timer.time / 60;
	$"time/front/3".frame = (seconds * 10 as int) % 10;
	$"time/front/2".frame = seconds as int % 10;
	$"time/front/1".visible = seconds >= 10;
	$"time/front/1".frame = floor(seconds / 10 as int) % 10;


func settheme():
	$border.modulate = Global.getcol(Global.theme.border);
	$back.modulate = Global.getcol(Global.theme.uimain);
	$minesback.modulate = Global.getcol(Global.theme.uialt);
	$timeback.modulate = Global.getcol(Global.theme.uialt);
	$mines/back.modulate = Global.getcol(Global.theme.counterback);
	$mines/front.modulate = Global.getcol(Global.theme.counterfront);
	$time/back.modulate = Global.getcol(Global.theme.counterback);
	$time/front.modulate = Global.getcol(Global.theme.counterfront);
	$sweeper/circle.scale.x = 48 + Global.borderw;
	$sweeper/circle.scale.y = 48 + Global.borderw;
	$sweeper/circle.modulate = Global.getcol(Global.theme.uialt);
