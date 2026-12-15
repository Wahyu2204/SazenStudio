var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

draw_set_alpha(gui_alpha * 0.92);
draw_set_color(c_black);
draw_rectangle(0, 0, _gw, _gh, false);

var _spr = global.lampu_meja_nyala ? spr_lampu_meja_nyala : spr_lampu_meja_mati;
var _w = sprite_get_width(_spr);
var _h = sprite_get_height(_spr);
var _fit = min(_gw * lamp_size / _w, _gh * 0.7 / _h) * zoom;
var _dx = _gw / 2 - (_w / 2 - sprite_get_xoffset(_spr)) * _fit;
var _dy = _gh / 2 - (_h / 2 - sprite_get_yoffset(_spr)) * _fit;

// Outline kuning hanya saat bohlam sudah dipegang dan belum dipasang
var _can = global.bohlam_diambil && !global.bohlam_terpasang && !closing;
if (_can && point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0),
        _gw / 2 - _w * _fit / 2, _gh / 2 - _h * _fit / 2,
        _gw / 2 + _w * _fit / 2, _gh / 2 + _h * _fit / 2)) {
    draw_sprite_outline_ext(_spr, _dx, _dy, _fit, _fit, c_yellow, 3, gui_alpha);
}
draw_sprite_ext(_spr, 0, _dx, _dy, _fit, _fit, 0, c_white, gui_alpha);

draw_set_alpha(gui_alpha);
draw_set_color(c_white);
draw_set_font(font_interaksi);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

if (!closing) {
    if (msg_timer > 0 && msg != "") draw_text(_gw / 2, _gh - 130, msg);
    if (_can) draw_text(_gw / 2, _gh - 90, "[KLIK] Pasang Bohlam");
    draw_text(_gw / 2, _gh - 50, "[KLIK KANAN] Tutup");
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);