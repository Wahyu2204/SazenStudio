// TAMPILAN KOTAK MUSIK DI ROOM
if (global.kompartemen_musik_terbuka) {
    sprite_index = spr_kotak_musik_rahasia;
}
else if (global.kotak_musik_diperbaiki) {
    sprite_index = spr_kotak_musik_diperbaiki;
}
else if (global.kotak_musik_visual_rusak) {
    sprite_index = spr_kotak_musik_rusak;
}
else {
    sprite_index = spr_kotak_musik_diperbaiki;
}

// DEBUG INTERAKSI
if (mouse_check_button_pressed(mb_left)) {

    var _hover = position_meeting(mouse_x, mouse_y, id);
    var _paused = global.game_paused;
    var _detail = instance_exists(obj_kotak_musik_detail_3);

    if (_hover && !_paused && !_detail) {

        instance_create_depth(
            0, 0, -100,
            obj_kotak_musik_detail_3
        );
    }
}