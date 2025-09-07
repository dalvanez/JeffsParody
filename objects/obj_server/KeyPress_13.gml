if (room==rm_host_lobby) {
	if (instance_exists(goober_get_team_leader(0)) && instance_exists(goober_get_team_leader(1))) {
		if !instance_exists(goober_get_presenter()) {
			with (goober_get_team_leader(irandom_range(0,1))) {
				presenting = true;
			}
		}
	
		with (obj_goober) server_update_goober(self);
		network_send_room_transition(rm_main_screen,-1);
		transition_to_scene(rm_main_screen,-1);
	}
}