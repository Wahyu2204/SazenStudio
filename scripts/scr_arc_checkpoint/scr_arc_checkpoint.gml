
// ========================================
// GET ARC CHECKPOINT
// ECHOES OF THE TICKING MIND
// ========================================

function arc_get_checkpoint()
{
    var _room_name = room_get_name(room);

    // ====================================
    // ARC 1
    // ====================================

    if (string_pos("ARC_1", _room_name) == 1)
    {
        return {
            arc_id: 1,
            target_room: ARC_1
        };
    }

    // ====================================
    // ARC 2
    // ====================================

    if (string_pos("ARC_2", _room_name) == 1)
    {
        return {
            arc_id: 2,
            target_room: ARC_2
        };
    }

    // ====================================
    // ARC 3
    // ====================================

    if (string_pos("ARC_3", _room_name) == 1)
    {
        return {
            arc_id: 3,
            target_room: ARC_3
        };
    }

    // ====================================
    // ARC 4
    // ====================================

    if (string_pos("ARC_4", _room_name) == 1)
    {
        return {
            arc_id: 4,
            target_room: ARC_4
        };
    }

    // ====================================
    // ARC 5
    // ====================================

    if (string_pos("ARC_5", _room_name) == 1)
    {
        return {
            arc_id: 5,
            target_room: ARC_5
        };
    }

    // ====================================
    // UNSUPPORTED ROOM
    // ====================================

    return undefined;
}



// ========================================
// SAVE ARC CHECKPOINT
// ========================================

function arc_save_checkpoint(_x, _y)
{
    // ====================================
    // 1. VALIDATE CURRENT ARC
    // ====================================

    var cp = arc_get_checkpoint();

    if (cp == undefined)
    {
        return false;
    }

    // Only save from the main ARC room

    if (room != cp.target_room)
    {
        return false;
    }


    // ====================================
    // 2. INITIALIZE CHECKPOINT STATE
    // ====================================

    if (!variable_global_exists("arc_saved_for"))
    {
        global.arc_saved_for = noone;
    }

    if (!variable_global_exists("arc_snapshot"))
    {
        global.arc_snapshot = undefined;
    }


    // ====================================
    // 3. OVERWRITE PROTECTION
    // ====================================

    if (global.arc_saved_for == cp.arc_id)
    {
        if (is_struct(global.arc_snapshot))
        {
            if (variable_struct_exists(
                global.arc_snapshot,
                "arc_id"
            ))
            {
                if (global.arc_snapshot.arc_id == cp.arc_id)
                {
                    return false;
                }
            }
        }
    }


    // ====================================
    // 4. CREATE ARC SNAPSHOT
    // ====================================

    global.arc_snapshot = {

        // Checkpoint identity

        arc_id:          cp.arc_id,
        target_room:     cp.target_room,

        // Inventory

        has_key:         global.has_key,
        has_wood_weapon: global.has_wood_weapon,
        has_linggis:     global.has_linggis,
        has_kapak:       global.has_kapak,

        // Equipped weapon

        weapon_current:  global.weapon_current,

        // Gameplay state

        wood_taken:      global.wood_taken,
        ash_defeated:    global.ash_defeated,

        // Player status

        hp:              global.hp,

        // Original spawn position

        spawn_x:         _x,
        spawn_y:         _y
    };


    // ====================================
    // 5. REGISTER CHECKPOINT IDENTITY
    // ====================================

    global.arc_saved_for = cp.arc_id;

    return true;
}


// ========================================
// VALIDATE ARC CHECKPOINT
// ========================================

