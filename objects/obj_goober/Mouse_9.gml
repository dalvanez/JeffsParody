if instance_exists(obj_server) && room==rm_host_lobby {
	var _t = team;
	with (obj_goober) {
		if team==_t {
			leader = false;
		}
	}
	leader = true;
	server_update_goober_lobby(self);
}