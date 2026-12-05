if (click_delay > 0) click_delay--;

// Kembali ke main menu: klik kanan, ESC, atau klik kiri
if (mouse_check_button_pressed(mb_right)
    || keyboard_check_pressed(vk_escape)
    || (click_delay <= 0 && mouse_check_button_pressed(mb_left))) {
    room_goto(Main_Menu);
}