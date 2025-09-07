naming = get_string_async("Give me a nickname Sennyor:","");

network_set_config(network_config_connect_timeout,timeout_time);

player_name = "Dummy Idiot!";
client = -1;
attempts = 0;
fail_reason = "Dunno why!";
tabbed_out = false;
connected_to_session = false;
my_goober_id = noone;