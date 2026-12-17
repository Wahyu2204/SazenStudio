var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

draw_set_alpha(gui_alpha * 0.92);
draw_set_color(c_black);
draw_rectangle(0, 0, _gw, _gh, false);

var _sp = spr_bahan_makanan;
var _w = sprite_get_width(_sp);
var _h = sprite_get_height(_sp);
var _fit = min(_gw * 0.7 / _w, _gh * 0.7 / _h) * zoom;
var _ix = _gw / 2 - _w * _fit / 2;
var _iy = _gh / 2 - _h * _fit / 2;

draw_sprite_ext(_sp, 0, _ix + sprite_get_xoffset(_sp) * _fit, _iy + sprite_get_yoffset(_sp) * _fit,
                _fit, _fit, 0, c_white, gui_alpha);

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);
for (var i = 0; i < 6; i++) {
    var _b = bahan_box(i);
    var _x1 = _ix + _w * _fit * _b[0], _y1 = _iy + _h * _fit * _b[1];
    var _x2 = _ix + _w * _fit * _b[2], _y2 = _iy + _h * _fit * _b[3];

    if (global.bahan_ambil[i]) {
        // Bahan sudah diambil: tutup dengan bayangan gelap
        draw_set_color(c_black);
        draw_set_alpha(gui_alpha * 0.6);
        draw_rectangle(_x1, _y1, _x2, _y2, false);
        draw_set_alpha(gui_alpha);
    } else if (!closing && point_in_rectangle(_mx, _my, _x1, _y1, _x2, _y2)) {
        draw_set_color(c_yellow);
        draw_rectangle(_x1, _y1, _x2, _y2, true);
    }
}

draw_set_alpha(gui_alpha);
draw_set_color(c_white);
draw_set_font(font_interaksi);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
if (!closing) {
    if (msg_timer > 0) draw_text(_gw / 2, _gh * 0.2, msg);
    draw_text(_gw / 2, _gh - 40, "[KLIK] Ambil Bahan   [KLIK KANAN] Tutup");
}
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);