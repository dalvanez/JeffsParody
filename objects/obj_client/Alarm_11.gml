global.is_presenter = false;

client = network_create_socket(network_socket_tcp);
if client < 0 {
	fail_reason = "Couldn't create socket";
	room_goto(rm_connect_failed);
	attempts = max_attempts+1;
} else {
	var url = server_domain;
	if (os_get_config()=="LocalTest") url = "127.0.0.1";

	network_connect_async(client,url,network_port);
}