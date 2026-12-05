// =====================================
// PAUSE MENU DRAW
// =====================================

var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();

// Background gelap memenuhi GUI
draw_set_color(c_black);
draw_set_alpha(0.75);
draw_rectangle(0, 0, gui_w, gui_h, false);

draw_set_alpha(1);
draw_set_color(c_white);

// Pilih sprite
var pause_sprite = spr_pause_normal;
if (hover_button != -1 && hover_button < array_length(sprite_hover)) {
    pause_sprite = sprite_hover[hover_button];
}

// Ukuran asli sprite
var sprite_w = sprite_get_width(pause_sprite);
var sprite_h = sprite_get_height(pause_sprite);

// Skala proporsional
var scale = min(gui_w / sprite_w, gui_h / sprite_h) * 0.85;

// Ukuran hasil gambar
var draw_w = sprite_w * scale;
var draw_h = sprite_h * scale;

// Posisi pojok kiri atas gambar
var draw_x = (gui_w - draw_w) / 2;
var draw_y = (gui_h - draw_h) / 2;

// Perhitungkan origin sprite
var origin_x = sprite_get_xoffset(pause_sprite);
var origin_y = sprite_get_yoffset(pause_sprite);

// Gambar sprite di tengah
draw_sprite_ext(
    pause_sprite,
    0,
    draw_x + origin_x * scale,
    draw_y + origin_y * scale,
    scale,
    scale,
    0,
    c_white,
    1
);