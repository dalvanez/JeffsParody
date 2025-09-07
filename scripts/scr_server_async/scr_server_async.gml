function server_send_ping() {
	var _buff = buffer_create(32,buffer_grow,1);
	buffer_seek(_buff,buffer_seek_start, 0);
	buffer_write(_buff,buffer_u16,pkt.ping);
	server_send_all(_buff);
	buffer_delete(_buff);
}

function server_update_goober_lobby(goober) {
	var _buff = buffer_create(256,buffer_grow,1);
	buffer_seek(_buff,buffer_seek_start,0);
	buffer_write(_buff,buffer_u16,pkt.gchange);
	buffer_write(_buff,buffer_u32,goober.online_id);
	buffer_write(_buff,buffer_u8,goober.team);
	buffer_write(_buff,buffer_bool,goober.leader);
	buffer_write(_buff,buffer_s16,goober.sprite_index);
	buffer_write(_buff,buffer_s32,goober.image_blend);
	buffer_write(_buff,buffer_string,goober.name);
	server_send_all(_buff);
	buffer_delete(_buff);
}

function server_update_goober(goober) {
	if instance_exists(goober) {
		var _buff = buffer_create(256,buffer_grow,1);
		buffer_write(_buff,buffer_u16,pkt.gupdate);
		buffer_write(_buff,buffer_u32,goober.online_id);
		buffer_write(_buff,buffer_bool,goober.presenting);
		server_send_all(_buff);
		buffer_delete(_buff);
	}
}

function server_send_player_join(sock,goober) {
	var _buff = buffer_create(256,buffer_grow,1);
	buffer_write(_buff,buffer_u16,pkt.playerjoin);
	buffer_write(_buff,buffer_u32,goober.online_id);
	network_send_packet(sock,_buff,buffer_tell(_buff));
	buffer_delete(_buff);
}

function server_send_choose_answer(answer, final) {
	var _buff = buffer_create(256,buffer_grow,1);
	buffer_seek(_buff,buffer_seek_start,0);
	buffer_write(buff,buffer_u16,pkt.answer_choose);
	buffer_write(buff,buffer_s8,answer);
	buffer_write(buff,buffer_s8,final);
	server_send_all(_buff);
	buffer_delete(_buff)
}

function server_enable_final_question() {
	var _buff = buffer_create(256,buffer_grow,1);
	buffer_seek(_buff,buffer_seek_start,0);
	buffer_write(_buff,buffer_u16,pkt.finale);
	server_send_all(_buff);
	buffer_delete(_buff)
}

function server_show_end_quote() {
	var _buff = buffer_create(256,buffer_grow,1);
	buffer_seek(_buff,buffer_seek_start,0);
	buffer_write(_buff,buffer_u16,pkt.endgame);
	server_send_all(_buff);
	buffer_delete(_buff)
}

function server_send_all(_buff) {
	with obj_server {
		for (var i = 0; i < ds_list_size(socket_list); i++) {
			network_send_packet(socket_list[| i], _buff, buffer_tell(_buff));
		}
	}
}