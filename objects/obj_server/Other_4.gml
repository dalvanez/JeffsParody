if room==rm_main_screen && instance_exists(obj_goober) {
	with obj_goober {
		server_update_goober(self);
	}
}