var _gw = display_get_gui_width();
var _gh = display_get_gui_height();
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

draw_set_alpha(gui_alpha * 0.95);
draw_set_color(c_black);
draw_rectangle(0, 0, _gw, _gh, false);
draw_set_alpha(gui_alpha);

// Slot (lingkaran seukuran gear yang cocok)
for (var j = 0; j < 3; j++) {
    var _sp = gspr[j];
    var _w = sprite_get_width(_sp);
    var _h = sprite_get_height(_sp);
    var _sx = _gw * slot_fx[j];
    var _sy = _gh * slot_fy;
    var _r = max(60, gsize[j] / 2) * zoom;

    if (global.gear_terpasang[j]) {
	    var _dir = (j mod 2 == 0) ? 1 : -1;
	    draw_sprite_ext(_sp, 0,
	        _sx - (_w / 2 - sprite_get_xoffset(_sp)) * gsc[j] * zoom,
	        _sy - (_h / 2 - sprite_get_yoffset(_sp)) * gsc[j] * zoom,
	        gsc[j] * zoom, gsc[j] * zoom, gear_ang * _dir, c_white, gui_alpha);
	} else {
        var _hov = drag >= 0 && point_distance(_mx, _my, _sx, _sy) < _r;
        draw_set_color(_hov ? c_yellow : c_gray);
        draw_circle(_sx, _sy, _r, true);
        draw_circle(_sx, _sy, _r - 3, true);
    }
}

// Gear yang dimiliki, di baris bawah
for (var i = 0; i < 3; i++) {
    if (!gear_dimiliki(i) || global.gear_terpasang[i]) continue;
    var _s = gspr[i];
    var _w2 = sprite_get_width(_s);
    var _h2 = sprite_get_height(_s);

    // Gear yang diseret mengikuti kursor, yang lain tetap di baris bawah
    var _cx = (i == drag) ? _mx : _gw * (0.3 + i * 0.2);
    var _cy = (i == drag) ? _my : _gh * 0.78;
    var _dx = _cx - (_w2 / 2 - sprite_get_xoffset(_s)) * gsc[i];
    var _dy = _cy - (_h2 / 2 - sprite_get_yoffset(_s)) * gsc[i];
    var _hv = drag < 0 && point_in_rectangle(_mx, _my, _cx - 90, _cy - 90, _cx + 90, _cy + 90);

    if (_hv || i == drag) draw_sprite_outline_ext(_s, _dx, _dy, gsc[i], gsc[i], c_yellow, 3, gui_alpha);
    draw_sprite_ext(_s, 0, _dx, _dy, gsc[i], gsc[i], 0, c_white, gui_alpha);
}

draw_set_alpha(gui_alpha);
draw_set_color(c_white);
draw_set_font(font_interaksi);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
if (!closing) {
    if (msg_timer > 0) draw_text(_gw / 2, _gh * 0.12, msg);
    draw_text(_gw / 2, _gh - 40, "[TAHAN & SERET] Roda gigi ke slot yang ukurannya sama   [KLIK KANAN] Tutup");
}
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);