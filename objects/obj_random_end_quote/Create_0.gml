audio_stop_all();
switch(irandom_range(0,15)) {
	case 0:
		title = "If god was real, and all's preordained, then who's to say what's real or fake?";
		break;
	case 1:
		title = "We'd end up like always";
		break;
	case 2:
		title = "I don't want you to worry, time won't hurt you";
		break;
	case 3:
		title = "'Cause there's beauty in the breakdown";
		break;
	case 4:
		title = "It's not that you should care, I just wanted you to know";
		break;
	case 5:
		title = "Sometimes goodbye is a second chance";
		break;
	case 6:
		title = "I'm not mad that you don't adore me";
		break;
	case 7:
		title = "Let's search the skies for a while, you and I";
		break;
	case 8:
		title = "Came so close, kill me so slow";
		break;
	case 9:
		title = "Silence is something artificial";
		break;
	case 10:
		title = "Demons run when a good man goes to war";
		break;
	case 11:
		title = "Did you know you're really something?";
		break;
	case 12:
		title = "Destroy the chair";
		break;
	case 13:
		title = "Until I wake I dine on old encounters";
		break;
	case 14:
		title = "I have been over the rainbow and I found nothing there";
		break;
	default:
		title = "Knocked me over like a bucket of red paint\nStain your shiny floor, sprinkle it with my teeth\nI hope in bed I can breathe enough to sleep\nSomeone tell me tell me why happiness ain't cheap";
		break;
}
alarm[0] = 30;
alarm[1] = game_get_speed(gamespeed_fps)*15;