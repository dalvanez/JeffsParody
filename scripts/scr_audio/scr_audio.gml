function audio_play_transition() {
	switch(irandom_range(1,50)) {
		case 1:
			audio_play_sound(snd_twinkle_toes,70,false);
			break;
		case 2:
			audio_play_sound(snd_wiping,70,false);
			break;
		case 3:
			audio_play_sound(snd_yodel,70,false);
			break;
		default:
			audio_play_sound(snd_woosh,70,false);
			break;
	}
}

function audio_music() {
	if audio_is_playing(global.music) audio_stop_sound(global.music);
	switch(room) {
		case rm_host_lobby:
			global.music = audio_play_sound(mus_lobby,100,true);
			break;
		case rm_main_screen:
			switch(irandom_range(0,2)) {
				case 0:
					global.music = audio_play_sound(mus_fortune,100,true);
					break;
				case 1:
					global.music = audio_play_sound(mus_price,100,true);
					break;
				default:
					global.music = audio_play_sound(mus_ride,100,true);
					break;
			}
			break;
		case rm_question:
			switch(irandom_range(0,5)) {
				case 0:
					global.music = audio_play_sound(mus_dreams,100,true);
					break;
				case 1:
					global.music = audio_play_sound(mus_elevate,100,true);
					break;
				case 2:
					global.music = audio_play_sound(mus_minisquarefat,100,true);
					break;
				case 3:
					global.music = audio_play_sound(mus_ruletheworld,100,true);
					break;
				case 4:
					global.music = audio_play_sound(mus_snitch,100,true);
					break;
				default:
					global.music = audio_play_sound(mus_kowa,100,true);
					break;
			}
			break;
	}
}

function audio_play_correct() {
	switch(irandom_range(0,15)){
		case 0:
			audio_play_sound(snd_anime,70,false);
			break;
		case 1:
			audio_play_sound(snd_puzzle_excellent,70,false);
			break;
		case 2:
			audio_play_sound(snd_puzzle_good,70,false);
			break;
		default:
			audio_play_sound(snd_correct,70,false);
			break;
	}
}

function audio_play_incorrect() {
	switch(irandom_range(0,15)){
		case 0:
			audio_play_sound(snd_extreme_pain,70,false);
			break;
		case 1:
			audio_play_sound(snd_hit1,70,false);
			break;
		case 2:
			audio_play_sound(snd_hit2,70,false);
			break;
		default:
			audio_play_sound(snd_buzzer,70,false);
			break;
	}
}