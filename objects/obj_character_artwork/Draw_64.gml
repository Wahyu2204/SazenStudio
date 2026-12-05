var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

// =====================================
// BACKGROUND
// =====================================

draw_sprite_stretched(
    bg_main_menu,
    0,
    0,
    0,
    _gw,
    _gh
);

// =====================================
// HALAMAN CHARACTER ARTWORK
// =====================================

var _spr = artworks[index];

draw_set_alpha(1);
draw_set_color(c_white);

draw_sprite_stretched(
    _spr,
    0,
    0,
    0,
    _gw,
    _gh
);

// =====================================
// FOTO KARAKTER
// =====================================

if (unlocked[index] && character_sprites[index] != -1) {

    var _char = character_sprites[index];

    var _w = sprite_get_width(_char);
    var _h = sprite_get_height(_char);

    // Area foto dalam bingkai kanan
    var _frame_x = 1150;
    var _frame_y = 270;

    var _frame_w = 430;
    var _frame_h = 460;

    // Skala otomatis
    var _scale = min(
        _frame_w / _w,
        _frame_h / _h
    );

    // Pusat foto
    var _cx = _frame_x + _frame_w / 2;
    var _cy = _frame_y + _frame_h / 2;

    // Posisi sprite dengan kompensasi origin
    var _draw_x = _cx
        - (_w / 2 - sprite_get_xoffset(_char)) * _scale;

    var _draw_y = _cy
        - (_h / 2 - sprite_get_yoffset(_char)) * _scale;

    draw_sprite_ext(
        _char,
        0,
        _draw_x,
        _draw_y,
        _scale,
        _scale,
        0,
        c_white,
        fade
    );
}

// Reset draw
draw_set_alpha(1);
draw_set_color(c_white);