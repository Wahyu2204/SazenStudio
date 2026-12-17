
// ========================================
// ARC 6 CONTROLLER - CREATE
// ========================================


// ========================================
// RESET ARC 6 STATE
// ========================================

// Gameplay Locks
global.dialogue_active = false;
global.game_paused = false;
global.pause_menu_active = false;
global.item_popup_active = false;
global.shake_lock = false;

// Previous Chapter Checkpoint
global.arc_saved_for = noone;
global.arc_snapshot = undefined;

// Previous Player Target
global.target_x = 0;
global.target_y = 0;
global.skip_cutscene = false;


// ========================================
// CROSS-CHAPTER AUDIO CLEANUP
// ========================================

audio_stop_all();


// Initialize BGM controller for direct room testing

if (!instance_exists(obj_bgm_controller))
{
    instance_create_depth(
        0, 0, 0, obj_bgm_controller
    );
}

if (instance_exists(obj_bgm_controller)) {

    with (obj_bgm_controller) {

        current_bgm = -1;
        bgm_handle = -1;

        ambience_active = false;
        ambience_id = -1;
        ticking_id = -1;
        whisper_id = -1;

        whisper_timer = random_range(
            whisper_interval_min,
            whisper_interval_max
        );
    }
}


// ========================================
// NARRATIVE MOVEMENT
// ========================================

narrative_speed = 180;

player = noone;


// ========================================
// AUTOMATIC DIALOGUE TRIGGER
// ========================================

trigger_x = 480;

dialogue_triggered = false;


// ========================================
// ENDING TRANSITION
// ========================================

ending_transition_active = false;
ending_transition_finished = false;

ending_transition_alpha = 0;
ending_transition_duration = 1.5;

// ========================================
// ARC 6 - NO WEAPON & COMBAT
// ========================================

global.has_wood_weapon = false;
global.has_linggis = false;
global.has_kapak = false;

global.weapon_current = 0;
global.wood_taken = false;

// ========================================
// SAVE ARC 6 PROGRESSION
// ========================================

save_arc_progress(6);

show_debug_message(
    "[SAVE] ARC 6 Progress Saved."
);