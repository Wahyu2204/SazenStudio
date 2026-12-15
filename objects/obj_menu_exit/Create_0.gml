
// ========================================
// POPUP ANIMATION
// ========================================

popup_alpha = 0;
popup_speed = 12;
popup_closing = false;


// ========================================
// DEFAULT SELECTION
// ========================================

exit_selected = 1;

// 0 = YES
// 1 = NO


// ========================================
// POPUP CONFIGURATION
// ========================================

popup_x = 960;
popup_y = 540;

popup_width = 700;
popup_height = 300;


// ========================================
// BUTTON CONFIGURATION
// ========================================

button_width = 220;
button_height = 65;

button_y = popup_y + 75;

yes_x = popup_x - 140;
no_x = popup_x + 140;


// ========================================
// COLOR CONFIGURATION
// ========================================

color_panel = make_color_rgb(25, 20, 20);
color_border = make_color_rgb(110, 45, 45);

color_selected = make_color_rgb(100, 30, 30);
color_idle = make_color_rgb(35, 28, 28);
color_text = make_color_rgb(230, 220, 205);


// ========================================
// AUDIO VOLUME CONFIGURATION
// ========================================

hover_volume = 0.15;
click_volume = 0.30;
back_volume = 0.25;


// ========================================
// MOUSE CONFIGURATION
// ========================================

mouse_last_x = device_mouse_x_to_gui(0);
mouse_last_y = device_mouse_y_to_gui(0);


// ========================================
// INPUT DELAY
// ========================================

input_delay = 0.2;
