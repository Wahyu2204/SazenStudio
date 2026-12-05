var _sealed = needs_linggis && !global.puzzle2_unsealed;

// Pintu: tersegel atau terbuka, hanya untuk pintu yang punya sprite khusus
if (seal_sprite != noone) {
    var _spr = _sealed ? seal_sprite : open_sprite;
    if (_spr != noone) {
        var _sc = door_scale;
        var _w = sprite_get_width(_spr);
        var _h = sprite_get_height(_spr);

        draw_sprite_ext(_spr, 0,
            x - (_w / 2 - sprite_get_xoffset(_spr)) * _sc,
            y - (_h / 2 - sprite_get_yoffset(_spr)) * _sc,
            _sc, _sc, 0, c_white, 1);
    }
} else {
    draw_self();
}

// Indikator
if (
    !global.game_paused
    && global.dialog_gate_2_done
    && target_room != noone
    && instance_exists(obj_player)
) {
    if (point_distance(x, y, obj_player.x, obj_player.y) < interact_range) {

        var indicator_x = x + ind_ox;
		var indicator_y = y + ind_oy;

        var _txt = "[E] Periksa Pintu";
        if (needs_linggis && !_sealed) _txt = "[E] Masuk";

        draw_set_color(c_white);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_set_font(font_interaksi);

        draw_text(indicator_x, indicator_y, _txt);
        draw_triangle(
            indicator_x - 8, indicator_y + 18,
            indicator_x + 8, indicator_y + 18,
            indicator_x, indicator_y + 30,
            false
        );

        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
    }
}