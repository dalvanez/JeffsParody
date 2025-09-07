draw_set_alpha(1);
draw_set_color(color_background);
draw_rectangle(x,0,x+width,room_height,false);

draw_set_color(c_white);
draw_set_font(fnt_question);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text_transformed(x+(width/2),y,string(title),.75,.75,0);