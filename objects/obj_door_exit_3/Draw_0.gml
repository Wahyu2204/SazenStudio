// =====================================
// INDIKATOR INTERAKSI PINTU KELUAR
// =====================================

// Posisi cursor
var mx = mouse_x;
var my = mouse_y;

// Cek apakah cursor berada di area pintu
if (!instance_exists(obj_puzzle_ui)
    && !instance_exists(obj_kulkas_detail)
    && !instance_exists(obj_rak_buku_detail)
    && !instance_exists(obj_brangkas_detail)
    && mouse_x >= x1 && mouse_x <= x2
    && mouse_y >= y1 && mouse_y <= y2) {

    var _ix = (x1 + x2) / 2;
    var _iy = y1 - 45;

    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_font(font_interaksi);

    draw_text(_ix, _iy, "Keluar Ruangan");
    draw_triangle(_ix - 8, _iy + 18, _ix + 8, _iy + 18, _ix, _iy + 30, false);

    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

// DEBUG: hapus setelah pas
draw_set_color(c_red);
draw_rectangle(x1, y1, x2, y2, true);
draw_set_color(c_white);