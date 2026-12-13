
// ========================================
// MAIN MENU CONTROLLER - CREATE
// ========================================

// EXISTING GAME SYSTEM
game_reset_all();
settings_init();

// GUI RESOLUTION
gui_width = 1920;
gui_height = 1080;

display_set_gui_size(gui_width, gui_height);

// GAME TITLE
title_x = 340;
title_y = 180;
title_width = 520;

// MENU ITEMS
menu_items = [
    "NEW GAME",
    "LOAD GAME",
    "GALLERY",
    "SETTINGS",
    "CREDITS",
    "EXIT"
];

// MENU POSITION
menu_x = 100;
menu_y = 380;
menu_spacing = 75;
menu_width = 420;
menu_height = 56;

// MENU STATE
menu_selected = 0;
menu_hover = -1;

// MENU COLORS
color_idle = make_color_rgb(180, 175, 170);
color_hover = make_color_rgb(200, 45, 45);
color_selected = c_white;

// MOUSE TRACKING
mouse_last_x = -1;
mouse_last_y = -1;

// SMOOTH INDICATOR
indicator_y = menu_y;
indicator_speed = 14;

// TEXT ANIMATION
text_offset = array_create(
    array_length(menu_items), 0
);

text_offset_max = 12;
text_anim_speed = 12;

// GLOW ANIMATION
glow_time = 0;

// MENU AUDIO
hover_volume = 0.15;
click_volume = 0.30;

previous_selected = menu_selected;

hover_audio_id = -1;
click_audio_id = -1;

// ROOM TRANSITION
transition_active = false;
transition_alpha = 0;
transition_duration = 0.35;
transition_target = -1;

// TRANSITION FUNCTION
start_transition = function(_room)
{
    transition_target = _room;
    transition_alpha = 0;
    transition_active = true;
};

// SETTINGS INPUT PROTECTION
skip_input = 0;