var _threshold = -display_get_gui_height();
var _transition = false;
if ((progress > _threshold - 100) && (progress < _threshold + 100)) _transition = true;

if (_transition && room!=to_room) {
	switch(to_room) {
		case rm_question:
			if (question!=-1) quiz_goto_question(question);
			break;
		default:
			if room_exists(to_room) room_goto(to_room);
			break;
	}
} else if (progress > 9000) instance_destroy(self);