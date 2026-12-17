
// ========================================
// ARC 6 ENDING CONTROLLER - CREATE
// ========================================

// GUI Configuration
gui_width = 1920;
gui_height = 1080;

display_set_gui_size(gui_width, gui_height);

settings_init();


// ========================================
// RESET GAMEPLAY STATE
// ========================================

global.dialogue_active = false;
global.game_paused = false;
global.pause_menu_active = false;
global.item_popup_active = false;
global.shake_lock = false;


// ========================================
// AUDIO CLEANUP
// ========================================

audio_stop_all();

if (instance_exists(obj_bgm_controller))
{
    with (obj_bgm_controller)
    {
        bgm_handle = -1;
        current_bgm = -1;
    }
}


// ========================================
// VIDEO INITIALIZATION
// ========================================

video_close();

video_file = "ARC6_True_Ending.mp4";

video_started = false;
video_frame_ready = false;
video_failed = false;

video_open_delay = 0.25;
video_timer = 0;

video_start_timeout = 10;
video_max_duration = 45;


// ========================================
// WHITE FADE TRANSITION
// ========================================

ending_fade_alpha = 1;
ending_fade_duration = 1.5;


// ========================================
// FALLBACK CONFIGURATION
// ========================================

ending_finished = false;

ending_failure_timer = 0;
ending_failure_duration = 5;


// ========================================
// FINISH ENDING
// ========================================

finish_ending = function()
{
    if (ending_finished) return;

    ending_finished = true;

    if (video_started)
    {
        video_close();
        video_started = false;
    }


// Save only after successful video playback

if (!video_failed && video_frame_ready)
{
    save_true_ending();
}
else
{
    show_debug_message(
        "[ARC 6] True Ending completion not saved."
    );
}


    global.dialogue_active = false;
    global.game_paused = false;
    global.pause_menu_active = false;
    global.item_popup_active = false;
    global.shake_lock = false;

    settings_apply_audio();

    show_debug_message(
        "[ARC 6] Returning to Main Menu."
    );

    room_goto(Main_Menu);
};

show_debug_message(
    "[ARC 6] Ending Controller Initialized."
);
