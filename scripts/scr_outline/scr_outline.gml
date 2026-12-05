/// Gambar outline mengikuti bentuk sprite instance yang memanggilnya
/// Panggil di Draw event, SEBELUM draw_self()
function draw_self_outline(_col, _th) {
    gpu_set_fog(true, _col, 0, 1);

    for (var i = 0; i < 8; i++) {
        var _a = i * 45;
        draw_sprite_ext(sprite_index, image_index,
            x + lengthdir_x(_th, _a), y + lengthdir_y(_th, _a),
            image_xscale, image_yscale, image_angle, c_white, 1);
    }

    gpu_set_fog(false, c_white, 0, 1);
}

/// Outline mengikuti bentuk sprite apa pun (untuk Draw GUI)
function draw_sprite_outline_ext(_spr, _x, _y, _xs, _ys, _col, _th, _alpha) {
    gpu_set_fog(true, _col, 0, 1);
    for (var i = 0; i < 8; i++) {
        var _a = i * 45;
        draw_sprite_ext(_spr, 0,
            _x + lengthdir_x(_th, _a), _y + lengthdir_y(_th, _a),
            _xs, _ys, 0, c_white, _alpha);
    }
    gpu_set_fog(false, c_white, 0, 1);
}