var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();

var box_w = 420;
var box_h = 300;

var x1 = (gui_w - box_w) / 2;
var y1 = (gui_h - box_h) / 2;
var x2 = x1 + box_w;
var y2 = y1 + box_h;

// Background gelap transparan
draw_set_alpha(0.7);
draw_set_color(c_black);
draw_rectangle(0, 0, gui_w, gui_h, false);

// Kotak popup
draw_set_alpha(1);
draw_set_color(make_color_rgb(35, 35, 35));
draw_rectangle(x1, y1, x2, y2, false);

// Judul
draw_set_font(font_popup);
draw_set_color(c_yellow);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(gui_w / 2, y1 + 30, "ITEM DIDAPATKAN!");

// Gambar balok kayu
draw_sprite_ext(
    balok_kayu,
    0,
    (gui_w / 2.1),
	(y1 + box_h / 5),
    0.2,
    0.2,
    0,
    c_white,
    1
);

// Nama item
draw_set_color(c_white);
draw_text(gui_w / 2, y1 + 180, "Balok Kayu");

// Deskripsi
draw_text(gui_w / 2, y1 + 215,
    "Senjata sederhana untuk melindungi diri");

// Petunjuk
draw_set_color(c_ltgray);
draw_text(gui_w / 2, y1 + 265, "Tekan E untuk melanjutkan");

// Reset pengaturan gambar
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);
draw_set_color(c_white);