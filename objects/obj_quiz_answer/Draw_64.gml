draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_valign(fa_middle);
draw_set_font(fnt_answer);
draw_set_color(c_white);
if (!reveal) draw_set_color(selected ? c_white : c_ltgray);
else		 draw_set_color(correct ? c_green : c_black);
draw_text(x,y,button_text);