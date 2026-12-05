var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

// Sprite digambar penuh layar, hover mengganti sprite
var _s = hover ? back_normal_hover : back_normal;
draw_sprite_stretched(_s, 0, 0, 0, _gw, _gh);

if (debug) {
    draw_set_color(c_red);
    draw_rectangle(area[0], area[1], area[2], area[3], true);
    draw_set_color(c_lime);
    draw_text(20, 20, "mouse: " + string(round(device_mouse_x_to_gui(0))) + ", " + string(round(device_mouse_y_to_gui(0))));
    draw_set_color(c_white);
}