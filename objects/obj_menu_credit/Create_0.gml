
 // ========================================
// POPUP ANIMATION
// ========================================

popup_alpha = 0;
popup_speed = 12;
popup_closing = false;


// ========================================
// GUI CONFIGURATION
// ========================================

gui_width = 1920;
gui_height = 1080;


// ========================================
// CREDIT PANEL
// ========================================

popup_x = gui_width / 2;
popup_y = gui_height / 2;

popup_width = 1200;
popup_height = 940;

overlay_alpha = 0.85;


// ========================================
// SCROLL AREA
// ========================================

scroll_top = 180;
scroll_bottom = 880;

scroll_position = 0;
scroll_speed = 45;
manual_scroll_speed = 100;

scroll_paused = false;
scroll_finished = false;

scroll_max = 0;
fade_distance = 100;


// ========================================
// TEXT SPACING
// ========================================

section_spacing = 90;
role_spacing = 45;
name_spacing = 65;


// ========================================
// BACK BUTTON
// ========================================

back_x = gui_width / 2;
back_y = 950;

button_width = 260;
button_height = 60;

back_hover = false;


// ========================================
// COLOR PALETTE
// ========================================

color_panel = make_color_rgb(25, 20, 20);
color_border = make_color_rgb(110, 45, 45);

color_heading = make_color_rgb(190, 85, 80);
color_text = make_color_rgb(230, 220, 205);
color_muted = make_color_rgb(150, 140, 130);

color_idle = make_color_rgb(35, 28, 28);
color_selected = make_color_rgb(100, 30, 30);


// ========================================
// AUDIO CONFIGURATION
// ========================================

click_volume = 0.30;
back_volume = 0.25;


// ========================================
// INPUT CONFIGURATION
// ========================================

input_delay = 0.2;


// ========================================
// CREDIT DATA
// ========================================

credit_data = scr_credit_data();


// ========================================
// CALCULATE CREDIT CONTENT HEIGHT
// ========================================

credit_height = 0;

for (var i = 0; i < array_length(credit_data); i++)
{
    var _type = credit_data[i][0];

    switch (_type)
    {
        case "title":
            credit_height += 100;
        break;

        case "studio":
            credit_height += 90;
        break;

        case "section":
            credit_height += section_spacing;
        break;

        case "role":
            credit_height += role_spacing;
        break;

        case "name":
            credit_height += name_spacing;
        break;

        case "message":
            credit_height += 60;
        break;

        case "space":
            credit_height += credit_data[i][1];
        break;
    }
}


// ========================================
// STOP AT FINAL MESSAGE
// ========================================

scroll_max = max(
    0,
    credit_height - 210
    + scroll_bottom - popup_y
);
