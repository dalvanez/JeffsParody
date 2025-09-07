draw_set_alpha(1);
draw_set_font(fnt_question);
draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
if (attempts>max_attempts) draw_text(display_get_gui_width()/2,(display_get_gui_height()/2)+90,"Uh oh! Connection failed..."+string(fail_reason));

/*if (global.is_presenter) {
	switch(room) {
		case rm_question:
		case rm_main_screen:
			draw_sprite_ext(spr_king,0,100,room_height,1,1,0,c_yellow,1);
			break;
	}
}