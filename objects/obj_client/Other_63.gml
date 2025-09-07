var _id = ds_map_find_value(async_load, "id");
if (_id == naming)
{
    if (ds_map_find_value(async_load, "status"))
    {
        if (ds_map_find_value(async_load, "result") != "")
        {
            player_name = ds_map_find_value(async_load, "result");
			if (string_length(string_lettersdigits(string(player_name)))<1) player_name = "Mr. Oopsie!";
			
			alarm[11] = 30;
        } else {
			naming = get_string_async("Give me a nickname FUCKER:","");
		}
	} else {
		naming = get_string_async("Give me a nickname FUCKER:","");
	}
}