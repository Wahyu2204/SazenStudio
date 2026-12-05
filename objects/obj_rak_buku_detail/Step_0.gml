if (click_delay > 0) click_delay--;

if (!closing) {
    gui_alpha = min(gui_alpha + 0.1, 1);

    // Tutup: klik kanan (ESC tidak dipakai karena memicu pause menu)
    if (mouse_check_button_pressed(mb_right)) closing = true;
}
else {
    gui_alpha = max(gui_alpha - 0.15, 0);
    if (gui_alpha <= 0) instance_destroy();
}