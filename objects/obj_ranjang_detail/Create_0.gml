depth = -100;

gui_alpha = 0;
closing = false;
click_delay = 3;
close_timer = -1;

drag_id = -1;           // teddy yang sedang diseret (-1 = tidak ada)
msg = "";
msg_timer = 0;

// Titik tengah tiap siluet (0 sampai 1), urutan = teddy_id 0..6
slot_fx = [0.283, 0.400, 0.718, 0.500, 0.182, 0.622, 0.850];
slot_fy = [0.355, 0.709, 0.335, 0.303, 0.740, 0.709, 0.716];
slot_w  = [0.20,  0.225, 0.215, 0.205, 0.235, 0.225, 0.21];   // ukuran per teddy
slot_r  = 0.08;        // ukuran teddy yang terpasang (relatif ke lebar gambar)

tray_size = 100;
tray_gap  = 120;
tray_x = function(_k, _cnt, _gw) { return _gw / 2 + (_k - (_cnt - 1) / 2) * tray_gap; };

// Menggambar satu teddy berukuran maksimal _size, titik tengah (_cx, _cy)
draw_teddy = function(_id, _cx, _cy, _size, _a, _outline) {
    var _ts = global.teddy_sprite[_id];
    if (_ts >= 0 && sprite_exists(_ts)) {
        var _fr = global.teddy_frame[_id];
        var _tw = sprite_get_width(_ts);
        var _th = sprite_get_height(_ts);
        var _sc = _size / max(_tw, _th);
        var _dx = _cx - (_tw / 2 - sprite_get_xoffset(_ts)) * _sc;
        var _dy = _cy - (_th / 2 - sprite_get_yoffset(_ts)) * _sc;
        if (_outline) draw_sprite_outline_ext(_ts, _dx, _dy, _sc, _sc, c_yellow, 3, _a);
        draw_sprite_ext(_ts, _fr, _dx, _dy, _sc, _sc, 0, c_white, _a);
    } else {
        // Cadangan kalau sprite belum tersimpan
        draw_set_color(c_orange);
        draw_rectangle(_cx - _size / 2, _cy - _size / 2, _cx + _size / 2, _cy + _size / 2, false);
        draw_set_color(c_black);
        draw_set_halign(fa_center); draw_set_valign(fa_middle);
        draw_text(_cx, _cy, string(_id));
        draw_set_color(c_white);
    }
};