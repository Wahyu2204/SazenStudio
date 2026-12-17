if (click_delay > 0) click_delay--;

if (!closing) {
    gui_alpha = min(gui_alpha + 0.08, 1);
    zoom = lerp(zoom, 1, 0.15);
    if (click_delay <= 0 && mouse_check_button_pressed(mb_right)) closing = true;
}
else {
    gui_alpha = max(gui_alpha - 0.1, 0);
    zoom = lerp(zoom, 0.8, 0.15);
    if (gui_alpha <= 0) {
        global.game_paused = false;
        instance_destroy();
    }
}