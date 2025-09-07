function client_get_goober(_online_id) {
	if instance_exists(obj_goober) {
		var _goober = noone;
		with (obj_goober) {
			if online_id==_online_id {
				_goober = self;
			}
		}
		return _goober;
	} else return noone;
}

function client_update_presenting() {
	if instance_exists(obj_goober) {
		var _own = client_get_own_goober();
		var _pre = goober_get_presenter();
		if instance_exists(_own) && instance_exists(_pre) {
			if (_own.id==_pre.id) global.is_presenter = true;
			else global.is_presenter = false;
		}
	}
}

function client_get_own_goober() {
	if instance_exists(obj_goober) && instance_exists(obj_client) {
		for (var i = 0; i < instance_number(obj_goober); i++) {
			var _g = instance_find(obj_goober,i);
			var _m = instance_find(obj_client,0).my_goober_id;
			if (_g.online_id==_m) return _g;
		}
	}
	return noone;
}

function client_send_tabout(_bool) {
	if client!=-1 {
		var _buff = buffer_create(64,buffer_grow,1);
		buffer_seek(_buff,buffer_seek_start,0);
		buffer_write(_buff,buffer_u16,pkt.tabout);
		buffer_write(_buff,buffer_bool,_bool);
		network_send_packet(client,_buff,buffer_tell(_buff));
		buffer_delete(_buff);
	}
}

function client_send_playername(str) {
	if client!=-1 {
		var _buff = buffer_create(256,buffer_grow,1);
		buffer_seek(_buff,buffer_seek_start,0);
		buffer_write(_buff,buffer_u16,pkt.playername);
		buffer_write(_buff,buffer_string,string(str));
		network_send_packet(client,_buff,buffer_tell(_buff));
		buffer_delete(_buff);
	}
}

function client_send_ping() {
	if client!=-1 {
		var _buff = buffer_create(32,buffer_grow,1);
		buffer_seek(_buff,buffer_seek_start, 0);
		buffer_write(_buff,buffer_u16,pkt.ping);
		network_send_packet(client,_buff,buffer_tell(_buff));
		buffer_delete(_buff);
	}
}

function client_goober_lobby_change(buff) {
	var _oid = buffer_read(buff, buffer_u32);
	var _team = buffer_read(buff, buffer_u8);
	var _leader = buffer_read(buff, buffer_bool);
	var _sprite = buffer_read(buff, buffer_s16);
	var _blend = buffer_read(buff, buffer_s32);
	var _name = buffer_read(buff, buffer_string);
	
	if (_leader==true) && instance_exists(obj_goober) with(obj_goober) {
		if (team==_team) {
			leader = false;
		}
	}
	
	var _goober = client_get_goober(_oid);
	
	if !instance_exists(_goober) _goober = instance_create_layer(0,250,"Instances",obj_goober);
	
	with _goober {
		online_id = _oid;
		team = _team;
		leader = _leader;
		sprite_index = _sprite;
		image_blend = _blend;
		name = _name;
	}
	
	if instance_exists(obj_goober) {
		with (obj_goober) goober_lobby_placement();
	}
}

function client_send_choose_answer(answer,final) {
	var _buff = buffer_create(256,buffer_grow,1);
	buffer_seek(_buff,buffer_seek_start,0);
	buffer_write(_buff,buffer_u16,pkt.answer_choose);
	buffer_write(_buff,buffer_s8,answer);
	buffer_write(_buff,buffer_bool,final);
	with (obj_client) network_send_packet(client,_buff,buffer_tell(_buff));
	buffer_delete(_buff);
}