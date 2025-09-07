draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_font(fnt_question);
var _qtextheight = string_height(string(text));

//Background
var _bg_bottom = _qtextheight+40;
draw_set_alpha(1);
draw_set_color(color_background);
draw_rectangle(0,0,room_width,room_height,false);
draw_set_color(merge_colour(color_background,c_black,0.3));
draw_rectangle(0,0,display_get_gui_width(),_bg_bottom,false);

//Display Sprite
draw_set_color(c_white)
if sprite_exists(display_sprite) {
	draw_sprite(display_sprite,0,room_width/2,sprite_y)
}

//Question
draw_set_color(c_white);
draw_text(20,0,string(text));