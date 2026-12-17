if (msg_timer > 0) {
    var _gw = display_get_gui_width();
    var _gh = display_get_gui_height();
    var _a = min(1, msg_timer / (room_speed * 0.5));

    draw_set_alpha(_a * 0.7);
    draw_set_color(c_black);
    draw_rectangle(_gw / 2 - 450, _gh - 220, _gw / 2 + 450, _gh - 140, false);

    draw_set_alpha(_a);
    draw_set_color(c_white);
    draw_set_font(font_interaksi);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text(_gw / 2, _gh - 180, "Terdengar suara sendok dan piring dari dalam ruangan...");
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_alpha(1);
}