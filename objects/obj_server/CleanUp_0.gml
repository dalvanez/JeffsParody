/// @description Clear Server Buffers, DS
ds_map_destroy(clients);
ds_list_destroy(socket_list);
if (server!=-1) network_destroy(server);