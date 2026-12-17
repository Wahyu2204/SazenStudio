
// ========================================
// PAUSE CONFIRMATION - CREATE EVENT
// ECHOES OF THE TICKING MIND
// ========================================


// ========================================
// 1. CONFIRMATION CONFIGURATION
// ========================================

// 0 = RESTART
// 1 = EXIT TO MAIN MENU

if (!variable_instance_exists(id, "confirm_mode")) {

    confirm_mode = 0;
}

if (!variable_instance_exists(id, "pause_owner")) {

    pause_owner = noone;
}


// ========================================
// 2. CONFIRMATION TEXT
// ========================================

switch (confirm_mode) {

    case 0:

        popup_title = "RESTART";

        popup_message =
            "Restart the current chapter?";

        popup_warning =
            "Current chapter progress will be lost.";

        break;


    case 1:

        popup_title = "EXIT TO MENU";

        popup_message =
            "Return to the Main Menu?";

        popup_warning =
            "Unsaved progress will be lost.";

        break;
}


// ========================================
// 3. GUI CONFIGURATION
// ========================================

gui_width = display_get_gui_width();
gui_height = display_get_gui_height();

popup_x = gui_width * 0.5;
popup_y = gui_height * 0.5;

popup_width = 700;
popup_height = 360;

overlay_alpha = 0.75;


// ========================================
// 4. BUTTON CONFIGURATION
// ========================================

button_width = 220;
button_height = 65;

button_y = popup_y + 77;

yes_x = popup_x - 140;
no_x = popup_x + 140;

button_labels = [
    "YES",
    "NO"
];

button_positions = [
    yes_x,
    no_x
];


// ========================================
// 5. DEFAULT SELECTION
// ========================================

// 0 = YES
// 1 = NO

selected_button = 1;
previous_selected = 1;

hover_button = -1;


// ========================================
// 6. COLOR CONFIGURATION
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
// 7. POPUP ANIMATION
// ========================================

popup_alpha = 0;
popup_speed = 12;

popup_closing = false;

confirmed = false;

button_glow = [0, 1];
button_glow_speed = 12;


// ========================================
// 8. MOUSE CONFIGURATION
// ========================================

last_mouse_x = device_mouse_x_to_gui(0);
last_mouse_y = device_mouse_y_to_gui(0);

mouse_moved = false;


// ========================================
// 9. INPUT PROTECTION
// ========================================

input_delay = 0.2;


// ========================================
// 10. AUDIO CONFIGURATION
// ========================================

hover_volume = 0.15;
click_volume = 0.30;
back_volume = 0.25;

hover_sound_id = -1;
click_sound_id = -1;
back_sound_id = -1;
