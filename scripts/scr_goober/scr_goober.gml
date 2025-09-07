function goober_reroll_sprite()	{
	goober_return_sprite();
	image_blend = make_colour_hsv(random_range(0,255), random_range(100,200), random_range(225,255));
	var _charlen = array_length(global.characters)-1;
	if _charlen > 0 {
		var _img = irandom_range(0,_charlen);
		if sprite_exists(global.characters[_img]) {
			sprite_index = global.characters[_img];
			array_delete(global.characters,_img,1);
		}
	}
}

function goober_lineup_on_bottom() {
	var _l = instance_number(obj_goober);
	for (var i = 0; i < _l; i++) {
		var _g = instance_find(obj_goober,i);
		if instance_exists(_g) with _g {
			y = room_height-(sprite_height*1.15);
			x = sprite_width;
	
			while place_meeting(x,y,obj_goober) {
				x+=sprite_width+5;
			}
		}
	}
}

function goober_get_team_leader(_team) {
	var _g = instance_number(obj_goober);
	for (var i = 0; i < _g; i++) {
		var _goober = instance_find(obj_goober,i);
		if instance_exists(_goober) {
			if (_goober.leader && (_goober.team==_team)) return _goober;
		}
	}
	return noone;
}

function goober_get_presenter() {
	var _g = instance_number(obj_goober);
	for (var i = 0; i < _g; i++) {
		var _goober = instance_find(obj_goober,i);
		if instance_exists(_goober) {
			if (_goober.presenting) return _goober;
		}
	}
	return noone;
}

function goober_return_sprite() {
	var _reinsert = true;
	for (var i = 0; i < array_length(global.characters); i++) {
		if (global.characters[i]==sprite_index) _reinsert = false;
	}
	if (_reinsert) array_push(global.characters,sprite_index);
}

function goober_change_team() {
	leader = false;
	if (team==1) team = 0;
	else team = 1;
}

function goober_team_color() {
	switch(team) {
		case 0:	//humanity
		case 1:	//kiplings
			return global.team_color[team];
		default:
			return c_black;
	}
}

function goober_question_placement(goober, quest) {
	if instance_exists(goober) && instance_exists(quest) {
		with goober {
			x = quest.button.right+(sprite_width*2);
			y = quest.y;
			while place_meeting(x,y,obj_goober) {
				x+=sprite_width*1.25;
			}
		}
	}
}

function goober_lobby_placement() {	
	y = 200;
	switch(team) {
		case 0:
			x = (sprite_width*image_xscale)*4;
			break;
		case 1:
			x = (room_width/2);
			break;
		default:
			x = room_width/2;
			break;
	}
	
	while place_meeting(x,y,obj_goober) {
		y+=90;
	}
}