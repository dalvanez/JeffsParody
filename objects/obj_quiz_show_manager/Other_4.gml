if (room==rm_question) {
	if instance_exists(obj_quiz_question) instance_destroy(obj_quiz_question);
	
	with instance_create_layer(0,0,"Question",obj_quiz_question) {
		question = other.question;
	}
}

switch(room) {
	case rm_question:
		with goober_get_presenter() {
			x = room_width - sprite_width;
			y = room_height - sprite_height - 50;
		}
		break;
	case rm_main_screen:
		with obj_goober {
			x = -1000000;
			y = -1000000;
		}
		
		
		with goober_get_presenter() {
			x = room_width - sprite_width;
			y = room_height - sprite_height - 40;
		}
		
		audio_music();
		break;
}

alarm[11] = random_range(2,20);