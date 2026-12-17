var _gw = display_get_gui_width();
var _gh = display_get_gui_height();
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

draw_set_alpha(gui_alpha * 0.92);
draw_set_color(c_black);
draw_rectangle(0, 0, _gw, _gh, false);
draw_set_alpha(gui_alpha);

// Wajan (placeholder, ganti dengan sprite wajan kalau ada)
draw_set_color(flash > 0 ? c_red : c_dkgray);
draw_ellipse(_gw * 0.2, _gh * 0.3, _gw * 0.55, _gh * 0.62, false);
draw_set_color(c_gray);
draw_ellipse(_gw * 0.2, _gh * 0.3, _gw * 0.55, _gh * 0.62, true);

// Piring (placeholder)
draw_set_color(c_white);
draw_ellipse(_gw * 0.68, _gh * 0.35, _gw * 0.9, _gh * 0.57, true);

// Bahan yang sudah masuk wajan
var _sp = spr_bahan_makanan;
var _bs = 90 / max(sprite_get_width(_sp), sprite_get_height(_sp));
if (state == 0) {
    for (var k = 0; k < array_length(pan); k++) {
        draw_set_color(c_white);
        draw_text(_gw * 0.275, _gh * 0.38 + k * 36, string(k + 1) + ". " + bahan_nama(pan[k]));
    }
}

// Masakan jadi
if (state >= 1) {
    var _fs = (state == 1) ? 0.22 : 0.17;
    var _fw = sprite_get_width(spr_nasi_goreng);
    var _fx = (state == 1) ? _gw * 0.375 : _gw * 0.79;
    var _fy = (state == 1) ? _gh * 0.45 : _gh * 0.46;
    var _sc = (_gw * _fs) / _fw;
    var _hovf = (state == 1) && !closing
        && point_in_rectangle(_mx, _my, _gw * 0.25, _gh * 0.3, _gw * 0.5, _gh * 0.6);
    var _dx = _fx - (_fw / 2 - sprite_get_xoffset(spr_nasi_goreng)) * _sc;
    var _dy = _fy - (sprite_get_height(spr_nasi_goreng) / 2 - sprite_get_yoffset(spr_nasi_goreng)) * _sc;
    if (_hovf) draw_sprite_outline_ext(spr_nasi_goreng, _dx, _dy, _sc, _sc, c_yellow, 3, gui_alpha);
    draw_sprite_ext(spr_nasi_goreng, 0, _dx, _dy, _sc, _sc, 0, c_white, gui_alpha);
}

// Rak bahan di bawah (hanya yang dimiliki), disembunyikan setelah masakan jadi
if (state == 0) {
    for (var k = 0; k < array_length(owned); k++) {
        var _p = bahan_slot(k, array_length(owned), _gh * 0.82);
        var _hov = !closing && point_in_rectangle(_mx, _my, _p.x - 55, _p.y - 40, _p.x + 55, _p.y + 40);
        draw_set_color(_hov ? c_yellow : c_white);
        draw_rectangle(_p.x - 55, _p.y - 40, _p.x + 55, _p.y + 40, true);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_text(_p.x, _p.y, bahan_nama(owned[k]));
    }
}

draw_set_alpha(gui_alpha);
draw_set_color(c_white);
draw_set_font(font_interaksi);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
if (!closing) {
    if (msg_timer > 0) draw_text(_gw / 2, _gh * 0.12, msg);
    if (state == 0) draw_text(_gw / 2, _gh - 40, "[KLIK] Masukkan Bahan   [KLIK KANAN] Tutup");
    else if (state == 1) draw_text(_gw / 2, _gh - 40, "[KLIK] Pindahkan ke Piring");
}
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);