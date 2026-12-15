
// ========================================
// PREVENT DUPLICATE CONTROLLER
// ========================================

if (instance_number(obj_bgm_controller) > 1)
{
    instance_destroy();
    exit;
}

persistent = true;

settings_init();

// ========================================
// BGM CONFIGURATION
// ========================================

current_bgm = -1;
bgm_handle = -1;

// ========================================
// MAIN MENU AMBIENCE
// ========================================

ambience_id = -1;
ticking_id = -1;
whisper_id = -1;

ambience_active = false;

// Base volume
menu_bgm_volume = 0.45;
ambience_volume = 0.20;
ticking_volume = 0.15;
whisper_volume = 0.10;

// Random whisper
whisper_interval_min = 30;
whisper_interval_max = 90;

whisper_timer = random_range(
    whisper_interval_min,
    whisper_interval_max
);
