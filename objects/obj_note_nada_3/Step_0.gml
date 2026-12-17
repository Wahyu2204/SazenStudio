if (global.makanan_habis && !global.game_paused
    && mouse_check_button_pressed(mb_left)
    && position_meeting(mouse_x, mouse_y, id)
    && !global.dialog_note_3_done
    && !instance_exists(obj_dialog_note_3)) {

    instance_create_depth(0, 0, -200, obj_dialog_note_3);
}