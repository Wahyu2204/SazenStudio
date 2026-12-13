
// ========================================
// INITIALIZE SETTINGS
// ========================================

settings_init();

if (!variable_instance_exists(id, "overlay"))
{
    overlay = false;
}

// ========================================
// SETTINGS PARENT OWNERSHIP
// ========================================

if (!variable_instance_exists(id, "settings_owner"))
{
    settings_owner = noone;
}

settings_room = room;

// ========================================
// GUI CONFIGURATION
// ========================================

gui_width = 1920;
gui_height = 1080;

display_set_gui_size(
    gui_width,
    gui_height
);

// ========================================
// POPUP ANIMATION
// ========================================

popup_alpha = 0;
popup_speed = 12;
popup_closing = false;

// ========================================
// POPUP CONFIGURATION
// ========================================

popup_x = gui_width / 2;
popup_y = gui_height / 2;

popup_width = 1100;
popup_height = 760;

// ========================================
// SETTINGS TABS
// ========================================

settings_tabs = [
    "AUDIO",
    "DISPLAY",
    "CONTROLS"
];

current_tab = 0;

tab_width = 300;
tab_height = 65;
tab_spacing = 20;

tab_y = popup_y - 240;

// ========================================
// AUDIO SETTINGS
// ========================================

audio_labels = [
    "Master Volume",
    "Music Volume",
    "SFX Volume"
];

slider_x = popup_x - 20;
slider_y = popup_y - 100;

slider_width = 380;
slider_height = 8;
slider_spacing = 100;

slider_dragging = -1;

// ========================================
// DISPLAY SETTINGS
// ========================================

display_modes = [
    "FULLSCREEN",
    "WINDOWED"
];

resolutions = [
    [640, 360],
    [960, 540],
    [1280, 720],
    [1600, 900],
    [1920, 1080]
];

resize_wait = -1;
center_wait = -1;

// ========================================
// CONTROL REBINDING
// ========================================

waiting_key = -1;

control_names = [
    "Move Left",
    "Move Right",
    "Move Left (Alt)",
    "Move Right (Alt)",
    "Attack",
    "Interaction"
];

control_x = popup_x + 250;
control_y = popup_y - 135;

control_spacing = 60;
control_width = 260;
control_height = 46;

// ========================================
// KEY NAME CONVERSION
// ========================================

key_name = function(_key)
{
    switch (_key)
    {
        case vk_left:    return "LEFT";
        case vk_right:   return "RIGHT";
        case vk_up:      return "UP";
        case vk_down:    return "DOWN";

        case vk_space:   return "SPACE";
        case vk_shift:   return "SHIFT";
        case vk_control: return "CTRL";
        case vk_alt:     return "ALT";
        case vk_enter:   return "ENTER";
        case vk_tab:     return "TAB";
        case vk_escape:  return "ESC";
        case vk_backspace: return "BACKSPACE";
    }

    if (_key >= 65 && _key <= 90)
    {
        return chr(_key);
    }

    if (_key >= 48 && _key <= 57)
    {
        return chr(_key);
    }

    return string(_key);
};

// ========================================
// BUTTON CONFIGURATION
// ========================================

button_width = 260;
button_height = 60;

button_y = popup_y + 310;

reset_x = popup_x - 300;
back_x = popup_x + 300;

// ========================================
// COLOR CONFIGURATION
// ========================================

color_panel = make_color_rgb(25, 20, 20);
color_border = make_color_rgb(110, 45, 45);

color_selected = make_color_rgb(100, 30, 30);
color_idle = make_color_rgb(35, 28, 28);

color_text = make_color_rgb(230, 220, 205);
color_muted = make_color_rgb(150, 140, 130);

color_slider_bg = make_color_rgb(55, 45, 45);
color_slider_fill = make_color_rgb(150, 40, 40);

// ========================================
// UI AUDIO CONFIGURATION
// ========================================

hover_volume = 0.15;
click_volume = 0.30;
back_volume = 0.25;

hover_audio_id = -1;
click_audio_id = -1;

// ========================================
// INPUT CONFIGURATION
// ========================================

input_delay = 0.2;

hover_previous = -1;
