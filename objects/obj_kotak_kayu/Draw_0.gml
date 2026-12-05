var _hover = position_meeting(mouse_x, mouse_y, id);

// Kotak: outline hanya saat masih utuh
if (state == 0 && _hover) {
    draw_self_outline(c_yellow, 4);
}
draw_self();

// Balok lingkaran (state 1 = kotak hancur, balok belum diambil)
if (state == 1) {
    var _bw = sprite_get_width(spr_balok_lingkaran);
    var _bh = sprite_get_height(spr_balok_lingkaran);
    var _sc = block_size / max(_bw, _bh);

    var _bx = x + block_ox - (_bw / 2 - sprite_get_xoffset(spr_balok_lingkaran)) * _sc;
    var _by = y + block_oy - (_bh / 2 - sprite_get_yoffset(spr_balok_lingkaran)) * _sc;

    // Outline balok saat kursor di atasnya
    if (_hover) {
        gpu_set_fog(true, c_yellow, 0, 1);
        for (var i = 0; i < 8; i++) {
            draw_sprite_ext(spr_balok_lingkaran, 0,
                _bx + lengthdir_x(4, i * 45), _by + lengthdir_y(4, i * 45),
                _sc, _sc, 0, c_white, 1);
        }
        gpu_set_fog(false, c_white, 0, 1);
    }

    draw_sprite_ext(spr_balok_lingkaran, 0, _bx, _by, _sc, _sc, 0, c_white, 1);
}