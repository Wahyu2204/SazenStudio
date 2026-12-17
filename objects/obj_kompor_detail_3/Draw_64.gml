var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

draw_set_alpha(gui_alpha * 0.92);
draw_set_color(c_black);
draw_rectangle(0, 0, _gw, _gh, false);

draw_set_alpha(gui_alpha);
draw_set_font(font_interaksi);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

var _p = get_p();
var _gtop = _gh * 0.18;
var _gH = _gh * 0.42;
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);
var _names = ["PIPA A", "PIPA B", "PIPA C"];

for (var j = 0; j < 3; j++) {
    var _cx = _gw * (0.25 + j * 0.25);

    // Pipa
    var _sp = spr_pipa_3;
    var _w = sprite_get_width(_sp);
    var _h = sprite_get_height(_sp);
    var _s = (_gh * pipe_size) / _h;
    draw_sprite_ext(_sp, 0,
        _cx - 70 - (_w / 2 - sprite_get_xoffset(_sp)) * _s,
        _gtop + _gH / 2 - (_h / 2 - sprite_get_yoffset(_sp)) * _s,
        _s, _s, 0, c_white, gui_alpha);

    // Pengukur tekanan (0 sampai 10)
    var _gx = _cx + 40;
    var _ok = (_p[j] == target[j]);
    draw_set_color(c_dkgray);
    draw_rectangle(_gx - 14, _gtop, _gx + 14, _gtop + _gH, false);

    var _fill = clamp(_p[j], 0, 10) / 10 * _gH;
    draw_set_color(_ok ? c_lime : make_color_rgb(170, 65, 45));
    draw_rectangle(_gx - 14, _gtop + _gH - _fill, _gx + 14, _gtop + _gH, false);

    // Garis target
    var _ty = _gtop + _gH - target[j] / 10 * _gH;
    draw_set_color(c_green);
    draw_line_width(_gx - 24, _ty, _gx + 24, _ty, 3);

    draw_set_color(c_white);
    draw_text(_gx, _gtop - 24, string(_p[j]) + " / " + string(target[j]));
    draw_text(_cx - 70, _gtop + _gH + 30, _names[j]);

    // Katup: [-]  putaran  [+]
    var _by = _gh * 0.76;
    draw_text(_cx, _by - 22, "KATUP " + string(j + 1));

    var _hm = point_in_rectangle(_mx, _my, _cx - 110, _by, _cx - 50, _by + 60);
    var _hp = point_in_rectangle(_mx, _my, _cx + 50, _by, _cx + 110, _by + 60);

    draw_set_color(_hm ? c_yellow : c_white);
    draw_rectangle(_cx - 110, _by, _cx - 50, _by + 60, true);
    draw_text(_cx - 80, _by + 30, "-");

    draw_set_color(_hp ? c_yellow : c_white);
    draw_rectangle(_cx + 50, _by, _cx + 110, _by + 60, true);
    draw_text(_cx + 80, _by + 30, "+");

    draw_set_color(c_white);
    draw_text(_cx, _by + 30, string(v[j]));
}

draw_set_color(c_white);
if (!closing) {
    if (msg_timer > 0) draw_text(_gw / 2, _gh * 0.07, msg);
    draw_text(_gw / 2, _gh - 40, "[KLIK] Putar Katup   [KLIK KANAN] Tutup");
}
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);