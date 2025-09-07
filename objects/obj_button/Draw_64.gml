draw_set_alpha(1);


if (!opened_previously && !locked) {
	draw_set_color(button_color);
} else draw_set_color(merge_colour(button_color,c_black,0.15));
draw_rectangle(button.left,button.top,button.right,button.bottom,false);

draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_font(fnt_button);
if (!opened_previously) {
	draw_set_color(c_white)
} else draw_set_color(c_gray);
draw_text_transformed(x+atrophy.ax,y+atrophy.ay,string(button_text),atrophy.axs, atrophy.ays,0);