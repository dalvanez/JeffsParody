draw_set_alpha(1)
var _h = display_get_height();
var _w = display_get_gui_width();
switch(room) {
	case rm_main_screen:
		switch(is_server()) {
			case contype.client:
			case contype.server:
				draw_set_font(fnt_answer);
				var _goober = goober_get_presenter();
				if instance_exists(_goober) {
					var _presenter = "Presented by... "+string(_goober.name)+"!";
		
					draw_set_alpha(0.75);
					draw_set_color(c_black);
					draw_rectangle(0,_h-string_height(_presenter),_w,_h,false);
					draw_set_alpha(1);
					draw_set_color(c_white);
					draw_set_halign(fa_left);
					draw_set_valign(fa_bottom);
					draw_text(0,_h,_presenter);
				}
				
				draw_set_color(c_white);
				draw_set_font(fnt_button);
				draw_set_halign(fa_left);
				draw_set_valign(fa_top);
				draw_text(0,0,"Red Team: "+string(global.team_humanity));
				
				draw_set_halign(fa_right);
				draw_text(_w,0,"Blue Team: "+string(global.team_kiplings));
				break;
			default:
				break;
		}
		break;
}