if (picked) {
    popup_timer--;
    if (popup_timer <= 0) instance_destroy();
    exit;
}

if (global.dialog_note_3_done && !global.game_paused
    && mouse_check_button_pressed(mb_left)
    && position_meeting(mouse_x, mouse_y, id)) {

    picked = true;
    global.has_kunci_pintu_3 = true;
    popup_timer = room_speed * 2;
    // audio_play_sound(snd_ambil_item, 1, false);
}