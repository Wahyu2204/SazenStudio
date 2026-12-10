draw_self();

if (instance_exists(obj_player) && !global.game_paused
    && !instance_exists(obj_jam_3_detail)
    && abs(obj_player.x - x) < interaction_range) {

    var _ix = x;
    var _iy = bbox_top - 30;

    draw_set_font(font_interaksi);
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    draw_text(_ix, _iy, "[E] Periksa Jam");
    draw_triangle(_ix - 8, _iy + 18, _ix + 8, _iy + 18, _ix, _iy + 30, false);

    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}