var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

draw_set_alpha(gui_alpha * 0.9);
draw_set_color(c_black);
draw_rectangle(0, 0, _gw, _gh, false);

var _spr = spr_gembok_arc_3;
var _w = sprite_get_width(_spr);
var _h = sprite_get_height(_spr);
var _fit = min(_gw * 0.6 / _w, _gh * 0.6 / _h) * zoom;

draw_sprite_ext(_spr, 0,
    _gw / 2 - (_w / 2 - sprite_get_xoffset(_spr)) * _fit,
    _gh / 2 - (_h / 2 - sprite_get_yoffset(_spr)) * _fit,
    _fit, _fit, 0, c_white, gui_alpha);

draw_set_alpha(gui_alpha);
draw_set_color(c_white);
draw_set_font(font_interaksi);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

if (!first_time && !closing) draw_text(_gw / 2, _gh - 70, "[E] Tutup");

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);