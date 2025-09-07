/// @description Update Server State and send packets
if (ds_list_size(socket_list)>0) server_send_ping();
alarm[0] = game_get_speed(gamespeed_fps) div 2;