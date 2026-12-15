var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

draw_set_alpha(gui_alpha * 0.92);
draw_set_color(c_black);
draw_rectangle(0, 0, _gw, _gh, false);

// Panel kode di kiri
var _spr = spr_panel_kode;
var _w = sprite_get_width(_spr);
var _h = sprite_get_height(_spr);
var _fit = min(_gw * 0.4 / _w, _gh * panel_size / _h) * zoom;
draw_sprite_ext(_spr, 0,
    _gw * panel_cx - (_w / 2 - sprite_get_xoffset(_spr)) * _fit,
    _gh / 2 - (_h / 2 - sprite_get_yoffset(_spr)) * _fit,
    _fit, _fit, 0, c_white, gui_alpha);

draw_set_alpha(gui_alpha);
draw_set_font(font_interaksi);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

var _kp_top = _gh * 0.5 - (4 * btn_h + 3 * btn_gap) / 2;

// Layar input (di atas keypad)
var _n = string_length(code);
for (var i = 0; i < _n; i++) {
    var _bx = _gw * keypad_cx + (i - (_n - 1) / 2) * 56;
    var _by1 = _kp_top - 80;
    draw_set_color(wrong_timer > 0 ? c_red : c_white);
    draw_rectangle(_bx - 24, _by1, _bx + 24, _by1 + 60, true);
    if (i < string_length(input)) draw_text(_bx, _by1 + 30, string_char_at(input, i + 1));
}

// Tombol keypad
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);
for (var j = 0; j < 12; j++) {
    var _x1 = _gw * keypad_cx - (3 * btn_w + 2 * btn_gap) / 2 + (j mod 3) * (btn_w + btn_gap);
    var _y1 = _kp_top + (j div 3) * (btn_h + btn_gap);
    var _hov = point_in_rectangle(_mx, _my, _x1, _y1, _x1 + btn_w, _y1 + btn_h);
    draw_set_color(_hov ? c_yellow : c_white);
    draw_rectangle(_x1, _y1, _x1 + btn_w, _y1 + btn_h, true);
    draw_text(_x1 + btn_w / 2, _y1 + btn_h / 2, btn_label[j]);
}

draw_set_color(c_white);
if (!closing) {
    if (msg_timer > 0) draw_text(_gw / 2, _gh - 90, msg);
    draw_text(_gw / 2, _gh - 45, "[KLIK] Masukkan Kode   [KLIK KANAN] Tutup");
}
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);