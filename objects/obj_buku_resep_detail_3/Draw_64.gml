var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

draw_set_alpha(gui_alpha * 0.92);
draw_set_color(c_black);
draw_rectangle(0, 0, _gw, _gh, false);

// Buku di kiri
var _sp = spr_buku_resep_3;
var _w = sprite_get_width(_sp);
var _h = sprite_get_height(_sp);
var _fit = min(_gw * 0.4 / _w, _gh * 0.6 / _h) * zoom;
draw_sprite_ext(_sp, 0,
    _gw * 0.28 - (_w / 2 - sprite_get_xoffset(_sp)) * _fit,
    _gh * 0.5 - (_h / 2 - sprite_get_yoffset(_sp)) * _fit,
    _fit, _fit, 0, c_white, gui_alpha);

draw_set_alpha(gui_alpha);
draw_set_font(font_interaksi);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// Catatan di buku
draw_set_color(c_white);
draw_text(_gw * 0.28, _gh * 0.85, petunjuk_teks(1));
draw_text(_gw * 0.725, _gh * 0.9, masak_urutan_teks());

// Daftar resep di kanan
draw_text(_gw * 0.725, _gh * 0.3, "PILIH RESEP");
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

for (var i = 0; i < array_length(list); i++) {
    var _y1 = _gh * 0.40 + i * 80;
    var _hov = point_in_rectangle(_mx, _my, _gw * 0.55, _y1, _gw * 0.9, _y1 + 64);
    var _sel = (global.resep_dipilih == i);

    draw_set_color(_sel ? c_lime : (_hov ? c_yellow : c_white));
    draw_rectangle(_gw * 0.55, _y1, _gw * 0.9, _y1 + 64, true);
    draw_text(_gw * 0.725, _y1 + 32, list[i].nama);
}

draw_set_color(c_white);
if (!closing) {
    if (msg_timer > 0) draw_text(_gw / 2, _gh * 0.12, msg);
    draw_text(_gw / 2, _gh - 40, "[KLIK] Pilih Resep   [KLIK KANAN] Tutup");
}
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);