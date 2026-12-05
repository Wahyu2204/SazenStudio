var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

draw_set_alpha(1);
draw_set_color(c_white);

// Background dan panel
draw_sprite_stretched(bg_main_menu, 0, 0, 0, _gw, _gh);
draw_sprite_stretched(sprite_normal, 0, 0, 0, _gw, _gh);

// ===== Gambar memory (landscape) =====
var _spr = memory_sprites[index];

if (unlocked[index] && _spr != -1) {
    var _w = sprite_get_width(_spr);
    var _h = sprite_get_height(_spr);
    var _fit = min(img_w / _w, img_h / _h);

    var _cx = img_x + img_w / 2;
    var _cy = img_y + img_h / 2;

    // Outline tipis saat kursor di atas gambar
    if (hover_img) {
        draw_set_color(c_yellow);
        draw_rectangle(_cx - _w * _fit / 2 - 4, _cy - _h * _fit / 2 - 4,
                       _cx + _w * _fit / 2 + 4, _cy + _h * _fit / 2 + 4, true);
        draw_set_color(c_white);
    }

    draw_sprite_ext(_spr, 0,
        _cx - (_w / 2 - sprite_get_xoffset(_spr)) * _fit,
        _cy - (_h / 2 - sprite_get_yoffset(_spr)) * _fit,
        _fit, _fit, 0, c_white, fade);
}
else {
    // Terkunci / belum ada
    draw_set_color(make_color_rgb(60, 32, 24));
    draw_set_alpha(0.5 * fade);
    draw_rectangle(img_x, img_y, img_x + img_w, img_y + img_h, false);

    draw_set_alpha(fade);
    draw_set_color(c_white);
    draw_set_font(font_interaksi);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text(img_x + img_w / 2, img_y + img_h / 2, "???");
}

// ===== Navigasi:  <  ARC 1  > =====
draw_set_alpha(1);
draw_set_font(font_interaksi);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

var _col_text = make_color_rgb(60, 32, 24);
var _col_hot  = make_color_rgb(150, 25, 30);

draw_set_color(hover_prev ? _col_hot : _col_text);
draw_text_transformed(nav_prev_x, nav_y, "<", 2, 2, 0);

draw_set_color(_col_text);
draw_text_transformed((nav_prev_x + nav_next_x) / 2, nav_y, "ARC " + string(index + 1), 1.5, 1.5, 0);

draw_set_color(hover_next ? _col_hot : _col_text);
draw_text_transformed(nav_next_x, nav_y, ">", 2, 2, 0);

draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);