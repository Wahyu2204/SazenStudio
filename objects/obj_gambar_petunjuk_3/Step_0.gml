if (mouse_check_button_pressed(mb_left) && position_meeting(mouse_x, mouse_y, id)
    && !global.game_paused && !instance_exists(obj_petunjuk_musik_3)) {
    instance_create_depth(0, 0, -100, obj_petunjuk_musik_3, { idx: 0, spr: spr_gambar_petunjuk });
}