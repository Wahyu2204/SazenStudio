
// ========================================
// INITIALIZATION
// ========================================

settings_init();

gui_width = 1920;
gui_height = 1080;

display_set_gui_size(gui_width, gui_height);

// ========================================
// ARC DATA
// ========================================

arc_count = 6;

arc_names = [
    "ARC 1",
    "ARC 2",
    "ARC 3",
    "ARC 4",
    "ARC 5",
    "ARC 6"
];

unlocked = array_create(arc_count, false);
available = array_create(arc_count, true);

// ARC 6 belum diimplementasikan
available[5] = false;

for (var i = 0; i < arc_count; i++)
{
    if (available[i])
    {
        unlocked[i] = arc_is_unlocked(i + 1);
    }
}

// ========================================
// TITLE
// ========================================

title_x = gui_width / 2;
title_y = 100;

// ========================================
// CARD GRID LAYOUT
// ========================================

grid_columns = 3;
grid_rows = 2;

card_width = 460;
card_height = 280;

card_gap_x = 40;
card_gap_y = 40;

grid_width =
    grid_columns * card_width +
    (grid_columns - 1) * card_gap_x;

grid_height =
    grid_rows * card_height +
    (grid_rows - 1) * card_gap_y;

grid_x = (gui_width - grid_width) / 2;
grid_y = 230;

// ========================================
// CARD POSITIONS
// ========================================

cards = array_create(arc_count);

for (var i = 0; i < arc_count; i++)
{
    var _col = i mod grid_columns;
    var _row = i div grid_columns;

    var _x = grid_x +
        _col * (card_width + card_gap_x);

    var _y = grid_y +
        _row * (card_height + card_gap_y);

    cards[i] = {
        x1: _x,
        y1: _y,
        x2: _x + card_width,
        y2: _y + card_height
    };
}

// ========================================
// NAVIGATION
// ========================================

selected_arc = 0;
hover_arc = -1;
previous_selected = -1;

mouse_last_x = -1;
mouse_last_y = -1;

input_delay = 0.2;

// ========================================
// CARD ANIMATION
// ========================================

card_highlight = array_create(arc_count, 0);
card_anim_speed = 12;

glow_time = 0;

// ========================================
// BACK BUTTON
// ========================================

back_x = 250;
back_y = 970;

back_width = 260;
back_height = 60;

back_hover = false;
back_hover_previous = false;

// ========================================
// STATUS MESSAGE
// ========================================

msg = "";
msg_timer = 0;
msg_duration = 2.5;

// ========================================
// COLOR PALETTE
// ========================================

color_panel = make_color_rgb(25, 20, 20);

color_card = make_color_rgb(35, 28, 28);
color_card_locked = make_color_rgb(20, 17, 17);
color_card_selected = make_color_rgb(75, 30, 30);

color_border = make_color_rgb(80, 45, 45);
color_border_selected = make_color_rgb(170, 65, 65);

color_text = make_color_rgb(230, 220, 205);
color_muted = make_color_rgb(150, 140, 130);
color_locked = make_color_rgb(95, 85, 85);

color_accent = make_color_rgb(180, 45, 45);

// ========================================
// MENU AUDIO
// ========================================

hover_volume = 0.15;
click_volume = 0.30;
back_volume = 0.25;

hover_audio_id = -1;
click_audio_id = -1;

// ========================================
// FADE IN
// ========================================

fade_in_alpha = 1;
fade_in_duration = 0.35;

// ========================================
// ROOM TRANSITION
// ========================================

transition_active = false;
transition_alpha = 0;
transition_duration = 0.35;

transition_arc = -1;

// -1 = kembali ke Main Menu
// 1 sampai 6 = load ARC

start_transition = function(_arc)
{
    if (transition_active) return;

    transition_arc = _arc;
    transition_alpha = 0;
    transition_active = true;
};
