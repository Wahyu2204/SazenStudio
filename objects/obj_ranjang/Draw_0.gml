var _cs = block_size / 2 + 10;
var _over_cube = (state == 4) && point_in_rectangle(mouse_x, mouse_y,
    cube_cx - _cs, cube_cy - _cs, cube_cx + _cs, cube_cy + _cs);

// Outline ranjang: tidak muncul saat kursor di balok
if (!_over_cube && !instance_exists(obj_ranjang_detail) && !global.game_paused
    && position_meeting(mouse_x, mouse_y, id)) {
    draw_self_outline(c_yellow, 3);
}
draw_self();

// Balok kubus
if (state >= 2 && state <= 4) {
    var _spr = spr_balok_kubus;
    var _w = sprite_get_width(_spr);
    var _h = sprite_get_height(_spr);
    var _sc = block_size / max(_w, _h);

    var _dx = cube_cx - (_w / 2 - sprite_get_xoffset(_spr)) * _sc;
    var _dy = cube_cy - (_h / 2 - sprite_get_yoffset(_spr)) * _sc;

    if (_over_cube) {
        draw_sprite_outline_ext(_spr, _dx, _dy, _sc, _sc, c_yellow, 3, 1);
    }

    draw_sprite_ext(_spr, 0, _dx, _dy, _sc, _sc, 0, c_white, 1);
}