// =====================================
// INDIKATOR INTERAKSI PINTU KELUAR
// =====================================

// Area pintu
var x1 = 300;
var y1 = 200;
var x2 = 400;
var y2 = 800;

// Posisi cursor
var mx = mouse_x;
var my = mouse_y;

// Cek apakah cursor berada di area pintu
if (
    !instance_exists(obj_puzzle_ui)
    && mx >= x1 && mx <= x2
    && my >= y1 && my <= y2
) {

    // Posisi indikator
    var indicator_x = (x1 + x2) / 2;
    var indicator_y = y1 - 45;

    // Teks interaksi
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
	
	draw_set_font(font_interaksi);

    draw_text(
        indicator_x,
        indicator_y,
        "Keluar Ruangan"
    );

    // Segitiga menghadap ke bawah
    draw_triangle(
        indicator_x - 8, indicator_y + 18,
        indicator_x + 8, indicator_y + 18,
        indicator_x, indicator_y + 30,
        false
    );

    // Reset pengaturan
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
}