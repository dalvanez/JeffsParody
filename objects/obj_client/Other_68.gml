var event_id = async_load[? "id"];
if client == event_id {
	var t = async_load[? "type"];
	
	switch(t) {
		case 4:
		case network_connect_nonblocking:
			var _succeed = async_load[? "succeeded"];
			if _succeed == 1 {
				alarm[0] = 40;
				connected_to_session = true;
				client_send_playername(player_name);
				room_goto(rm_host_lobby);
			} else {
				network_destroy(client);
				attempts++
				if attempts>max_attempts {
					fail_reason = "Can't connect?";
					room_goto(rm_connect_failed);	
					alarm[11] = -1;
				} else alarm[11] = 90;
			}
			break;
		case network_type_down:
		case network_type_disconnect:
			connected_to_session = false;
			attempts = 11;
			fail_reason = "Connection timed out!";
			room_goto(rm_connect_failed);
			break;
		default:
			var buff = async_load[? "buffer"];
			var pt = buffer_read(buff,buffer_u16);
			switch(pt) {
				case pkt.playerjoin:
					my_goober_id = buffer_read(buff,buffer_u32);
					break;
				case pkt.gchange:
					client_goober_lobby_change(buff);
					break;
				case pkt.gupdate:
					var _oid = buffer_read(buff,buffer_u32);
					var _presenting = buffer_read(buff,buffer_bool);
					var _goober = client_get_goober(_oid);
					if (instance_exists(_goober)) _goober.presenting = _presenting;
					
					client_update_presenting();
					
					switch(room) {
						case rm_main_screen:
							if instance_exists(obj_goober) {
								with (obj_goober) {
									x = -10000000;
									y = -10000000;
								}
								with goober_get_presenter() {
									x = room_width - sprite_width;
									y = room_height - sprite_height - 40;
								}
							}
							break;
					}
					break;
				case pkt.room_change:
					var rm = buffer_read(buff,buffer_u32);
					var q = buffer_read(buff,buffer_s8);
					
					if instance_exists(obj_button) with (obj_button) {
						if (question == q) opened_previously = true;
					}
					
					transition_to_scene(rm,q);
					break;
				case pkt.answer_choose:
					var _a = buffer_read(buff,buffer_s8);
					var _f = buffer_read(buff,buffer_bool);
					var _g = buffer_read(buff,buffer_u32);
					var _goober = client_get_goober(_g);
					var _my_goober = client_get_own_goober();
					
					var _ans = quiz_get_answer_instance(_a);
					if (_goober.team==_my_goober.team) goober_question_placement(_goober, _ans);
					if _goober.online_id == my_goober_id {
						_ans.selected = true;
					}
					
					if (_f && goober_get_presenter().id==_goober.id) {
						quiz_submit_final_answer(_a);
						with (obj_quiz_answer) locked = true;
					}
					break;
				case pkt.endgame:
					room_goto(rm_end);
					break;
				case pkt.finale:
					if room==rm_main_screen {
						with obj_button {
							locked = false;
						}
					}
					break;
			}
			break;
	}
}