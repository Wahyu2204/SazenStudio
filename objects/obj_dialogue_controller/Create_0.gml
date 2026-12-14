// ========================================
// DIALOGUE INITIALIZATION
// ========================================

settings_init();

global.dialogue_active = false;

dialogue_completed = false;

// GUI Resolution
gui_width = 1920;
gui_height = 1080;

display_set_gui_size(gui_width, gui_height);

// Dialogue Box
box_x = 60;
box_y = 790;
box_width = 1800;
box_height = 240;
box_alpha = 0.85;

// Portrait
portrait_x = 190;
portrait_y = 910;
portrait_width = 210;
portrait_height = 210;

// Text Position
name_x = 330;
name_y = 815;

text_x = 330;
text_y = 865;
text_width = 1460;
text_line_height = 38;

// Colors
color_box = c_black;
color_name = make_color_rgb(220, 200, 175);
color_text = make_color_rgb(235, 230, 225);

// Fonts
font_name = fnt_garamond_large;
font_text = fnt_garamond_medium;

// Dialogue Data
dialogue_lines = [];
dialogue_index = 0;

current_name = "";
current_text = "";
current_portrait = -1;

// Typewriter
visible_characters = 0;
typewriter_speed = 40;
text_finished = false;

// Input Delay
input_delay = 0;


// ========================================
// DIALOGUE CHOICE SYSTEM
// ========================================

choice_active = false;
choice_options = [];
choice_index = 0;

// Choice UI
choice_x = 330;
choice_y = 420;
choice_width = 1470;
choice_height = 100;
choice_spacing = 115;

// Choice Colors
choice_color_normal = make_color_rgb(25, 25, 25);
choice_color_selected = make_color_rgb(85, 65, 45);
choice_color_border = make_color_rgb(210, 185, 145);