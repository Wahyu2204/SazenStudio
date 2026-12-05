var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

draw_set_alpha(gui_alpha * 0.9);
draw_set_color(c_black);
draw_rectangle(0, 0, _gw, _gh, false);

draw_set_alpha(gui_alpha);
draw_set_color(c_white);

// Gambar kasur
var _spr = spr_ranjang_detail;
var _w = sprite_get_width(_spr);
var _h = sprite_get_height(_spr);
var _fit = min(_gw * 0.8 / _w, _gh * 0.8 / _h);
var _ix = _gw / 2 - _w * _fit / 2;
var _iy = _gh / 2 - _h * _fit / 2;

draw_sprite_ext(_spr, 0,
    _ix + sprite_get_xoffset(_spr) * _fit,
    _iy + sprite_get_yoffset(_spr) * _fit,
    _fit, _fit, 0, c_white, gui_alpha);

// Teddy yang sudah terpasang
for (var i = 0; i < 7; i++) {
    if (global.teddy_placed[i]) {
        draw_teddy(i, _ix + _w * _fit * slot_fx[i], _iy + _h * _fit * slot_fy[i],
                   _w * _fit * slot_w[i], gui_alpha, false);
    }
}

// Baris teddy yang belum dipasang
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

var _list = [];
for (var i = 0; i < 7; i++)
    if (global.teddy_found[i] && !global.teddy_placed[i]) array_push(_list, i);
var _cnt = array_length(_list);

for (var k = 0; k < _cnt; k++) {
    if (_list[k] == drag_id) continue;   // yang diseret digambar di kursor

    var _cx = tray_x(k, _cnt, _gw);
    var _cy = _gh - 70;
    var _hov = (drag_id < 0) && point_in_rectangle(_mx, _my,
        _cx - tray_size / 2, _cy - tray_size / 2, _cx + tray_size / 2, _cy + tray_size / 2);

    draw_teddy(_list[k], _cx, _cy, tray_size, gui_alpha, _hov);
}

// Teddy yang sedang diseret
if (drag_id >= 0) draw_teddy(drag_id, _mx, _my, _w * _fit * slot_w[drag_id], gui_alpha, false);

// Teks
draw_set_font(font_interaksi);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

if (msg_timer > 0) draw_text(_gw / 2, _gh - 150, msg);
draw_text(_gw / 2, 40, "[TAHAN & SERET] Teddy ke siluetnya   [KLIK KANAN] Kembali");

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);