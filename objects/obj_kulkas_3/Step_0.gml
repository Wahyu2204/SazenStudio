if (mouse_check_button_pressed(mb_left) && position_meeting(mouse_x, mouse_y, id)
    && !global.game_paused) {
    instance_create_depth(0, 0, -100, obj_petunjuk_3, { idx: 0, spr: spr_catatan_kulkas });
}