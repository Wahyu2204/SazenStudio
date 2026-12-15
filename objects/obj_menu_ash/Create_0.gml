
// ========================================
// THE ASH CONFIGURATION
// ========================================

// Position
ash_x = 1060;
ash_y = 755;

// Character scale
ash_target_height = 280;

ash_scale = ash_target_height /
    sprite_get_height(spr_menu_ash);

// Appearance interval
ash_interval_min = 60;
ash_interval_max = 180;

ash_timer = random_range(
    ash_interval_min,
    ash_interval_max
);

// Appearance duration
ash_duration_min = 3;
ash_duration_max = 5;

// Fade configuration
ash_fade_in = 0.8;
ash_fade_out = 0.5;

// Initial state
ash_state = 0;
ash_state_timer = 0;

// Transparency
ash_alpha = 0;
ash_max_alpha = 0.55;

// Audio configuration
ash_volume = 0.25;
ash_audio_id = -1;

// TEMPORARY TEST
// ash_timer = 3;