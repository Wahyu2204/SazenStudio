if (mouse_check_button_pressed(mb_left)
    && position_meeting(mouse_x, mouse_y, id)
    && !instance_exists(obj_rak_buku_detail)
    && !instance_exists(obj_puzzle_ui)) {

    instance_create_depth(0, 0, -100, obj_rak_buku_detail);
}