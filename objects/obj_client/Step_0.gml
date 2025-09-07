if connected_to_session {
	if (!window_has_focus() && !tabbed_out) {	//Alt-tab detection
		tabbed_out = true;
		client_send_tabout(tabbed_out);
	} else if (window_has_focus() && tabbed_out) {
		tabbed_out = false;
		client_send_tabout(tabbed_out);
	}
}