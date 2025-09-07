//Draw Columns
if playing == true {
	draw_set_alpha(1);
	var _w = display_get_gui_width()/columns;
	var _h = display_get_gui_height()*7;
	var _col = [colorset.main, colorset.secondary,colorset.tertiary,colorset.highlight];
	var _cl = array_length(_col);
	for (var i = 0; i<columns; i++) {
		draw_set_color(_col[(i+color_offset) mod _cl])
		var _x = _w+((i-1)*_w);
		var _y = (progress+((_h*(column_offset*(i-(columns div 2))))/_h));
		draw_rectangle(_x,_y,_x+_w,_y+_h,false);
	}
	progress+=wipe_acceleration;
}