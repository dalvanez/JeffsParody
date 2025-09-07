switch(room) {
	case rm_question:
		switch(is_server()) {
			case contype.server:
				network_send_room_transition(rm_main_screen,-1);
			case contype.offline:
				transition_to_scene(rm_main_screen);
				break;
		}
		break;
}