draw_set_alpha(intensity);
draw_set_color(c_gray);
draw_set_font(fnt_subliminals);
draw_set_halign(fa_center);
draw_set_valign(fa_middle)
var _size_var = random_range(0,global.atrophy*.1);
var _th = string_height(string(text));
if (current_time%10!=0) _size_var = 0;
draw_text_ext_transformed(x,y,string(text),(random_range(_th,_th+2)),120,size+_size_var,size+_size_var,0);