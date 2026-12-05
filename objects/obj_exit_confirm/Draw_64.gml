var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

// Layar digelapkan
draw_set_alpha(gui_alpha * 0.7);
draw_set_color(c_black);
draw_rectangle(0, 0, _gw, _gh, false);
draw_set_color(c_white);

// Popup (normal atau hover)
var _spr = sprite_normal;
if (hover != -1 && sprite_exists(sprite_hover[hover])) _spr = sprite_hover[hover];

draw_sprite_stretched_ext(_spr, 0, 0, 0, _gw, _gh, c_white, gui_alpha);

if (debug) {
    draw_set_alpha(1);
    draw_set_color(c_red);
    for (var i = 0; i < array_length(buttons); i++) {
        var b = buttons[i];
        draw_rectangle(b[0] * _gw, b[1] * _gh, b[2] * _gw, b[3] * _gh, true);
    }
    draw_set_color(c_lime);
    draw_text(20, 20, "mouse: " + string_format(device_mouse_x_to_gui(0) / _gw, 1, 3) + ", "
                                + string_format(device_mouse_y_to_gui(0) / _gh, 1, 3));
    draw_text(20, 45, "hover: " + string(hover));
}

draw_set_alpha(1);
draw_set_color(c_white);