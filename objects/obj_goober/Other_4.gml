switch(room) {
	case rm_main_screen:
		if (presenting) {
			x = 20;
			y = room_height-(sprite_height*image_yscale);
		}
		else y = -1000;
		break;
}