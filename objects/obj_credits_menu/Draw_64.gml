var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

// Background dari main menu (hapus baris ini kalau credits_normal sudah punya latar sendiri)
draw_sprite_stretched(bg_main_menu, 0, 0, 0, _gw, _gh);

draw_set_alpha(1);
draw_set_color(c_white);

draw_sprite_stretched(sprite_credits, 0, 0, 0, _gw, _gh);

draw_set_font(font_interaksi);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(_gw / 2, _gh - 40, "[KLIK / ESC] Kembali");

draw_set_halign(fa_left);
draw_set_valign(fa_top);