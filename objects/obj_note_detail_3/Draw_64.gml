var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

draw_set_alpha(gui_alpha * 0.95);
draw_set_color(c_black);
draw_rectangle(0, 0, _gw, _gh, false);

var _sp = spr_note_nada;
var _w = sprite_get_width(_sp);
var _h = sprite_get_height(_sp);
var _fit = min(_gw * 0.6 / _w, _gh * 0.65 / _h) * zoom;
draw_sprite_ext(_sp, 0,
    _gw / 2 - (_w / 2 - sprite_get_xoffset(_sp)) * _fit,
    _gh * 0.47 - (_h / 2 - sprite_get_yoffset(_sp)) * _fit,
    _fit, _fit, 0, c_white, gui_alpha);

draw_set_alpha(gui_alpha);
draw_set_color(c_white);
draw_set_font(font_interaksi);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
if (!closing) draw_text(_gw / 2, _gh - 40, "[KLIK KANAN] Tutup");
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);