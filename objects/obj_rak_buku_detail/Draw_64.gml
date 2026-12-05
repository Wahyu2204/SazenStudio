var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

draw_set_alpha(gui_alpha * 0.85);
draw_set_color(c_black);
draw_rectangle(0, 0, _gw, _gh, false);

draw_set_alpha(gui_alpha);
draw_set_color(c_white);

var _spr = rak_buku_detail;
var _w = sprite_get_width(_spr);
var _h = sprite_get_height(_spr);
var _fit = min(_gw * 0.8 / _w, _gh * 0.8 / _h);
var _ix = _gw / 2 - _w * _fit / 2;
var _iy = _gh / 2 - _h * _fit / 2;

draw_sprite_ext(_spr, 0,
    _ix + sprite_get_xoffset(_spr) * _fit,
    _iy + sprite_get_yoffset(_spr) * _fit,
    _fit, _fit, 0, c_white, gui_alpha);

draw_set_font(font_interaksi);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(_gw / 2, _gh - 70, "[KLIK KANAN] Tutup");
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);