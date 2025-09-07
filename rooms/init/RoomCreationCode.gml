randomize();
switch (os_get_config()) {
	case "Server":
		instance_create_layer(0,0,"Instances",obj_server);
		room_goto(rm_host_lobby);
		break;
	case "Client":
	case "LocalTest":
	case "Live":
		instance_create_layer(0,0,"Instances",obj_client);
		room_goto(rm_connectivity);
		break;
};