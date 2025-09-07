if final_answer!=-1 {
	if (quiz_check_answer(final_answer)) {
		audio_stop_all();
		audio_play_correct();
		quiz_reveal_answer();
		
		var _winners = goober_get_presenter();
		switch(_winners.team) {
			case 0:
				global.team_humanity+=reward;
				break;
			case 1:
				global.team_kiplings+=reward;
				break;
		}
	} else {
		failed++;
		audio_stop_all();
		audio_play_incorrect();
		quiz_change_presenter();
		var _col = c_white;
		if instance_exists(goober_get_presenter()) {
			with (goober_get_presenter()) _col = c_white;
			with instance_create_layer(room_width/2,-100,"Overlay",obj_team_change) {
				text_color = _col;
			}
		}
		if (failed<2) alarm[2] = 280;
		else quiz_reveal_answer();
	}
}
alarm[1] = -1;