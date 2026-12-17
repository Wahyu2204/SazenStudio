if (mouse_check_button_pressed(mb_left) && position_meeting(mouse_x, mouse_y, id)
    && !position_meeting(mouse_x, mouse_y, obj_kompor_3)
    && !global.game_paused && !instance_exists(obj_meja_makan_detail_3)) {
    instance_create_depth(0, 0, -100, obj_meja_makan_detail_3, { dari_meja: true });
}