function arc_checkpoint_is_valid(_arc_id)
{
    // Check global snapshot availability

    if (!variable_global_exists("arc_snapshot"))
    {
        return false;
    }

    if (!variable_global_exists("arc_saved_for"))
    {
        return false;
    }

    // Check snapshot data type

    if (!is_struct(global.arc_snapshot))
    {
        return false;
    }

    // Check registered ARC identity

    if (global.arc_saved_for != _arc_id)
    {
        return false;
    }

    // Check snapshot ARC identity

    if (!variable_struct_exists(
        global.arc_snapshot,
        "arc_id"
    ))
    {
        return false;
    }

    if (global.arc_snapshot.arc_id != _arc_id)
    {
        return false;
    }

    // Check required snapshot properties

    var _required_fields = [
        "target_room",
        "has_key",
        "has_wood_weapon",
        "has_linggis",
        "has_kapak",
        "weapon_current",
        "wood_taken",
        "ash_defeated",
        "hp",
        "spawn_x",
        "spawn_y"
    ];

    for (
        var i = 0;
        i < array_length(_required_fields);
        i++
    )
    {
        if (!variable_struct_exists(
            global.arc_snapshot,
            _required_fields[i]
        ))
        {
            return false;
        }
    }

    // Check checkpoint room

    var cp = arc_get_checkpoint();

    if (cp == undefined)
    {
        return false;
    }

    if (global.arc_snapshot.target_room != cp.target_room)
    {
        return false;
    }

    return true;
}

// ========================================
// RESTORE ARC CHECKPOINT
// ECHOES OF THE TICKING MIND
// ========================================

