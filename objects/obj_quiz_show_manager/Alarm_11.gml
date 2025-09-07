if (layer_exists("Subliminals") && (global.atrophy > atrophy_threshold*1.5)) instance_create_layer(random_range(0,display_get_gui_width()),random_range(0,display_get_gui_height()),"Subliminals",obj_subliminals);

var _atrophy_range = clamp(-(global.atrophy*25)+360,6,360);

if (global.atrophy>(atrophy_threshold*.8) && global.atrophy<15) {
	if (!audio_group_is_loaded(audiogroup_atrophy)) audio_group_load(audiogroup_atrophy);
	else {
		
		if (!audio_is_playing(snd_ambience)) {
			ambience = audio_play_sound(snd_ambience,50,true);
		} else if ambience!=noone {
			audio_sound_gain(ambience,0.2+(ambience_max_gain*(global.atrophy/(atrophy_threshold*2))),1000);
		}
		
		
		if (global.atrophy>(atrophy_threshold*1.25)) {
			switch(irandom_range(1,100)) {
				case 3:
				case 6:
				case 9:
				case 58:
					if (!audio_is_playing(snd_motor)) {
						var motor = audio_play_sound(snd_motor,40,false,0);
						audio_sound_gain(motor,1,1000);
					}
					break;
				case 5:
					if (!audio_is_playing(snd_knocking) && !knocked) {
						audio_play_sound(snd_knocking,100,false,1);
						knocked = true;
					}
					break;
			}
		}
	}
} else if global.atrophy>=15 {
	if (!audio_group_is_loaded(audiogroup_atrophy)) audio_group_load(audiogroup_atrophy);
	else {
		if audio_is_playing(ambience) audio_sound_gain(ambience,0,10000);
		if !audio_is_playing(snd_horror) {
			horror = audio_play_sound(snd_horror,100,true,0);
			audio_sound_gain(horror,1,1000);
		}
	}
}

//global.atrophy+=0.005;
alarm[11] = irandom_range(5,_atrophy_range);