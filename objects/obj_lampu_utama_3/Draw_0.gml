// Lampu utama
var _spr = spr_lampu_utama_mati;
if (state == 1) _spr = lamp_on ? spr_lampu_utama_nyala : spr_lampu_utama_mati;
if (state == 2) _spr = spr_lampu_utama_rusak;
draw_sprite(_spr, 0, lamp_x, lamp_y);

// Sorotan sakelar saat kursor di atasnya
if (state == 0 && !global.game_paused
    && point_in_rectangle(mouse_x, mouse_y, sw_x1, sw_y1, sw_x2, sw_y2)) {
    draw_set_color(c_yellow);
    draw_rectangle(sw_x1, sw_y1, sw_x2, sw_y2, true);

    draw_set_font(font_interaksi);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_white);
    draw_text((sw_x1 + sw_x2) / 2, sw_y1 - 30, "Sakelar");
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}