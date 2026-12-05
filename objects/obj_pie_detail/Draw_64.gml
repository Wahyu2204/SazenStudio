var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

draw_set_alpha(gui_alpha * 0.9);
draw_set_color(c_black);
draw_rectangle(0, 0, _gw, _gh, false);

draw_set_alpha(gui_alpha);
draw_set_color(c_white);

// Pie
var _spr = spr_pie_hancur;
var _w = sprite_get_width(_spr);
var _h = sprite_get_height(_spr);
var _fit = min(_gw * 0.75 / _w, _gh * 0.75 / _h);
var _left = _gw / 2 - _w * _fit / 2;
var _top  = _gh / 2 - _h * _fit / 2;

draw_sprite_ext(_spr, 0,
    _left + sprite_get_xoffset(_spr) * _fit,
    _top + sprite_get_yoffset(_spr) * _fit,
    _fit, _fit, 0, c_white, gui_alpha);

// Balok segitiga (hilang setelah diambil)
var _tx = _left + _w * _fit * tri_fx;
var _ty = _top + _h * _fit * tri_fy;

if (draw_block && !global.block_segitiga) {
    var _bs = sprite_get_width(spr_balok_segitiga);
    var _bh = sprite_get_height(spr_balok_segitiga);
    var _sc = tri_size / max(_bs, _bh);

    var _dx = _tx - (_bs / 2 - sprite_get_xoffset(spr_balok_segitiga)) * _sc;
    var _dy = _ty - (_bh / 2 - sprite_get_yoffset(spr_balok_segitiga)) * _sc;

    var _hov = point_distance(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), _tx, _ty) < tri_size / 2;

    if (_hov) draw_sprite_outline_ext(spr_balok_segitiga, _dx, _dy, _sc, _sc, c_yellow, 4, gui_alpha);

    draw_sprite_ext(spr_balok_segitiga, 0, _dx, _dy, _sc, _sc, 0, c_white, gui_alpha);
}

draw_set_font(font_interaksi);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

if (msg_timer > 0) draw_text(_gw / 2, _gh - 130, msg);
draw_text(_gw / 2, _gh - 70, global.block_segitiga ? "[KLIK KANAN] Kembali" : "[KLIK] Ambil Balok   [KLIK KANAN] Kembali");

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);