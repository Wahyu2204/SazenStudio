// Sprite teralis tertutup / terbuka
var _spr = gate_open ? teralis_terbuka_4 : teralis_tertutup_4;
var _ox = gate_open ? open_offset_x : gate_offset_x;
var _oy = gate_open ? open_offset_y : gate_offset_y;
var _sx = gate_open ? open_scale_x  : gate_scale_x;
var _sy = gate_open ? open_scale_y  : gate_scale_y;

draw_sprite_ext(_spr, 0, x + _ox + shake_x, y + _oy, _sx, _sy, 0, c_white, 1);

// Indikator interaksi
if (instance_exists(obj_player) && !global.game_paused) {

    var _gx = x + gate_offset_x;   // tengah teralis (tetap, tidak ikut player)
    var _near = abs(obj_player.x - _gx) < interaction_range;

    if (_near) {
        var _ix = _gx + ind_ox;
        var _iy = y + gate_offset_y + ind_oy;

        var _txt = "[E] Periksa Teralis";
		if (gate_open) _txt = "[E] Masuk";
		else if (global.dialog_baskara_terkejut_4_done && global.has_linggis) _txt = "[TAHAN E] Bobol Teralis";

        draw_set_font(font_interaksi);
        draw_set_color(c_white);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);

        draw_text(_ix, _iy, _txt);
        draw_triangle(_ix - 8, _iy + 18, _ix + 8, _iy + 18, _ix, _iy + 30, false);

        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
    }
}

