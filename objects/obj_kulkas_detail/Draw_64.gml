var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

draw_set_alpha(gui_alpha * 0.85);
draw_set_color(c_black);
draw_rectangle(0, 0, _gw, _gh, false);

draw_set_alpha(gui_alpha);
draw_set_color(c_white);

// Isi kulkas
var _spr = spr_isi_kulkas;
var _w = sprite_get_width(_spr);
var _h = sprite_get_height(_spr);
var _fit = min(_gw * 0.8 / _w, _gh * 0.8 / _h);
var _ix = _gw / 2 - _w * _fit / 2;
var _iy = _gh / 2 - _h * _fit / 2;

draw_sprite_ext(_spr, 0,
    _ix + sprite_get_xoffset(_spr) * _fit,
    _iy + sprite_get_yoffset(_spr) * _fit,
    _fit, _fit, 0, c_white, gui_alpha);

// Pie: berganti sprite setelah segitiga diambil
var _pspr = global.block_segitiga ? spr_pie_hancur_tanpa_segitiga : spr_pie_hancur_segitiga;

// Skala dihitung dari satu sprite acuan supaya kedua versi sama ukurannya
var _ps = (_w * _fit * pie_w) / sprite_get_width(spr_pie_hancur_segitiga);
var _pw = sprite_get_width(_pspr);
var _ph = sprite_get_height(_pspr);
var _cx = _ix + _w * _fit * pie_fx;
var _cy = _iy + _h * _fit * pie_fy;

var _dx = _cx - (_pw / 2 - sprite_get_xoffset(_pspr)) * _ps;
var _dy = _cy - (_ph / 2 - sprite_get_yoffset(_pspr)) * _ps;

// Outline hanya saat segitiga belum diambil dan kursor di atas pie
if (!instance_exists(obj_pie_detail)) {
    if (point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0),
        _cx - _pw * _ps / 2, _cy - _ph * _ps / 2,
        _cx + _pw * _ps / 2, _cy + _ph * _ps / 2)) {
        draw_sprite_outline_ext(_pspr, _dx, _dy, _ps, _ps, c_yellow, 3, gui_alpha);
    }
}

draw_sprite_ext(_pspr, 0, _dx, _dy, _ps, _ps, 0, c_white, gui_alpha);

// Petunjuk
if (!instance_exists(obj_pie_detail)) {
    draw_set_font(font_interaksi);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text(_gw / 2, _gh - 70,
        global.block_segitiga ? "[KLIK KANAN] Tutup" : "[KLIK] Periksa Pie   [KLIK KANAN] Tutup");
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}
draw_set_alpha(1);