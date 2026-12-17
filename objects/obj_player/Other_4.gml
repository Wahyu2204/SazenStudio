// =====================================
// 1. ATUR POSISI SPAWN PLAYER
// =====================================

if (global.target_x != 0 && global.target_y != 0) {

    x = global.target_x;
    y = global.target_y;

    // Reset koordinat setelah digunakan
    global.target_x = 0;
    global.target_y = 0;
}


// =====================================
// 2. ATUR SPRITE BERDASARKAN SENJATA
// =====================================

sprite_index = weapon_sprite(global.weapon_current, "idle", facing_direction == "left");


// =====================================
// 3. RESET ANIMASI PLAYER
// =====================================

image_index = 0;
image_speed = 0.5;
is_attacking = false;

// =====================================
// 4. MULAI CUTSCENE NAIK TANGGA
// =====================================

if (room == ARC_1_Tangga || room == ARC_2_Tangga || room == ARC_3_Tangga || room == ARC_4_Tangga) {

	global.hit_count = 0;
    
	global.game_paused = true;

    x = 842;
    y = 640;

    image_xscale = 1;
    image_yscale = 1;

    climb_start_y = y;
    climb_start_scale_x = image_xscale;
    climb_start_scale_y = image_yscale;

    climb_target_x = 842;
    climb_target_y = 288;

    climb_move_speed = 2;

    is_climbing = true;
    climb_finished = false;
    is_attacking = false;

    sprite_index = climb_baskara;
    image_index = 0;
    image_speed = 1;
}

// =====================================
// 5. SIMPAN CHECKPOINT SAAT MASUK ROOM AWAL ARC
// =====================================

var cp = arc_get_checkpoint();

if (cp != undefined && room == cp.target_room) {
    arc_save_checkpoint(x, y);
}

// ========================================
// SAVE ARC PROGRESSION
// ========================================


// ========================================
// SAVE ARC PROGRESSION
// ========================================

if (room == ARC_1) save_arc_progress(1);

if (room == ARC_2) {

    save_arc_progress(2);

    // Unlock Nada after completing ARC 1

    ini_open("save.ini");

    ini_write_real(
        "CharacterArtwork",
        "nada",
        1
    );

    ini_close();
}

if (room == ARC_3) save_arc_progress(3);
if (room == ARC_4) save_arc_progress(4);
if (room == ARC_5) save_arc_progress(5);

// ========================================
// INITIAL ARC 5 SPAWN
// ========================================

if (room == ARC_5)
{
    if (!variable_global_exists("arc5_spawn_x"))
    {
        global.arc5_spawn_x = 0;
        global.arc5_spawn_y = 0;
    }

    if (global.arc5_spawn_x == 0 &&
        global.arc5_spawn_y == 0)
    {
        global.arc5_spawn_x = x;
        global.arc5_spawn_y = y;
    }
}