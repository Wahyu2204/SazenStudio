if (alpha <= 0) exit;

draw_set_font(font_dialog);

var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();

var pw = 760;
var ph = 150;
var px = (gui_w - pw) / 2;
var py = gui_h - ph - 60;

// Panel
draw_set_alpha(alpha * 0.8);
draw_set_color(make_color_rgb(20, 16, 12));
draw_roundrect(px, py, px + pw, py + ph, false);

draw_set_alpha(alpha);
draw_set_color(make_color_rgb(220, 170, 95));
draw_roundrect(px, py, px + pw, py + ph, true);

// Judul
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(make_color_rgb(220, 170, 95));
draw_text(gui_w / 2, py + 28, tut_title);

// Tombol (keycap), disusun rata tengah
var gap = 14;
var total_w = 0;
var widths = [];
for (var i = 0; i < array_length(tut_keys); i++) {
    var kw = max(56, string_width(tut_keys[i]) + 32);
    array_push(widths, kw);
    total_w += kw + (i > 0 ? gap : 0);
}

var kx = (gui_w - total_w) / 2;
var ky = py + 48;
var kh = 52;

for (var i = 0; i < array_length(tut_keys); i++) {
    draw_set_color(make_color_rgb(60, 50, 40));
    draw_roundrect(kx, ky, kx + widths[i], ky + kh, false);

    draw_set_color(c_white);
    draw_roundrect(kx, ky, kx + widths[i], ky + kh, true);

    draw_text(kx + widths[i] / 2, ky + kh / 2, tut_keys[i]);
    kx += widths[i] + gap;
}

// Keterangan
draw_set_color(c_white);
draw_text(gui_w / 2, py + ph - 24, tut_hint);

// Reset
draw_set_alpha(1);
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);