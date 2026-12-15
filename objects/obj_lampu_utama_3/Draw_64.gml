var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

// Gelap ruangan (dipakai juga oleh tahap berikutnya)
draw_set_color(c_black);
draw_set_alpha(dark_now);
draw_rectangle(0, 0, _gw, _gh, false);

// Kilatan saat lampu meledak
if (flash > 0) {
    draw_set_color(c_white);
    draw_set_alpha(flash);
    draw_rectangle(0, 0, _gw, _gh, false);
}

draw_set_alpha(1);
draw_set_color(c_white);