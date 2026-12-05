// =====================================
// KEMBALI
// =====================================

if (mouse_check_button_pressed(mb_right) ||
    keyboard_check_pressed(vk_escape)) {

    room_goto(Memory_Artwork_Menu);
    exit;
}

// =====================================
// SIMPAN GAMBAR
// =====================================

if (keyboard_check_pressed(ord("S"))) {

    if (index >= 0 &&
        index < array_length(memory_sprites)) {

        var _spr = memory_sprites[index];

        if (_spr != -1) {

            var _w = sprite_get_width(_spr);
            var _h = sprite_get_height(_spr);

            var _surf = surface_create(_w, _h);

            if (surface_exists(_surf)) {

                surface_set_target(_surf);

                draw_clear_alpha(c_black, 0);

                draw_set_alpha(1);
                draw_set_color(c_white);

                draw_sprite(
                    _spr,
                    0,
                    sprite_get_xoffset(_spr),
                    sprite_get_yoffset(_spr)
                );

                surface_reset_target();

                var _name = "memory_arc_"
                    + string(index + 1)
                    + ".png";

                surface_save(_surf, _name);
                surface_free(_surf);

                save_notice = 120;
            }
        }
    }
}

// Timer notifikasi
if (save_notice > 0) {
    save_notice--;
}