
// ========================================
// PAUSE MENU - CREATE EVENT
// ECHOES OF THE TICKING MIND
// ========================================


// ========================================
// 1. PAUSE LIFECYCLE
// ========================================

// Preserve existing logical gameplay state
if (!variable_global_exists("game_paused")) {
    global.game_paused = false;
}

previous_game_paused = global.game_paused;

// Activate manual pause state
global.pause_menu_active = true;

// Preserve previous GUI resolution
previous_gui_width = display_get_gui_width();
previous_gui_height = display_get_gui_height();

// Snapshot and selective freeze state
pause_room = room;
pause_surface = -1;

// Snapshot recovery buffer
pause_buffer = -1;
pause_snapshot_width = 0;
pause_snapshot_height = 0;

// Lifecycle state
pause_frozen = false;
pause_released = false;
paused_instances = [];


// ========================================
// 1.1 PAUSE RELEASE FUNCTION
// ========================================

// Idempotent lifecycle restoration
pause_release = function() {

    // Prevent duplicate cleanup
    if (pause_released) return;

    pause_released = true;

    // ------------------------------------
    // Restore gameplay instances
    // ------------------------------------

    if (room == pause_room) {

        for (
            var j = 0;
            j < array_length(paused_instances);
            j++
        ) {

            instance_activate_object(
                paused_instances[j]
            );
        }

        // Restore previous logical gameplay state
        global.game_paused = previous_game_paused;

        // Restore previous GUI resolution
        display_set_gui_size(
            previous_gui_width,
            previous_gui_height
        );
    }


    // ------------------------------------
    // Reset pause lifecycle state
    // ------------------------------------

    paused_instances = [];
    pause_frozen = false;

    global.pause_menu_active = false;


    // ------------------------------------
    // Release snapshot surface
    // ------------------------------------

    if (surface_exists(pause_surface)) {

        surface_free(pause_surface);
    }

    pause_surface = -1;


    // ------------------------------------
    // Release snapshot backup buffer
    // ------------------------------------

    if (buffer_exists(pause_buffer)) {

        buffer_delete(pause_buffer);
    }

    pause_buffer = -1;


    // ------------------------------------
    // Reset snapshot dimensions
    // ------------------------------------

    pause_snapshot_width = 0;
    pause_snapshot_height = 0;
};


// ========================================
// 1.2 BRIGHTNESS FALLBACK
// ========================================

if (!variable_global_exists("brightness_level")) {

    global.brightness_level = 50;
}


// ========================================
// 2. GUI CONFIGURATION
// ========================================

gui_width = 1920;
gui_height = 1080;

display_set_gui_size(
    gui_width,
    gui_height
);

gui_center_x = gui_width * 0.5;
gui_center_y = gui_height * 0.5;


// ========================================
// 3. PANEL CONFIGURATION
// ========================================

panel_width = 760;
panel_height = 780;

panel_x = gui_center_x;
panel_y = gui_center_y;

panel_left = panel_x - panel_width * 0.5;
panel_right = panel_x + panel_width * 0.5;

panel_top = panel_y - panel_height * 0.5;
panel_bottom = panel_y + panel_height * 0.5;

overlay_alpha = 0.75;


// ========================================
// 4. TITLE CONFIGURATION
// ========================================

game_title = "ECHOES OF THE TICKING MIND";
pause_title = "PAUSED";

game_title_y = panel_top + 50;
pause_title_y = panel_top + 100;

title_divider_y = panel_top + 150;

footer_divider_y = panel_bottom - 78;
footer_text_y = panel_bottom - 40;

footer_text = "W / S  Navigate    |    ENTER  Select    |    ESC  Resume";


// ========================================
// 5. MENU CONFIGURATION
// ========================================

menu_items = [
    "RESUME",
    "RESTART",
    "SETTINGS",
    "EXIT TO MENU"
];

menu_count = array_length(menu_items);

button_width = 520;
button_height = 88;
button_spacing = 122;

button_x = gui_center_x;
button_start_y = panel_top + 248;


// ----------------------------------------
// Generate button hitboxes
// ----------------------------------------

buttons = array_create(menu_count);

for (var i = 0; i < menu_count; i++) {

    var _cy =
        button_start_y + i * button_spacing;

    buttons[i] = [

        button_x - button_width * 0.5,

        _cy - button_height * 0.5,

        button_x + button_width * 0.5,

        _cy + button_height * 0.5
    ];
}


// ========================================
// 6. COLOR PALETTE
// ========================================

col_panel = make_color_rgb(25, 20, 20);
col_border = make_color_rgb(110, 45, 45);

col_button_idle = make_color_rgb(35, 28, 28);
col_button_selected = make_color_rgb(100, 30, 30);

col_accent = make_color_rgb(200, 75, 75);

col_text = make_color_rgb(230, 220, 205);
col_text_muted = make_color_rgb(150, 140, 130);
col_text_selected = c_white;


// ========================================
// 7. NAVIGATION STATE
// ========================================

selected_button = 0;
hover_button = -1;

previous_selected = 0;

last_mouse_x = device_mouse_x_to_gui(0);
last_mouse_y = device_mouse_y_to_gui(0);

mouse_moved = false;

input_delay = 0.2;
skip_input = 0;


// ========================================
// 8. POPUP ANIMATION
// ========================================

// ----------------------------------------
// Popup fade animation
// ----------------------------------------

popup_alpha = 0;
popup_speed = 12;

popup_closing = false;


// ----------------------------------------
// Selection indicator animation
// ----------------------------------------

indicator_y = button_start_y;
indicator_target_y = button_start_y;
indicator_speed = 14;


// ----------------------------------------
// Button glow animation
// ----------------------------------------

button_glow = array_create(menu_count, 0);
button_glow_speed = 12;

button_glow[selected_button] = 1;


// ========================================
// 9. NAVIGATION AUDIO
// ========================================

hover_volume = 0.15;
click_volume = 0.30;
back_volume = 0.25;

hover_sound_id = -1;
click_sound_id = -1;
back_sound_id = -1;


// ========================================
// 10. TRANSITION STATE
// ========================================

transition_active = false;
transition_alpha = 0;
transition_duration = 0.35;

transition_action = -1;


// ========================================
// 11. CONFIRMATION RESULT
// ========================================

// -1 = No pending action
//  0 = Restart confirmed
//  1 = Exit confirmed

confirmed_action = -1;
