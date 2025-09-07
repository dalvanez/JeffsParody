function button_struct(_o,_x,_y,_bw,_bh,_q) constructor{
	left = _x-_bw;
	right = _x+_bw;
	top = _y-_bh;
	bottom = _y+_bh;
	entered = false;
	clicked = false;
	question = _q;
	owner = _o;
	
	action = function() {
		clicked = true;
		switch (owner.button_action) {
			default:
			case "Quiz Question":
				transition_to_scene(rm_question,question);
				network_send_room_transition(rm_question,question);
				break;
			case "Host":
				instance_create_layer(0,0,"Instances",obj_server);
				transition_to_scene(rm_host_lobby);
				break;
			case "Join":
				global.is_presenter = false;
				instance_create_layer(0,0,"Instances",obj_client);
				transition_to_scene(rm_connectivity);
				break;
			case "Play":
				transition_to_scene(rm_main_screen);
				break;
		}
	};
	
	update_pos = function(xpos, ypos, _width, _height) {
		left = xpos-_width;
		right = xpos+_width;
		top = ypos-_height;
		bottom = ypos+_height;
	}
}

function answer_struct(_o,_x,_y,_bw,_bh,_q) : button_struct(_o,_x,_y,_bw,_bh,_q) constructor {
	action = function() {
		switch(is_server()) {
			case contype.client:
				if (owner.selected && global.is_presenter) {
					client_send_choose_answer(owner.question,true);
					owner.locked = true;
				} else client_send_choose_answer(owner.question,false);
				break;
			case contype.server:
				if (owner.selected) {
					
				}
			default:
				if (owner.selected) {
					quiz_submit_final_answer(owner.question);
					with (obj_quiz_answer) {
						locked = true;
					}
				}
				break;
		}
		with (obj_quiz_answer) selected = false;
		owner.selected = true;
	}

	update_pos = function(xpos, ypos, _width, _height) {
		draw_set_font(fnt_answer);
		left = xpos;
		right = xpos+string_width(string(owner.button_text));
		top = ypos-(string_height(string(owner.button_text))/2);
		bottom = ypos+(string_height(string(owner.button_text))/2);
	}
}