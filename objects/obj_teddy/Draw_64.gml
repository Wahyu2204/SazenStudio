if (picked) {
    var _n = 0;
    for (var i = 0; i < 7; i++) if (global.teddy_found[i]) _n++;

    var _gw = display_get_gui_width();
    var _gh = display_get_gui_height();
    var _a = min(1, popup_timer / (room_speed * 0.5));

    draw_set_alpha(_a * 0.7);
    draw_set_color(c_black);
    draw_rectangle(_gw / 2 - 300, _gh - 220, _gw / 2 + 300, _gh - 140, false);

    draw_set_alpha(_a);
    draw_set_color(c_white);
    draw_set_font(font_interaksi);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text(_gw / 2, _gh - 180, "Boneka Teddy ditemukan (" + string(_n) + "/7)");

    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_alpha(1);
}