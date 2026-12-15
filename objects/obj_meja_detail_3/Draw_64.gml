var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

draw_set_alpha(gui_alpha * 0.9);
draw_set_color(c_black);
draw_rectangle(0, 0, _gw, _gh, false);

// Meja
var _spr = spr_meja_kerja_detail;
var _w = sprite_get_width(_spr);
var _h = sprite_get_height(_spr);
var _fit = min(_gw * meja_size / _w, _gh * meja_size / _h) * zoom;
var _ix = _gw / 2 - _w * _fit / 2;
var _iy = _gh / 2 - _h * _fit / 2;

draw_sprite_ext(_spr, 0,
    _ix + sprite_get_xoffset(_spr) * _fit,
    _iy + sprite_get_yoffset(_spr) * _fit,
    _fit, _fit, 0, c_white, gui_alpha);

// Lampu meja (di atas meja)
var _lspr = global.lampu_meja_nyala ? spr_lampu_meja_nyala : spr_lampu_meja_mati;
var _lw = sprite_get_width(_lspr);
var _lh = sprite_get_height(_lspr);
var _ls = (_w * _fit * lamp_w) / _lw;
var _lcx = _ix + _w * _fit * lamp_fx;
var _lcy = _iy + _h * _fit * lamp_fy;
var _dx = _lcx - (_lw / 2 - sprite_get_xoffset(_lspr)) * _ls;
var _dy = _lcy - (_lh / 2 - sprite_get_yoffset(_lspr)) * _ls;

var _hov = !instance_exists(obj_lampu_meja_detail_3)
    && point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0),
        _lcx - _lw * _ls / 2, _lcy - _lh * _ls / 2, _lcx + _lw * _ls / 2, _lcy + _lh * _ls / 2);

if (_hov) draw_sprite_outline_ext(_lspr, _dx, _dy, _ls, _ls, c_yellow, 3, gui_alpha);
draw_sprite_ext(_lspr, 0, _dx, _dy, _ls, _ls, 0, c_white, gui_alpha);

// Barang di atas meja (posisi sama dengan halaman puzzle)
var _t = pz_table(0.5, zoom);
for (var i = 0; i < 14; i++) {
    if (!global.pz_on[i]) continue;
    var _p = pz_item_pos(_t, i);
    pz_draw_c(global.pz_spr[i], _p.x, _p.y, pz_item_scale(_t, i), global.pz_a[i], c_white, gui_alpha);
}

// Sorotan laci
var _lx1 = _ix + _w * _fit * laci_x1;
var _ly1 = _iy + _h * _fit * laci_y1;
var _lx2 = _ix + _w * _fit * laci_x2;
var _ly2 = _iy + _h * _fit * laci_y2;

if (!closing
    && !instance_exists(obj_lampu_meja_detail_3)
    && !instance_exists(obj_puzzle_bayangan_3)
    && !instance_exists(obj_panel_kode_3)
    && !instance_exists(obj_laci_detail_3)
    && point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), _lx1, _ly1, _lx2, _ly2)) {
    draw_set_color(c_yellow);
    draw_set_alpha(gui_alpha);
    draw_rectangle(_lx1, _ly1, _lx2, _ly2, true);
    draw_set_color(c_white);
}

if (laci_msg_timer > 0) {
    draw_set_alpha(gui_alpha);
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_text(_gw / 2, _gh - 140, laci_msg);
    draw_set_halign(fa_left);
}

// Teks
draw_set_alpha(gui_alpha);
draw_set_color(c_white);
draw_set_font(font_interaksi);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

var _busy = instance_exists(obj_lampu_meja_detail_3)
         || instance_exists(obj_puzzle_bayangan_3);

if (!closing && !_busy) {
    if (global.lampu_meja_nyala) {
        draw_text(_gw / 2, _gh - 100, "[E] Atur Barang");
    }
    draw_text(_gw / 2, _gh - 60, "[KLIK] Periksa Lampu   [KLIK KANAN] Tutup");
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);