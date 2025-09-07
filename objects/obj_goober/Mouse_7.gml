if (instance_exists(obj_server) && room==rm_host_lobby) {
	goober_change_team();
	goober_lobby_placement();
	server_update_goober_lobby(self);
}