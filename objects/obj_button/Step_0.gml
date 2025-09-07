if struct_exists(button,"left") && !locked {
	button.update_pos(x,y,button_width,button_height);

	if !button.clicked {
		var _arm = false;
		if ((mouse_x > button.left) && (mouse_x < button.right)) {
			if (mouse_y > button.top) && (mouse_y < button.bottom) {
				_arm = true;
			}
		}

		if _arm {
			button.entered = true;
			window_set_cursor(cr_handpoint);
		} else if (button.entered && !_arm) {
			button.entered = false;
			window_set_cursor(cr_arrow);
		}

		if (button.entered && mouse_check_button_released(mb_left) && !locked) {
			if (needs_presenter && (global.is_presenter || instance_exists(obj_server))) {
				button.action();
			} else if (!needs_presenter) button.action();
		}
	} else window_set_cursor(cr_arrow);
}

if global.atrophy > atrophy_threshold {
	var _px = atrophy.ax+(sign(irandom_range(-1,1))*(global.atrophy/atrophy_threshold))*chaos_amount;
	var _py = atrophy.ay+(sign(irandom_range(-1,1))*(global.atrophy/atrophy_threshold))*chaos_amount;
		
	if (abs(_px) < text_leash_range) atrophy.ax = _px;
	if (abs(_py) < text_leash_range) atrophy.ay = _py;
}