var event_id = async_load[? "id"];
var sock = async_load[? "socket"];
var ip = async_load[? "ip"];

if server == event_id {
	var t = async_load[? "type"];
	if t == network_type_connect {
		ds_list_add(socket_list, sock);
		var inst = instance_create_layer(-10000,-10000,"Instances",obj_goober)
		
		inst.online_id = inst.id;
		inst.team = lobby_next_team;
		with (inst) goober_lobby_placement();
		server_send_player_join(sock,inst);
		
		if instance_exists(obj_goober) with obj_goober {
			server_update_goober_lobby(self);
		}
		
		if (lobby_next_team==0) lobby_next_team = 1;
		else lobby_next_team = 0;
		
		ds_map_add(clients, sock, inst);
	}
	
	if t == network_type_disconnect {
		var inst = clients[? sock];
		if instance_exists(inst) {
			with (inst) goober_return_sprite();
			instance_destroy(inst,true);
		}
		
		ds_list_delete(socket_list, sock);
		ds_map_delete(clients, sock);
	}
} else {
	var client_id = async_load[? "id"];
	var buff = async_load[? "buffer"];
	var pt = buffer_read(buff,buffer_u16);
	
	switch(pt) {
		case pkt.ping:
			break;
		case pkt.tabout:
			var _goober = clients[? client_id];
			var _tab = buffer_read(buff,buffer_bool);
			if instance_exists(_goober) _goober.tabbed_out = _tab;
			break;
		case pkt.playername:
			var _goober = clients[? client_id];
			var _name = buffer_read(buff,buffer_string);
			_goober.name = _name;
			server_update_goober_lobby(_goober);
			break;
		case pkt.room_change:
			var rm = buffer_read(buff,buffer_u32);
			var q = buffer_read(buff,buffer_s8);
			
			if instance_exists(obj_button) with (obj_button) {
				if (question == q) opened_previously = true;
			}
			
			transition_to_scene(rm,q);
			network_send_room_transition(rm,q);
			break;
		case pkt.answer_choose:
			var _goober = clients[? client_id];
			var _a = buffer_read(buff,buffer_s8);
			var _f = buffer_read(buff,buffer_bool);
			
			
			var _ans = quiz_get_answer_instance(_a);
			if instance_exists(_goober) && instance_exists(_ans) {
				goober_question_placement(_goober,_ans);
			}
			
			if (_f && goober_get_presenter().id==_goober.id) {
				quiz_submit_final_answer(_a);
				with (obj_quiz_answer) locked = true;
			}
			
			var _return = buffer_create(256,buffer_grow,1);
			buffer_write(_return,buffer_u16,pkt.answer_choose);
			buffer_write(_return,buffer_s8,_a);
			buffer_write(_return,buffer_bool,_f);
			buffer_write(_return,buffer_u32,_goober.online_id);
			server_send_all(_return);
			buffer_delete(_return);
			break;
	}
}