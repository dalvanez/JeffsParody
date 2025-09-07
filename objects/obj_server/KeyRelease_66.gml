if window_has_focus() {
	if instance_exists(obj_goober) with obj_goober {
		presenting = false;
	}

	var _win = goober_get_team_leader(1);
	_win.presenting = true;
	with (obj_goober) server_update_goober(self);
	audio_play_correct();

	if instance_exists(obj_quiz_question) with obj_quiz_question {
		global.team_kiplings+=reward;
	}
}