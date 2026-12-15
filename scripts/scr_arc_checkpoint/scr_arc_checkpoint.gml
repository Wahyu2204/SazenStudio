
// ========================================
// GET ARC CHECKPOINT
// ========================================

function arc_get_checkpoint()
{
    var n = room_get_name(room);

    if (string_pos("ARC_1", n) == 1)
        return { target_room: ARC_1 };

    if (string_pos("ARC_2", n) == 1)
        return { target_room: ARC_2 };

    if (string_pos("ARC_4", n) == 1)
        return { target_room: ARC_4 };

    if (string_pos("ARC_5", n) == 1)
        return { target_room: ARC_5 };

    return undefined;
}


// ========================================
// SAVE ARC CHECKPOINT
// ========================================

function arc_save_checkpoint(_x, _y)
{
    global.arc_snapshot = {
        has_key:         global.has_key,
        has_wood_weapon: global.has_wood_weapon,
        has_linggis:     global.has_linggis,
        has_kapak:       global.has_kapak,
        weapon_current:  global.weapon_current,
        wood_taken:      global.wood_taken,
        ash_defeated:    global.ash_defeated,
        hp:              global.hp,
        spawn_x:         _x,
        spawn_y:         _y
    };
}


// ========================================
// RESTORE ARC CHECKPOINT
// ========================================

function arc_restore_checkpoint(_skip = true)
{
    var cp = arc_get_checkpoint();

    if (cp == undefined)
    {
        return noone;
    }

    // ====================================
    // RESTORE INVENTORY & PLAYER STATUS
    // ====================================

    if (
        variable_global_exists("arc_snapshot") &&
        is_struct(global.arc_snapshot)
    )
    {
        global.has_key =
            global.arc_snapshot.has_key;

        global.has_wood_weapon =
            global.arc_snapshot.has_wood_weapon;

        global.has_linggis =
            global.arc_snapshot.has_linggis;

        global.has_kapak =
            global.arc_snapshot.has_kapak;

        global.wood_taken =
            global.arc_snapshot.wood_taken;

        global.ash_defeated =
            global.arc_snapshot.ash_defeated;

        global.hp =
            global.arc_snapshot.hp;

        // Restore equipped weapon

        if (variable_struct_exists(
            global.arc_snapshot,
            "weapon_current"
        ))
        {
            global.weapon_current =
                global.arc_snapshot.weapon_current;
        }
        else
        {
            global.weapon_current = 0;
        }

        // Validate weapon ownership

        if (global.weapon_current != 0)
        {
            if (!weapon_owned(global.weapon_current))
            {
                global.weapon_current = 0;
            }
        }

        // Restore original spawn position

        global.target_x =
            global.arc_snapshot.spawn_x;

        global.target_y =
            global.arc_snapshot.spawn_y;
    }

    // ====================================
    // RESET GENERAL DIALOGUE & ENCOUNTER
    // ====================================

    global.dialog_intro_done = false;
    global.ash_encounter_seen = false;
    global.dialog_gate_terkunci_done = false;

    global.dialog_nada_done = false;
    global.dialog_nada_2_done = false;

    global.dialog_ash_done = false;
    global.dialog_ash_respawn_done = false;

    // ====================================
    // ARC CLASSIFICATION
    // ====================================

    var n = room_get_name(room);

    // ====================================
    // ARC 1 CHECKPOINT
    // ====================================

    if (string_pos("ARC_1", n) == 1)
    {
        global.dialog_arc1_done = false;

        global.tut_walk_done = false;
        global.tut_run_done = false;
        global.tut_attack_done = false;
    }

    // ====================================
    // ARC 2 CHECKPOINT
    // ====================================

    // Existing ARC 2 behavior retained.

    // ====================================
    // ARC 3 CHECKPOINT
    // ====================================

    // Deferred until ARC 3 puzzle audit.
    // Uses existing room_restart fallback.

    // ====================================
    // ARC 4 CHECKPOINT
    // ====================================

    if (string_pos("ARC_4", n) == 1)
    {
        global.dialog_arc4_start_done = false;
        global.dialog_gate_4_done = false;
    }

    // ====================================
    // ARC 5 CHECKPOINT
    // ====================================

    if (string_pos("ARC_5", n) == 1)
    {
        if (_skip)
        {
            // Death: directly enter Phase 1

            global.cutscene_arc5_guilt_done = true;

            global.dialog_baskara_kebingungan_5_done =
                true;

            global.dialog_power_5_done = true;

            global.fog_cleared = true;
            global.guilt_fight_started = true;
        }
        else
        {
            // Manual restart: start from beginning

            global.cutscene_arc5_guilt_done = false;

            global.dialog_baskara_kebingungan_5_done =
                false;

            global.dialog_power_5_done = false;

            global.fog_cleared = false;
            global.guilt_fight_started = false;
        }

        // Reset common boss state

        global.guilt_death_start = false;
        global.guilt_defeated_hit = false;

        global.dialog_terakhir_5_done = false;
        global.guilt_defeated = false;

        global.guilt_shield_active = false;
        global.shake_lock = false;

        // Restore ARC 5 spawn position

        if (
            variable_global_exists("arc5_spawn_x") &&
            variable_global_exists("arc5_spawn_y")
        )
        {
            if (
                global.arc5_spawn_x != 0 ||
                global.arc5_spawn_y != 0
            )
            {
                global.target_x = global.arc5_spawn_x;
                global.target_y = global.arc5_spawn_y;
            }
        }
    }

    // ====================================
    // RESET PLAYER STATUS
    // ====================================

    global.hit_count = 0;
    global.game_paused = false;
    global.item_popup_active = false;

    return cp.target_room;
}


