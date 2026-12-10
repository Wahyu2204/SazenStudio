if (!gate_open && global.dialog_baskara_terkejut_4_done && instance_exists(obj_player)
    && (is_breaking || progress > 0)) {

    var _gw = display_get_gui_width();
    var _bw = 500, _bh = 28;
    var _bx = _gw / 2 - _bw / 2;
    var _by = 120;

    draw_set_alpha(0.7);
    draw_set_color(c_black);
    draw_rectangle(_bx - 4, _by - 4, _bx + _bw + 4, _by + _bh + 4, false);

    draw_set_alpha(1);
    draw_set_color(c_orange);
    draw_rectangle(_bx, _by, _bx + _bw * (progress / 100), _by + _bh, false);

    draw_set_color(c_white);
    draw_rectangle(_bx, _by, _bx + _bw, _by + _bh, true);

    draw_set_font(font_interaksi);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text(_gw / 2, _by + _bh + 24, string(floor(progress)) + "%");
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

// ===== QTE jam =====
if (!gate_open && ((qte_active && !qte_paused) || qte_flash_timer > 0)) {
    var _cx = display_get_gui_width() / 2;
    var _cy = display_get_gui_height() / 2 + 40;
    var _s = qte_scale;

    draw_sprite_ext(spr_jam_qte, 0, _cx, _cy, _s, _s, 0, c_white, 1);

    if (qte_active) {
        // Area target jarum yang sedang aktif
        var _ts = _s * qte_target_scale;
		var _ang = qte_target[qte_stage];
		var _r = qte_target_radius;
		var _tx = _cx + lengthdir_x(_r, 90 - _ang);
		var _ty = _cy + lengthdir_y(_r, 90 - _ang);
		draw_sprite_ext(spr_area_target_qte, 0, _tx, _ty, _ts, _ts, 90 - _ang - 90 + 0, c_white, 1)
		
		var _tw = 300;
		draw_set_color(c_black);
		draw_rectangle(_cx - _tw / 2, _cy - 330, _cx + _tw / 2, _cy - 316, false);
		draw_set_color(c_yellow);
		draw_rectangle(_cx - _tw / 2, _cy - 330, _cx - _tw / 2 + _tw * (qte_time_left / qte_limit), _cy - 316, false);
		draw_set_color(c_white);

        // Ketiga jarum selalu tampil. Pangkal di tengah, ujung atas yang berputar
        for (var i = 0; i < 3; i++) {
		    var _ns = _s * qte_needle_scale;
		    draw_sprite_ext(qte_needles[i], 0, _cx, _cy, _ns, _ns, -qte_angles[i] + 180, c_white, 1);
		}

        draw_set_font(font_interaksi);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_set_color(c_white);
		var _hint = "[SPASI] Hentikan jarum   [E] Keluar   (" + string(qte_stage + 1) + "/3)";
		draw_text(_cx, _cy + 280 * _s + 40, _hint);
		draw_text(_cx, _cy + 280 * _s + 40, _hint);
        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
    } else {
        draw_set_font(font_interaksi);
        draw_set_halign(fa_center);
        draw_set_color(qte_flash > 0 ? c_lime : c_red);
        draw_text(_cx, _cy, qte_flash > 0 ? "BERHASIL +3%" : "GAGAL!");
        draw_set_color(c_white);
        draw_set_halign(fa_left);
    }
}