var _gw = display_get_gui_width();
var _gh = display_get_gui_height();
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

draw_set_alpha(gui_alpha * 0.92);
draw_set_color(c_black);
draw_rectangle(0, 0, _gw, _gh, false);

var _sp;

if (secret_sprite_visible) {
    _sp = spr_kotak_musik_rahasia;
}
else if (global.kotak_musik_diperbaiki) {
    _sp = spr_kotak_musik_diperbaiki;
}
else if (global.kotak_musik_visual_rusak) {
    _sp = spr_kotak_musik_rusak;
}
else {
    _sp = spr_kotak_musik_diperbaiki;
}
var _w = sprite_get_width(_sp);
var _h = sprite_get_height(_sp);
var _fit = min(_gw * kotak_size / _w, _gh * kotak_size / _h) * zoom;
var _cx = _gw / 2, _cy = _gh * 0.45;
var _dx = _cx - (_w / 2 - sprite_get_xoffset(_sp)) * _fit;
var _dy = _cy - (_h / 2 - sprite_get_yoffset(_sp)) * _fit;

var _busy =
    instance_exists(obj_dialog_kotak_rusak_3)
    || instance_exists(obj_pasang_komponen_3)
    || instance_exists(obj_dialog_suara_nada_3);

var _hov = !closing
    && !_busy
    && play_state == 0
    && !secret_sprite_visible
    && point_in_rectangle(
        _mx, _my,
        _cx - _w * _fit / 2,
        _cy - _h * _fit / 2,
        _cx + _w * _fit / 2,
        _cy + _h * _fit / 2
    );

if (_hov) {
    draw_sprite_outline_ext(
        _sp, _dx, _dy, _fit, _fit,
        c_yellow, 3, gui_alpha
    );
}

draw_sprite_ext(_sp, 0, _dx, _dy, _fit, _fit, 0, c_white, gui_alpha);

// TAMPILKAN GEAR 3 DI DALAM LACI
if (secret_sprite_visible && !global.gear_3_didapat) {

    var _gear_x = _cx + (_w * _fit * (gear_x - 0.5));
    var _gear_y = _cy + (_h * _fit * (gear_y - 0.5));

    var _gear_scale = _fit * 0.03;

    var _gear_w = sprite_get_width(spr_gear_3);
    var _gear_h = sprite_get_height(spr_gear_3);

    var _gear_dx = _gear_x
        - (_gear_w / 2 - sprite_get_xoffset(spr_gear_3)) * _gear_scale;

    var _gear_dy = _gear_y
        - (_gear_h / 2 - sprite_get_yoffset(spr_gear_3)) * _gear_scale;

    var _gear_hov = point_distance(
        _mx, _my, _gear_x, _gear_y
    ) <= max(25, _gear_w * _gear_scale / 2);

    if (_gear_hov) {
        draw_sprite_outline_ext(
            spr_gear_3,
            _gear_dx,
            _gear_dy,
            _gear_scale,
            _gear_scale,
            c_yellow,
            3,
            gui_alpha
        );
    }

    draw_sprite_ext(
        spr_gear_3,
        0,
        _gear_dx,
        _gear_dy,
        _gear_scale,
        _gear_scale,
        0,
        c_white,
        gui_alpha
    );
}

// Empat tombol simbol
if (global.tombol_musik_muncul) {
    for (var i = 0; i < 4; i++) {
        var _b = tombol_pos(i);
        var _ts = melodi_sprite(i);
        var _ps = (btn_press == i) ? 1.15 : 1;
        var _s = (_b.sz / max(sprite_get_width(_ts), sprite_get_height(_ts))) * _ps * zoom;
        var _tx = _b.x - (sprite_get_width(_ts) / 2 - sprite_get_xoffset(_ts)) * _s;
        var _ty = _b.y - (sprite_get_height(_ts) / 2 - sprite_get_yoffset(_ts)) * _s;
        var _hb = !closing && !_busy && play_state == 0
            && point_in_rectangle(_mx, _my, _b.x - _b.sz / 2, _b.y - _b.sz / 2,
                                            _b.x + _b.sz / 2, _b.y + _b.sz / 2);
        if (_hb || btn_press == i) draw_sprite_outline_ext(_ts, _tx, _ty, _s, _s, c_yellow, 3, gui_alpha);
        draw_sprite_ext(_ts, 0, _tx, _ty, _s, _s, 0, c_white, gui_alpha);
    }
}

draw_set_alpha(gui_alpha);
draw_set_color(c_white);
draw_set_font(font_interaksi);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

if (note_flash > 0) draw_text(_cx + (note_count - 3) * 50, _cy - _h * _fit / 2 - 30, "♪");

if (!closing) {
    if (msg_timer > 0) draw_text(_gw / 2, _gh * 0.12, msg);
    draw_text(_gw / 2, _gh - 40, "[KLIK] Mainkan / Tekan Tombol   [KLIK KANAN] Tutup");
}
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);