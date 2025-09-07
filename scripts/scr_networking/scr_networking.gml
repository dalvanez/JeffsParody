#macro network_port 29359
#macro server_domain "warning-meaning.gl.at.ply.gg"

enum pkt {
	ping,
	tabout,
	playername,
	playerjoin,
	playerdisconnect,
	gchange,
	gupdate,
	room_change,
	answer_choose,
	finale,
	endgame
}

enum contype {
	client = 0,
	server = 1,
	offline = -1
}

function is_server() {
	if instance_exists(obj_client) return contype.client;
	else if instance_exists(obj_server) return contype.server;
	else return contype.offline;
}

function network_send_room_transition(next_room,question) {
	var _buff = buffer_create(64,buffer_grow,1);
	buffer_seek(_buff,buffer_seek_start,0);
	buffer_write(_buff,buffer_u16,pkt.room_change);
	buffer_write(_buff,buffer_u32,next_room);
	buffer_write(_buff,buffer_s8,question);
	switch(is_server()) {
		case contype.client:
			with (obj_client) network_send_packet(client,_buff,buffer_tell(_buff));
			break;
		case contype.server:
			server_send_all(_buff);
			break;
	}
	buffer_delete(_buff);
}