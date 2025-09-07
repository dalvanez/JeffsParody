function quiz_goto_question(_ind) {
	if instance_exists(obj_quiz_show_manager) with (obj_quiz_show_manager) {
		question = _ind;
		room_goto(rm_question);
	}
}

function quiz_change_presenter() {
	switch(is_server()) {
		case contype.client:
			break;
		case contype.server:
			var _presenting = goober_get_presenter();
			var new_p = noone;
	
			switch(_presenting.team) {
				case 0:
					new_p = goober_get_team_leader(1);
					break;
				case 1:
					new_p = goober_get_team_leader(0);
					break;
			}
	
			with (obj_goober) presenting = false;
			new_p.presenting = true;
	
			if instance_exists(obj_server) {
				with (obj_goober) server_update_goober(self);
			}
			break;
		default:
			break;
	}
}

function quiz_submit_final_answer(_final) {
	if instance_exists(obj_quiz_question) with obj_quiz_question {
		final_answer = _final;
		alarm[1] = 1;
	}
}

function quiz_check_answer(_final) {
	var _correct = false;
	var _answers = [];
	array_copy(_answers,0,correct,0,array_length(correct));
	
	if instance_exists(obj_quiz_answer) with obj_quiz_answer {
		locked = true;
		if (question==_final) {
			for (var i = 0; i < array_length(_answers); i++) {
				if (question==_answers[i]) _correct = true;
			}
		}
	}
	
	return _correct;
}

function quiz_reveal_answer() {
	if instance_exists(obj_quiz_answer) with obj_quiz_answer {
		reveal = true;
		locked = true;
	}
}

function quiz_get_answer_instance(num) {
	if instance_exists(obj_quiz_answer) {
		var _a = instance_number(obj_quiz_answer);
		for (var i = 0; i < instance_number(obj_quiz_answer); i++) {
			var _inst = instance_find(obj_quiz_answer,i);
			if (_inst.question == num) return _inst;
		}
	}
	return noone;
}

function transition_to_scene(_room,_question) {
	with instance_create_layer(0,0,"Overlay",obj_transition) {
		to_room = _room;
		if (_question!=undefined) {
			question=_question;
		} else question = -1;
	}
}