function arc_restore_checkpoint(_skip = true)
{
    // ====================================
    // 1. VALIDATE CURRENT ARC
    // ====================================

    var cp = arc_get_checkpoint();

    if (cp == undefined)
    {
        return noone;
    }


    // ====================================
    // 2. VALIDATE CHECKPOINT SNAPSHOT
    // ====================================

    if (!arc_checkpoint_is_valid(cp.arc_id))
    {
        return noone;
    }

    var _snapshot = global.arc_snapshot;


    // ====================================
    // 3. RESTORE INVENTORY
    // ====================================

    global.has_key = _snapshot.has_key;

    global.has_wood_weapon =
        _snapshot.has_wood_weapon;

    global.has_linggis =
        _snapshot.has_linggis;

    global.has_kapak =
        _snapshot.has_kapak;

    global.wood_taken =
        _snapshot.wood_taken;

    global.ash_defeated =
        _snapshot.ash_defeated;


    // ====================================
    // 4. RESTORE EQUIPPED WEAPON
    // ====================================

    global.weapon_current =
        _snapshot.weapon_current;

    if (global.weapon_current != 0)
    {
        if (!weapon_owned(global.weapon_current))
        {
            global.weapon_current = 0;
        }
    }


    // ====================================
    // 5. RESTORE PLAYER SPAWN
    // ====================================

    global.target_x = _snapshot.spawn_x;
    global.target_y = _snapshot.spawn_y;


    // ====================================
    // 6. RESET CURRENT ARC STATE
    // ====================================

    switch (cp.arc_id)
    {

        // ================================
        // ARC 1 - THE ASH
        // ================================

        case 1:

            // General dialogue

            global.dialog_intro_done = false;
            global.dialog_arc1_done = false;

            global.dialog_gate_terkunci_done =
                false;

            global.dialog_nada_done = false;
            global.dialog_ash_done = false;

            global.dialog_ash_respawn_done =
                false;


            // Tutorial

            global.tut_walk_done = false;
            global.tut_run_done = false;
            global.tut_attack_done = false;


            // The Ash encounter

            global.ash_encounter_seen = false;
            global.ash_respawn_ready = false;


            // Cutscene state

            global.ash_cutscene_done = false;
            global.ash_cs_return = false;

            global.ash_cs_x = 0;
            global.ash_cs_y = 0;

            break;


        // ================================
        // ARC 2 - GEOMETRY PUZZLES
        // ================================

        case 2:

            // Dialogue

            global.dialog_arc2_start_done =
                false;

            global.dialog_nada_2_done = false;

            global.dialog_ash_walk_2_done =
                false;

            global.dialog_gate_2_done = false;


            // Cutscene

            global.ash_walk_cs_done = false;


            // Geometry blocks

            global.block_kubus = false;
            global.block_lingkaran = false;
            global.block_segitiga = false;


            // Geometry lock

            global.lock_inserted = [
                false,
                false,
                false
            ];


            // Wooden box

            global.kotak_kayu_hancur = false;


            // Puzzle room progression

            global.puzzle2_unsealed = false;

            global.brankas_open = false;

            global.has_kunci_puzzle3 = false;


            // Teddy bear puzzle

            global.teddy_sprite =
                array_create(7, -1);

            global.teddy_frame =
                array_create(7, 0);

            global.cube_dropped = false;

            break;


        // ================================
        // ARC 3 - CLOCK PUZZLE
        // ================================

        case 3:

            // Dialogue

            global.dialog_arc3_start_done =
                false;

            global.dialog_gate_3_done = false;
            global.dialog_jam_3_done = false;


            // Clock progression

            global.gear_count = 0;

            break;


        // ================================
        // ARC 4 - TELEPORTING GATE
        // ================================

        case 4:

            // Dialogue

            global.dialog_arc4_start_done =
                false;

            global.dialog_gate_4_done = false;

            global.dialog_baskara_terkejut_4_done =
                false;


            // Gate progression

            global.gate4_open = false;
            global.gate4_progress = 0;

            global.gate4_slot = -1;


            // Global teleport timer

            global.tp_timer = 0;
            global.tp_stop = false;


            // The Ash spawner

            global.ash4_spawn_stop = false;
            global.ash4_run_seen = false;


            // ARC 4 cutscene

            global.cutscene_arc4_ash_done =
                false;

            global.arc4_cs_return = false;

            global.arc4_return_x = 0;
            global.arc4_return_y = 0;


            // Legacy shared cutscene state

            global.ash_cutscene_done = false;
            global.ash_cs_return = false;

            global.ash_cs_x = 0;
            global.ash_cs_y = 0;

            break;


        // ================================
        // ARC 5 - THE GUILT
        // ================================

        case 5:

            // ----------------------------
            // Death restart
            // ----------------------------

            if (_skip)
            {
                // Skip completed introduction

                global.cutscene_arc5_guilt_done =
                    true;

                global.dialog_baskara_kebingungan_5_done =
                    true;

                global.dialog_power_5_done =
                    true;

                global.fog_cleared = true;

                global.guilt_fight_started =
                    true;
            }

            // ----------------------------
            // Manual restart
            // ----------------------------

            else
            {
                // Replay ARC introduction

                global.cutscene_arc5_guilt_done =
                    false;

                global.dialog_baskara_kebingungan_5_done =
                    false;

                global.dialog_power_5_done =
                    false;

                global.fog_cleared = false;

                global.guilt_fight_started =
                    false;
            }


            // ----------------------------
            // Common boss state
            // ----------------------------

            global.guilt_shield_active = false;
            global.guilt_phase2_ready = false;

            global.guilt_defeated_hit = false;
            global.guilt_death_start = false;

            global.guilt_defeated = false;


            // Ending dialogue and cutscene

            global.dialog_terakhir_5_done =
                false;

            global.cutscene_arc5_end_done =
                false;


            // Cutscene return coordinates

            global.arc5_return_x = 0;
            global.arc5_return_y = 0;


            // Restore original ARC 5 spawn

            global.arc5_spawn_x =
                _snapshot.spawn_x;

            global.arc5_spawn_y =
                _snapshot.spawn_y;

            break;
    }


    // ====================================
    // 7. RESET PLAYER HEALTH
    // ====================================

    global.hp = 100;
    global.hit_count = 0;


    // ====================================
    // 8. RESET GAMEPLAY LOCKS
    // ====================================

    global.game_paused = false;

    global.pause_menu_active = false;

    global.item_popup_active = false;

    global.shake_lock = false;

    global.skip_cutscene = false;


    // ====================================
    // 9. RETURN CHECKPOINT ROOM
    // ====================================

    return cp.target_room;
}


// ========================================
// RESTART ARC TO GAMEPLAY
// ========================================

