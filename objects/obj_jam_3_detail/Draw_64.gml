var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

draw_set_alpha(gui_alpha * 0.9);
draw_set_color(c_black);
draw_rectangle(0, 0, _gw, _gh, false);

var _spr = spr_jam_raksasa_arc_3;
var _w = sprite_get_width(_spr);
var _h = sprite_get_height(_spr);
var _fit = min(_gw * jam_size / _w, _gh * jam_size / _h) * zoom;
var _ix = _gw / 2 - _w * _fit / 2;
var _iy = _gh / 2 - _h * _fit / 2;

draw_sprite_ext(_spr, 0,
    _ix + sprite_get_xoffset(_spr) * _fit,
    _iy + sprite_get_yoffset(_spr) * _fit,
    _fit, _fit, 0, c_white, gui_alpha);

// Jarum jam (digambar lewat kode), hanya setelah jam diaktifkan
if (global.jam_berputar) {
    var _fcx = _ix + _w * _fit * face_fx;
    var _fcy = _iy + _h * _fit * face_fy;
    var _ang_m = global.jam_menit * 6;
    var _ang_j = (global.jam_jam mod 12) * 30 + global.jam_menit * 0.5;
    var _lm = _w * _fit * 0.16;
    var _lj = _w * _fit * 0.11;

    draw_set_alpha(gui_alpha);
    draw_set_color(make_color_rgb(230, 190, 90));
    draw_line_width(_fcx, _fcy, _fcx + lengthdir_x(_lj, 90 - _ang_j), _fcy - lengthdir_y(_lj, 90 - _ang_j) * -1, 10);
    draw_line_width(_fcx, _fcy, _fcx + lengthdir_x(_lm, 90 - _ang_m), _fcy - lengthdir_y(_lm, 90 - _ang_m) * -1, 6);
    draw_circle(_fcx, _fcy, 8, false);
}

draw_set_alpha(gui_alpha);
draw_set_color(c_white);
draw_set_font(font_interaksi);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

if (!closing) {
    if (msg_timer > 0) draw_text(_gw / 2, _gh * 0.08, msg);

    var _wkt = string(global.jam_jam) + ":" + ((global.jam_menit < 10) ? "0" : "") + string(global.jam_menit);

    if (!gear_semua_terpasang()) {
        draw_text(_gw / 2, _gh - 110, "Roda gigi hilang. Terpasang: " + string(global.gear_terpasang[0] + global.gear_terpasang[1] + global.gear_terpasang[2]) + "/3");
        draw_text(_gw / 2, _gh - 70, "[E] Pasang Roda Gigi   [KLIK KANAN] Tutup");
    }
    else if (!global.jam_berputar) {
        draw_text(_gw / 2, _gh - 70, "[E] Aktifkan Jam   [KLIK KANAN] Tutup");
    }
    else if (!global.teralis_3_terbuka) {
        draw_text(_gw / 2, _gh - 110, "Waktu: " + _wkt);
        draw_text(_gw / 2, _gh - 70, "[KIRI/KANAN] Jam   [ATAS/BAWAH] Menit   [SPASI] Setel   [KLIK KANAN] Tutup");
    }
    else {
        draw_text(_gw / 2, _gh - 70, "[KLIK KANAN] Tutup");
    }
}
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);