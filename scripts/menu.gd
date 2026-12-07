class_name Menu extends Control



func reroll():
	Global.thingerpool.shuffle();
	for i in range($thingers.get_child_count()):
		var thing: ThingerUI = $thingers.get_children()[i];
		if i < Global.thingerpool.size():
			thing.thinger = Global.thingerpool[i];
