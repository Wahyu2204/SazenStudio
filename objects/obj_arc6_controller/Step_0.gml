
// ========================================
// ARC 6 CONTROLLER - STEP
// ========================================


// ========================================
// PAUSE GUARD
// ========================================

if (global.game_paused ||
    global.pause_menu_active)
{
    exit;
}


// ========================================
// PLAYER VALIDATION
// ========================================

if (!instance_exists(player))
{
    exit;
}


// ========================================
// AUTOMATIC DIALOGUE TRIGGER
// ========================================

if (!dialogue_triggered &&
    !global.dialogue_active &&
    player.x >= trigger_x)
{
    var _started = scr_dialogue_start(
        scr_arc6_dialogue()
    );

    if (_started)
    {
        dialogue_triggered = true;

        player.can_move = false;
        player.move_direction = 0;

        player.sprite_index = spr_baskara_idle;
        player.image_index = 0;

        player.facing = 1;
        player.image_xscale = player.player_scale;

        show_debug_message(
            "[ARC 6] Narrative Dialogue Started."
        );
    }
}


// ========================================
// CHECK DIALOGUE COMPLETION
// ========================================

if (dialogue_triggered &&
    !global.dialogue_active &&
    !ending_transition_active &&
    !ending_transition_finished)
{
    var _dialogue = instance_find(
        obj_dialogue_controller, 0
    );

    if (instance_exists(_dialogue))
    {
        if (_dialogue.dialogue_completed)
        {
            ending_transition_active = true;
            ending_transition_alpha = 0;

            player.can_move = false;
            player.move_direction = 0;

            player.sprite_index = spr_baskara_idle;
            player.image_index = 0;
            player.image_speed = 0;

            show_debug_message(
                "[ARC 6] Ending Transition Started."
            );
        }
    }
}


// ========================================
// WHITE TRANSITION TO TRUE ENDING
// ========================================

if (ending_transition_active &&
    !ending_transition_finished)
{
    var _dt = clamp(
        delta_time / 1000000,
        0,
        0.05
    );

    ending_transition_alpha = min(
        1,
        ending_transition_alpha +
        _dt / max(ending_transition_duration, 0.001)
    );

    if (ending_transition_alpha >= 1)
    {
        ending_transition_active = false;
        ending_transition_finished = true;

        show_debug_message(
            "[ARC 6] Entering True Ending."
        );

        room_goto(ARC_6_Ending);

        exit;
    }
}