function arc_restart_to_gameplay(_skip = false)
{

    // ====================================
    // ARC 6 NARRATIVE RESTART
    // ====================================

    if (room == ARC_6) {

        global.dialogue_active = false;
        global.game_paused = false;
        global.pause_menu_active = false;
        global.item_popup_active = false;
        global.shake_lock = false;

        global.arc_saved_for = noone;
        global.arc_snapshot = undefined;

        global.target_x = 0;
        global.target_y = 0;
        global.skip_cutscene = false;

        audio_stop_all();

        room_restart();

        return true;
    }

    // ====================================
    // 1. RESTORE CHECKPOINT
    // ====================================

    var _target = arc_restore_checkpoint(_skip);


    // ====================================
    // 2. RESET GAMEPLAY LOCKS
    // ====================================

    global.game_paused = false;
    global.pause_menu_active = false;
    global.item_popup_active = false;
    global.shake_lock = false;


    // ====================================
    // 3. RESET PLAYER HEALTH
    // ====================================

    global.hp = 100;
    global.hit_count = 0;


    // ====================================
    // 4. STOP PREVIOUS ROOM AUDIO
    // ====================================

    audio_stop_all();


    // ====================================
    // 5. RELOAD CHECKPOINT ROOM
    // ====================================

    if (_target != noone)
    {
        room_goto(_target);

        return true;
    }


    // ====================================
    // 6. INVALID CHECKPOINT FALLBACK
    // ====================================

    global.target_x = 0;
    global.target_y = 0;

    global.arc_saved_for = noone;
    global.arc_snapshot = undefined;

    global.skip_cutscene = false;

    show_debug_message(
        "[CHECKPOINT] Invalid snapshot. Restarting current room."
    );

    room_restart();

    return false;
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
	global.pause_menu_active = false;
    global.item_popup_active = false;
    global.shake_lock = false;

    // ====================================
    // GENERAL DIALOGUE
    // ====================================

	global.dialogue_active = false;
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
	
	// Dialog dan lampu
	global.dialog_flashback_3_done = false;
	global.lampu_utama_rusak = false;
	global.bohlam_terpasang = false;
	global.lampu_meja_nyala = false;
	global.bohlam_diambil = false;

	// Item dan laci
	global.laci_terbuka = false;
	global.has_gear_1 = false;
	global.has_gear_2 = false;
	global.gear_3_didapat = false;
	global.has_kunci_pintu_2 = false;
	global.has_kunci_pintu_3 = false;
	global.has_jam_saku = false;
	global.has_kaleng = false;

	// Puzzle bayangan di meja kerja
	global.pz_solved = false;
	global.pz_ver = 0;   // memaksa pz_init() membuat ulang posisi barang

	// Dapur (Pintu 2)
	global.kompor_menyala = false;
	global.resep_dipilih = -1;
	global.resep_benar = false;
	global.petunjuk_lihat = [false, false, false];
	global.bahan_ambil = array_create(6, false);
	global.makanan_jadi = false;
	global.piring_siap = false;
	global.piring_diletakkan = false;
	global.dialog_makan_3_done = false;
	global.suara_dapur_pending = false;
	global.makanan_habis = false;
	global.note_nada_dilihat = false;
	global.dialog_note_3_done = false;

	// Kamar Nada (Pintu 3)
	global.kotak_musik_dicoba = false;
	global.kotak_musik_diperbaiki = false;
	global.kotak_musik_visual_rusak = false;
	global.dialog_kotak_rusak_done = false;
	global.komponen_ambil = [false, false, false];
	global.komponen_terpasang = -1;
	global.petunjuk_musik_lihat = [false, false, false];
	global.tombol_musik_muncul = false;
	global.melodi_selesai = false;
	global.dialog_suara_nada_done = false;
	global.kompartemen_musik_terbuka = false;

	// Jam dan gear
	global.gear_ambil = [false, false, false];
	global.gear_terpasang = [false, false, false];
	global.jam_berputar = false;
	global.jam_berdetak = false;
	global.jam_jam = 12;
	global.jam_menit = 0;
	global.dialog_jam_done = false;
	global.teralis_3_terbuka = false;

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
