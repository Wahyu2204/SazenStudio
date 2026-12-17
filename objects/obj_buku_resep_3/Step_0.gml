if (mouse_check_button_pressed(mb_left) && position_meeting(mouse_x, mouse_y, id)
    && !global.game_paused) {

    if (!global.kompor_menyala && !DEV_MODE) {
        msg = "Aku harus menyalakan kompor dulu.";
        msg_timer = room_speed * 2.5;
    } else {
        instance_create_depth(0, 0, -100, obj_buku_resep_detail_3);
    }
}
if (msg_timer > 0) msg_timer--;