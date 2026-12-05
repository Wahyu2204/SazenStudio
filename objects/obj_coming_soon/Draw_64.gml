var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();

draw_set_color(c_black);
draw_rectangle(0, 0, gui_w, gui_h, false);
draw_set_color(c_white);

// Alpha: fade in di awal, fade out di akhir
var a = 1;
if (timer < fade_time) {
    a = timer / fade_time;
}
else if (timer > total_time - fade_time) {
    a = (total_time - timer) / fade_time;
}

// Skala proporsional, sudah memperhitungkan origin sprite
var sw = sprite_get_width(coming_soon);
var sh = sprite_get_height(coming_soon);
var sc = max(gui_w / sw, gui_h / sh);

var ox = sprite_get_xoffset(coming_soon);
var oy = sprite_get_yoffset(coming_soon);

var left = (gui_w - sw * sc) / 2;
var top  = (gui_h - sh * sc) / 2;

draw_sprite_ext(coming_soon, 0, left + ox * sc, top + oy * sc, sc, sc, 0, c_white, a);