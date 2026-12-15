var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

draw_set_alpha(gui_alpha * 0.92);
draw_set_color(c_black);
draw_rectangle(0, 0, _gw, _gh, false);

var _spr = spr_laci_terbuka;
var _w = sprite_get_width(_spr);
var _h = sprite_get_height(_spr);
var _fit = min(_gw * laci_size / _w, _gh * laci_size / _h) * zoom;
var _ix = _gw / 2 - _w * _fit / 2;
var _iy = _gh / 2 - _h * _fit / 2;

draw_sprite_ext(_spr, 0,
    _ix + sprite_get_xoffset(_spr) * _fit,
    _iy + sprite_get_yoffset(_spr) * _fit,
    _fit, _fit, 0, c_white, gui_alpha);

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

for (var i = 0; i < array_length(items); i++) {
    if (variable_global_get(items[i].flag)) continue;
    var _p = get_pos(i, _ix, _iy, _w * _fit, _h * _fit);
    var _sp = items[i].spr;
    var _dx = _p.cx - (sprite_get_width(_sp) / 2 - sprite_get_xoffset(_sp)) * _p.s;
    var _dy = _p.cy - (sprite_get_height(_sp) / 2 - sprite_get_yoffset(_sp)) * _p.s;

    if (!closing && point_in_rectangle(_mx, _my, _p.x1, _p.y1, _p.x2, _p.y2)) {
        draw_sprite_outline_ext(_sp, _dx, _dy, _p.s, _p.s, c_yellow, 3, gui_alpha);
    }
    draw_sprite_ext(_sp, 0, _dx, _dy, _p.s, _p.s, 0, c_white, gui_alpha);
}

draw_set_alpha(gui_alpha);
draw_set_color(c_white);
draw_set_font(font_interaksi);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
if (!closing) {
    if (msg_timer > 0) draw_text(_gw / 2, _gh - 110, msg);
    draw_text(_gw / 2, _gh - 60, "[KLIK] Ambil Barang   [KLIK KANAN] Tutup");
}
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);