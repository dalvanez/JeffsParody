switch(room) {
	case rm_host_lobby:
		draw_set_font(fnt_question);
		draw_set_halign(fa_left);
		draw_set_valign(fa_middle);
		var _lobby_text = "Hello Welcome To MY Epic Lobby!!!1"
		var _h = string_height(_lobby_text);
	
		draw_set_alpha(0.8);
		draw_set_color(colorset.darken);
		draw_rectangle(0,0,display_get_gui_width(),_h+10,false);
		
		
		draw_set_color(c_white);
		draw_set_font(fnt_question);
		draw_set_halign(fa_left);
		draw_set_valign(fa_middle);
		draw_text(20,string_height(_lobby_text)/2,_lobby_text);
		
		break;
}