// ========================================
// RESTART ARC TO GAMEPLAY
// ========================================

function arc_restart_to_gameplay()
{
    var target = arc_restore_checkpoint(false);

    if (target != noone)
    {
        room_goto(target);
    }
    else
    {
        // Fallback for ARC without checkpoint

        room_restart();
    }
}


// ========================================
// RESET ALL GAMEPLAY STATE
// ========================================

function game_reset_all()
{
    // ====================================
    // INVENTORY & PLAYER STATUS
    // ====================================

    global.has_key = false;

    global.has_wood_weapon = false;
    global.has_linggis = false;
    global.has_kapak = false;

    global.wood_taken = false;
    global.weapon_current = 0;

    global.hp = 100;
    global.hit_count = 0;

    global.game_paused = false;
    global.item_popup_active = false;
    global.shake_lock = false;

    // ====================================
    // GENERAL DIALOGUE
    // ====================================

    global.dialog_intro_done = false;
    global.dialog_nada_done = false;
    global.dialog_ash_done = false;

    // ====================================
    // ARC 1
    // ====================================

    global.dialog_arc1_done = false;
    global.dialog_gate_terkunci_done = false;

    global.ash_defeated = false;
    global.ash_encounter_seen = false;
    global.ash_respawn_ready = false;
    global.dialog_ash_respawn_done = false;

    // Tutorial

    global.tut_walk_done = false;
    global.tut_run_done = false;
    global.tut_attack_done = false;

    // Cutscene

    global.ash_cutscene_done = false;
    global.ash_cs_return = false;

    global.ash_cs_x = 0;
    global.ash_cs_y = 0;

    // ====================================
    // ARC 2
    // ====================================

    global.dialog_arc2_start_done = false;
    global.dialog_nada_2_done = false;
    global.dialog_ash_walk_2_done = false;
    global.dialog_gate_2_done = false;

    global.ash_walk_cs_done = false;

    // Geometry puzzle

    global.block_kubus = false;
    global.block_lingkaran = false;
    global.block_segitiga = false;

    global.lock_inserted = [
        false,
        false,
        false
    ];

    // Puzzle room state

    global.kotak_kayu_hancur = false;
    global.puzzle2_unsealed = false;
    global.brankas_open = false;
    global.has_kunci_puzzle3 = false;

    global.teddy_sprite = array_create(7, -1);
    global.teddy_frame = array_create(7, 0);

    global.cube_dropped = false;

    // ====================================
    // ARC 3
    // ====================================

    global.dialog_arc3_start_done = false;
    global.dialog_gate_3_done = false;
    global.dialog_jam_3_done = false;

    global.gear_count = 0;

    // ====================================
    // ARC 4
    // ====================================

    global.dialog_arc4_start_done = false;
    global.dialog_gate_4_done = false;
    global.dialog_baskara_terkejut_4_done = false;

    // Gate progression

    global.gate4_open = false;
    global.gate4_progress = 0;
    global.gate4_slot = -1;

    // Teleportation

    global.tp_timer = 0;
    global.tp_stop = false;

    // The Ash

    global.ash4_spawn_stop = false;
    global.ash4_run_seen = false;

    // Cutscene

    global.cutscene_arc4_ash_done = false;
    global.arc4_cs_return = false;

    global.arc4_return_x = 0;
    global.arc4_return_y = 0;

    // ====================================
    // ARC 5
    // ====================================

    global.cutscene_arc5_guilt_done = false;

    global.dialog_baskara_kebingungan_5_done =
        false;

    global.dialog_power_5_done = false;
    global.dialog_terakhir_5_done = false;

    global.fog_cleared = false;

    // The Guilt

    global.guilt_fight_started = false;
    global.guilt_shield_active = false;
    global.guilt_phase2_ready = false;

    global.guilt_defeated_hit = false;
    global.guilt_death_start = false;
    global.guilt_defeated = false;

    // Cutscene

    global.cutscene_arc5_end_done = false;

    global.arc5_return_x = 0;
    global.arc5_return_y = 0;

    // Initial spawn position

    global.arc5_spawn_x = 0;
    global.arc5_spawn_y = 0;

    // ====================================
    // CHECKPOINT & SPAWN
    // ====================================

    global.target_x = 0;
    global.target_y = 0;

    global.arc_saved_for = noone;
    global.arc_snapshot = undefined;

    global.respawn_room = noone;
    global.respawn_x = 0;
    global.respawn_y = 0;

    global.skip_cutscene = false;
}
