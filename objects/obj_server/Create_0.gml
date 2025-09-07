clients = ds_map_create();
socket_list = ds_list_create();
lobby_next_team = 0;

server = network_create_server(network_socket_tcp,network_port,15);
if server < 0 {
	room_goto(rm_connect_failed);
	instance_destroy(self);
}

alarm[0] = game_get_speed(gamespeed_fps) div 2;
