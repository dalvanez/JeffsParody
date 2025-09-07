draw_set_alpha(0.1);
draw_set_color(goober_team_color());
draw_circle(x,y,80,false);


if (leader) {
	if (room==rm_host_lobby) draw_sprite_ext(spr_king,0,x-(image_xscale*(sprite_width)*2),y+(image_yscale*(sprite_height/2)),image_xscale,image_yscale,image_angle,c_yellow,image_alpha);
	else if (presenting) draw_sprite_ext(spr_king,0,x,y-(sprite_height/2),image_xscale*0.5,image_yscale*0.5,image_angle,c_yellow,image_alpha);
}

draw_set_alpha(1);
draw_set_color(c_white);
draw_self();

if tabbed_out {
	draw_sprite(spr_tabbed_out,0,x,y-20);
}

draw_set_color(goober_team_color());
draw_set_font(fnt_button);

var _xs = 1;
if (string_length(string(name))>10) _xs = _xs/((string_length(string(name))-10) div 2);
switch(room) {
	case rm_host_lobby:
		draw_set_halign(fa_left);
		draw_set_valign(fa_middle);
		draw_text_transformed(x+sprite_width,y,string(name),_xs,1,0);
		break;
	case rm_main_screen:
	case rm_question:
		draw_set_halign(fa_center);
		draw_set_valign(fa_top);
		draw_text_transformed(x,y+(sprite_height/2),string(name),0.75*_xs,0.75,0);
		break;
}
