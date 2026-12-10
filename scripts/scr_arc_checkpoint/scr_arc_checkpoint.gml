// Daftar checkpoint tiap ARC.
// Tentukan ARC dari awalan nama room tempat Baskara mati.
function arc_get_checkpoint() {
    var n = room_get_name(room);

    if (string_pos("ARC_1", n) == 1) return { target_room: ARC_1 };
    if (string_pos("ARC_2", n) == 1) return { target_room: ARC_2 };
    if (string_pos("ARC_4", n) == 1) return { target_room: ARC_4 };   // ganti dengan room gameplay pertama Arc 4
    if (string_pos("ARC_5", n) == 1) return { target_room: ARC_5 };

    return undefined;
}

// Simpan kondisi item/progress saat Baskara masuk room awal ARC
function arc_save_checkpoint(_x, _y) {
    global.arc_snapshot = {
        has_key:         global.has_key,
        has_wood_weapon: global.has_wood_weapon,
        has_linggis:     global.has_linggis,
        has_kapak:       global.has_kapak,
        wood_taken:      global.wood_taken,
        ash_defeated:    global.ash_defeated,
        hp:              global.hp,
        spawn_x:         _x,
        spawn_y:         _y
    };
}

// Dipanggil saat mati. Mengembalikan room tujuan respawn (atau noone).
function arc_restore_checkpoint(_skip = true) {
    var cp = arc_get_checkpoint();
    if (cp == undefined) return noone;

    if (variable_global_exists("arc_snapshot") && is_struct(global.arc_snapshot)) {
        global.has_key         = global.arc_snapshot.has_key;
        global.has_wood_weapon = global.arc_snapshot.has_wood_weapon;
        global.wood_taken      = global.arc_snapshot.wood_taken;
		global.has_linggis = global.arc_snapshot.has_linggis;
		global.has_kapak   = global.arc_snapshot.has_kapak;
        global.ash_defeated    = global.arc_snapshot.ash_defeated;
        global.hp              = global.arc_snapshot.hp;

        // Posisi spawn = posisi awal asli saat masuk room
        global.target_x = global.arc_snapshot.spawn_x;
        global.target_y = global.arc_snapshot.spawn_y;
    }

    // Dialog & encounter diulang dari awal ARC
    global.dialog_intro_done         = false;
    global.ash_encounter_seen        = false;
    global.dialog_gate_terkunci_done = false;
    global.dialog_nada_done          = false;
	global.dialog_nada_2_done		 = false;
    global.dialog_ash_done           = false;
	global.dialog_ash_respawn_done   = false;

    // Reset dialog pembuka sesuai ARC yang sedang dimainkan
    var n = room_get_name(room);

    if (string_pos("ARC_1", n) == 1) {
        global.dialog_arc1_done = false;
		global.tut_walk_done   = false;
		global.tut_run_done    = false;
		global.tut_attack_done = false;
    }
    // if (string_pos("ARC_2", n) == 1) {
    //     global.dialog_arc2_done = false;
    // }
	
	if (string_pos("ARC_4", n) == 1) {
		global.dialog_arc4_start_done = false;
        global.dialog_gate_4_done = false;
    }
	
	if (string_pos("ARC_5", n) == 1) {
	    if (_skip) {
	        // Mati: langsung bertarung Phase 1
	        global.cutscene_arc5_guilt_done = true;
	        global.dialog_baskara_kebingungan_5_done = true;
	        global.dialog_power_5_done = true;
	        global.fog_cleared = true;
	        global.guilt_fight_started = true;
			global.guilt_death_start = false;
			global.guilt_defeated_hit = false;
			global.dialog_terakhir_5_done = false;
			global.guilt_defeated = false;
	        global.target_x = global.arc5_spawn_x;
	        global.target_y = global.arc5_spawn_y;
	    } else {
	        // Restart manual: ulang dari awal
	        global.cutscene_arc5_guilt_done = false;
	        global.dialog_baskara_kebingungan_5_done = false;
	        global.dialog_power_5_done = false;
	        global.fog_cleared = false;
	        global.guilt_fight_started = false;
			global.guilt_death_start = false;
			global.guilt_defeated_hit = false;
			global.dialog_terakhir_5_done = false;
			global.guilt_defeated = false;
	        global.target_x = global.arc5_spawn_x;
	        global.target_y = global.arc5_spawn_y;
	    }
	    global.guilt_shield_active = false;
	    global.shake_lock = false;
	}

    global.hit_count = 0;
    global.game_paused = false;
    global.item_popup_active = false;

    return cp.target_room;
}

// Ulang ARC yang sedang dimainkan, langsung ke gameplay (tanpa cutscene)
function arc_restart_to_gameplay() {
    var target = arc_restore_checkpoint(false);

    if (target != noone) {
        room_goto(target);
    } else {
        room_restart(); // fallback kalau ARC belum punya checkpoint
    }
}

// Reset semua progres untuk permainan baru (dipanggil dari main menu)
function game_reset_all() {
    // Item & progres
    global.has_key                   = false;
    global.has_wood_weapon           = false;
    global.wood_taken                = false;
    global.ash_defeated              = false;
    global.ash_encounter_seen        = false;
    global.hp                        = 100;
	global.has_linggis = false;
	global.has_kapak = false;
	global.weapon_current = 0;

    // Dialog
    global.dialog_intro_done         = false;
    global.dialog_arc1_done          = false;
    global.dialog_nada_done          = false;
	global.dialog_nada_2_done		 = false;
	global.dialog_ash_respawn_done   = false;
    global.dialog_ash_done           = false;
    global.dialog_gate_terkunci_done = false;
	global.dialog_gate_4_done = false;

    // Tutorial
    global.tut_walk_done             = false;
    global.tut_run_done              = false;
    global.tut_attack_done           = false;

    // Status game
    global.hit_count                 = 0;
    global.game_paused               = false;
    global.item_popup_active         = false;
	
	// Arc 5
    global.cutscene_arc5_guilt_done          = false;
    global.dialog_baskara_kebingungan_5_done = false;
    global.dialog_power_5_done               = false;
    global.dialog_terakhir_5_done            = false;
    global.fog_cleared                       = false;
    global.guilt_fight_started               = false;
    global.guilt_shield_active               = false;
    global.guilt_defeated_hit                = false;
    global.guilt_death_start                 = false;
    global.guilt_defeated                    = false;
    global.cutscene_arc5_end_done            = false;
    global.shake_lock                        = false;

    // Checkpoint & spawn
    global.target_x                  = 0;
    global.target_y                  = 0;
    global.arc_saved_for             = noone;
    global.arc_snapshot              = undefined;
	
	global.gate4_open = false;
	global.gate4_progress = 0;
	global.tp_timer = 0;
	global.tp_stop = false;
	global.gate4_slot = -1;
	global.ash4_spawn_stop = false;
}