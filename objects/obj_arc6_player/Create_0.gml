// ========================================
// SETTINGS INITIALIZATION
// ========================================

settings_init();

// Dialogue State Safety
if (!variable_global_exists("dialogue_active")) {
    global.dialogue_active = false;
}

// Movement
move_speed = 180;
move_direction = 0;
facing = 1;
can_move = true;

// Character Scale
player_scale = 0.75;

image_xscale = player_scale;
image_yscale = player_scale;

// Animation
sprite_index = spr_baskara_idle;
image_speed = 1;

// Boundary
boundary_left = 100;
boundary_right = room_width - 100;

// Temporary Fullscreen


// Character Lighting
image_blend = make_color_rgb(220, 220, 220);

// Dialogue Freeze
dialogue_frozen = false;
dialogue_saved_speed = 1;