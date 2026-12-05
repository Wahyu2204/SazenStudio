var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

// Background dari main menu
draw_sprite_stretched(bg_main_menu, 0, 0, 0, _gw, _gh);

draw_set_alpha(1);
draw_set_color(c_white);

var _spr = sprite_normal;
if (hover != -1 && unlocked[hover] && sprite_exists(sprite_hover[hover])) {
    _spr = sprite_hover[hover];
}
draw_sprite_stretched(_spr, 0, 0, 0, _gw, _gh);

draw_set_alpha(1);
draw_set_color(c_white);
draw_set_font(font_interaksi);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

if (msg_timer > 0) draw_text(_gw / 2, _gh - 90, msg);
draw_text(_gw / 2, _gh - 40, "[KLIK] Pilih Arc   [KLIK KANAN / ESC] Kembali");

if (debug) {
    draw_set_color(c_red);
    for (var i = 0; i < array_length(buttons); i++) {
        var b = buttons[i];
        draw_rectangle(b[0] * _gw, b[1] * _gh, b[2] * _gw, b[3] * _gh, true);
    }
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);