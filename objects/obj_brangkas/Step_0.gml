if (mouse_check_button_pressed(mb_left)
    && position_meeting(mouse_x, mouse_y, id)
    && !instance_exists(obj_brangkas_detail)
    && !instance_exists(obj_kulkas_detail)
    && !instance_exists(obj_rak_buku_detail)) {

    instance_create_depth(0, 0, -100, obj_brangkas_detail);
}