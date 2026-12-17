// Buka video setelah jeda
if (!video_opened) {
    open_delay--;
    if (open_delay <= 0) {
        video_open("Cutscene_ARC_5_The_Guilt_Menghilang.mp4");  
        video_enable_loop(false);
        video_opened = true;
    }
    exit;
}

cutscene_timer++;

blink_timer++;
if (blink_timer >= room_speed * 0.5) {
    blink_timer = 0;
    show_skip_text = !show_skip_text;
}

var status = video_get_status();

var key_skip =
    keyboard_check_pressed(vk_space)
    || keyboard_check_pressed(vk_enter)
    || keyboard_check_pressed(vk_escape);

// ========================================
// ARC 5 TO ARC 6 TRANSITION
// ========================================

var _skip_requested =
    cutscene_timer >= skip_delay && key_skip;

var _video_completed =
    cutscene_timer > room_speed &&
    status == video_status_closed;

if (_skip_requested || _video_completed) {

    video_close();

    // Mark ARC 5 Cutscene Completed
    global.cutscene_arc5_end_done = true;

    // Reset Gameplay Locks
    global.game_paused = false;
    global.pause_menu_active = false;
    global.item_popup_active = false;
    global.shake_lock = false;
    global.dialogue_active = false;

    // Reset Previous Player Target
    global.target_x = 0;
    global.target_y = 0;
    global.skip_cutscene = false;

    show_debug_message(
        "[ARC 5] Transitioning to ARC 6."
    );

    room_goto(ARC_6);

    exit;
}