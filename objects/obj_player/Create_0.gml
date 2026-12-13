
// =====================================
// INISIALISASI GLOBAL
// Hanya dijalankan jika variabel belum ada
// =====================================

if (!variable_global_exists("control_keys")) {
    settings_init();
}

if (!variable_global_exists("game_paused"))
    global.game_paused = false;


// ========================================
// MANUAL PAUSE MENU STATE
// ========================================

if (!variable_global_exists("pause_menu_active")) {

    global.pause_menu_active = false;
}


if (!variable_global_exists("has_key"))
    global.has_key = false;

if (!variable_global_exists("target_x"))
    global.target_x = 0;

if (!variable_global_exists("target_y"))
    global.target_y = 0;

if (!variable_global_exists("dialog_intro_done"))
    global.dialog_intro_done = false;

if (!variable_global_exists("ash_defeated"))
    global.ash_defeated = false;

if (!variable_global_exists("ash_encounter_seen"))
    global.ash_encounter_seen = false;

if (!variable_global_exists("has_wood_weapon"))
    global.has_wood_weapon = false;

if (!variable_global_exists("wood_taken"))
    global.wood_taken = false;

if (!variable_global_exists("item_popup_active"))
    global.item_popup_active = false;

if (!variable_global_exists("hp"))
    global.hp = 100;

if (!variable_global_exists("dialog_gate_terkunci_done")) {
    global.dialog_gate_terkunci_done = false;
}

if (!variable_global_exists("ash_respawn_ready"))
    global.ash_respawn_ready = false;

if (!variable_global_exists("dialog_ash_respawn_done"))
    global.dialog_ash_respawn_done = false;

if (!variable_global_exists("ash_walk_cs_done")) global.ash_walk_cs_done = false;

if (!variable_global_exists("dialog_arc2_start_done"))
    global.dialog_arc2_start_done = false;

if (!variable_global_exists("dialog_nada_2_done"))
    global.dialog_nada_2_done = false;

if (!variable_global_exists("dialog_ash_walk_2_done"))
    global.dialog_ash_walk_2_done = false;

if (!variable_global_exists("ash_cutscene_done"))
    global.ash_cutscene_done = false;

if (!variable_global_exists("ash_cs_return"))
    global.ash_cs_return = false;

if (!variable_global_exists("ash_cs_x")) global.ash_cs_x = 0;
if (!variable_global_exists("ash_cs_y")) global.ash_cs_y = 0;

if (!variable_global_exists("dialog_gate_2_done"))
    global.dialog_gate_2_done = false;

if (!variable_global_exists("block_kubus"))     global.block_kubus = false;
if (!variable_global_exists("block_lingkaran")) global.block_lingkaran = false;
if (!variable_global_exists("block_segitiga"))  global.block_segitiga = false;

// Status balok yang sudah DIMASUKKAN: [kubus, lingkaran, segitiga]
if (!variable_global_exists("lock_inserted"))
    global.lock_inserted = [false, false, false];

if (!variable_global_exists("has_linggis"))
    global.has_linggis = false;

if (!variable_global_exists("has_kapak"))
    global.has_kapak = false;

if (!variable_global_exists("kotak_kayu_hancur"))
    global.kotak_kayu_hancur = false;

if (!variable_global_exists("puzzle2_unsealed"))
    global.puzzle2_unsealed = false;

if (!variable_global_exists("brankas_open"))
    global.brankas_open = false;

if (!variable_global_exists("has_kunci_puzzle3"))
    global.has_kunci_puzzle3 = false;

if (!variable_global_exists("teddy_sprite"))
    global.teddy_sprite = array_create(7, -1);

if (!variable_global_exists("teddy_frame"))
    global.teddy_frame = array_create(7, 0);

if (!variable_global_exists("cube_dropped"))
    global.cube_dropped = false;

if (!variable_global_exists("fog_cleared"))
    global.fog_cleared = false;

if (!variable_global_exists("dialog_baskara_kebingungan_5_done"))
    global.dialog_baskara_kebingungan_5_done = false;

if (!variable_global_exists("cutscene_arc5_guilt_done"))
    global.cutscene_arc5_guilt_done = false;

if (!variable_global_exists("arc5_return_x")) global.arc5_return_x = 0;
if (!variable_global_exists("arc5_return_y")) global.arc5_return_y = 0;

if (!variable_global_exists("guilt_defeated"))
    global.guilt_defeated = false;

if (!variable_global_exists("dialog_power_5_done"))
    global.dialog_power_5_done = false;

if (!variable_global_exists("guilt_fight_started"))
    global.guilt_fight_started = false;

if (!variable_global_exists("shake_lock")) global.shake_lock = false;

if (!variable_global_exists("guilt_phase2_ready")) global.guilt_phase2_ready = false;

if (!variable_global_exists("guilt_death_start")) global.guilt_death_start = false;

if (!variable_global_exists("guilt_defeated_hit")) global.guilt_defeated_hit = false;

if (!variable_global_exists("dialog_terakhir_5_done")) global.dialog_terakhir_5_done = false;

if (!variable_global_exists("guilt_defeated")) global.guilt_defeated = false;

if (!variable_global_exists("cutscene_arc5_end_done")) global.cutscene_arc5_end_done = false;

if (!variable_global_exists("weapon_current")) global.weapon_current = 0;


// =====================================
// ARC 4
// =====================================

if (!variable_global_exists("dialog_arc4_start_done"))
    global.dialog_arc4_start_done = false;

if (!variable_global_exists("gate4_open"))
    global.gate4_open = false;

if (!variable_global_exists("gate4_progress")) global.gate4_progress = 0;

if (!variable_global_exists("dialog_gate_4_done"))
    global.dialog_gate_4_done = false;

if (!variable_global_exists("cutscene_arc4_ash_done")) global.cutscene_arc4_ash_done = false;

if (!variable_global_exists("arc4_return_x")) global.arc4_return_x = 0;
if (!variable_global_exists("arc4_return_y")) global.arc4_return_y = 0;
if (!variable_global_exists("arc4_cs_return")) global.arc4_cs_return = false;

if (!variable_global_exists("dialog_baskara_terkejut_4_done")) global.dialog_baskara_terkejut_4_done = false;

if (!variable_global_exists("tp_timer")) global.tp_timer = 0;
if (!variable_global_exists("tp_stop")) global.tp_stop = false;
if (!variable_global_exists("gate4_slot")) global.gate4_slot = -1;
if (!variable_global_exists("ash4_spawn_stop")) global.ash4_spawn_stop = false;

if (!variable_global_exists("ash4_run_seen")) global.ash4_run_seen = false;


// =====================================
// ARC 3
// =====================================

if (!variable_global_exists("dialog_arc3_start_done")) global.dialog_arc3_start_done = false;
if (!variable_global_exists("dialog_gate_3_done")) global.dialog_gate_3_done = false;
if (!variable_global_exists("dialog_jam_3_done")) global.dialog_jam_3_done = false;
if (!variable_global_exists("gear_count")) global.gear_count = 0;


// =====================================
// VARIABEL LOKAL PLAYER
// =====================================

// Waktu Baskara jeda kena damage
damage_cooldown = 0;

heal_delay = room_speed * 5;      // detik aman sebelum mulai healing
heal_interval = room_speed * 2;   // tiap berapa detik pulih 1 hit

safe_timer = 0;
heal_timer = 0;

is_attacking = false;
facing_direction = "right";


// Kombo serangan
combo_step = 1;
combo_timer = 0;


// Efek Baskara terkena hit
is_hurt = false;
hurt_facing_left = false;


// Audio jalan/lari
walk_sfx_id = noone;


// Animasi cahaya merah HP
hp_glow_alpha = 0;
hp_glow_direction = 1;


// Sprite awal mengikuti kepemilikan senjata
sprite_index = weapon_sprite(
    global.weapon_current,
    "idle",
    false
);

image_index = 0;
image_speed = 0.5;

input_lock = 0;


// =====================================
// CUTSCENE NAIK TANGGA
// =====================================

is_climbing = false;
climb_finished = false;

climb_start_y = 640;
climb_start_scale_x = 1;
climb_start_scale_y = 1;

climb_target_x = 842;
climb_target_y = 288;

climb_move_speed = 2;


// =====================================
// SISTEM HIT COUNT BASKARA
// =====================================

if (!variable_global_exists("hit_count")) global.hit_count = 0;
if (!variable_global_exists("max_hit_count")) global.max_hit_count = 10;


// =====================================
// FADE TO BLACK
// =====================================

fade_to_black = false;
fade_alpha = 0;
fade_speed = 0.025;


// =====================================
// KNOCKBACK
// =====================================

is_knockback = false;

knockback_speed = 4;
knockback_distance = 8;
knockback_direction = 0;
knockback_remaining = 0;


// =====================================
// SISTEM MATI & RESPAWN ARC
// =====================================

if (!variable_global_exists("respawn_room")) global.respawn_room = noone;
if (!variable_global_exists("respawn_x")) global.respawn_x = 0;
if (!variable_global_exists("respawn_y")) global.respawn_y = 0;
if (!variable_global_exists("skip_cutscene")) global.skip_cutscene = false;

is_dead = false;

death_facing_left = false;
death_anim_done = false;

death_wait = 0;
death_timer = 0;

death_fade_speed = 0.015;

death_black_timer = 0;
death_black_hold = 60; // lama layar hitam ditahan (frame). 60 = 1 detik


// =====================================
// DEATH FUNCTION
// Dipanggil saat hit count mencapai batas
// =====================================

die = function() {

    if (is_dead) return;

    death_facing_left = (facing_direction == "left");

    is_dead = true;
    is_hurt = false;
    is_knockback = false;
    is_attacking = false;


    // Hentikan suara jalan
    if (audio_is_playing(walk_sfx_id)) {

        audio_stop_sound(walk_sfx_id);

        walk_sfx_id = noone;
    }


    // Kunci gameplay
    // The Ash dkk ikut berhenti kalau cek game_paused
    global.game_paused = true;


    sprite_index = death_facing_left
        ? death_baskara_left
        : death_baskara_right;

    image_index = 0;
    image_speed = 1;
};


// =====================================
// TAKE HIT FUNCTION
// Dipanggil Ash atau musuh lain
//
// _amount   = jumlah hit yang ditambahkan
// _source_x = posisi x penyerang
// =====================================

take_hit = function(_amount, _source_x) {

    if (is_dead) return;

    if (global.game_paused || damage_cooldown > 0) return;


    global.hit_count = min(
        global.hit_count + _amount,
        global.max_hit_count
    );


    damage_cooldown = 60;

    safe_timer = 0;
    heal_timer = 0;


    var hit_sfx = audio_play_sound(
        snd_kena_pukul,
        1,
        false
    );

    audio_sound_pitch(
        hit_sfx,
        random_range(0.9, 1.1)
    );


    // Hit count penuh = mati
    if (global.hit_count >= global.max_hit_count) {

        die();

        return;
    }


    // Knockback menjauhi penyerang
    is_knockback = true;

    knockback_remaining = knockback_distance;

    knockback_direction =
        (_source_x > x) ? -4 : 4;


    // Simpan arah hadap sebelum ganti sprite
    hurt_facing_left = (facing_direction == "left");

    is_hurt = true;

    image_index = 0;
    image_speed = 1;

    is_attacking = false;
};


// =====================================
// ARC 1 CUTSCENE RETURN
// =====================================

if (global.ash_cs_return) {

    x = global.ash_cs_x;
    y = global.ash_cs_y;

    global.ash_cs_return = false;
}


// =====================================
// ARC 4 CUTSCENE RETURN
// =====================================

if (global.arc4_cs_return && room == ARC_4) {

    x = global.arc4_return_x;
    y = global.arc4_return_y;

    global.arc4_cs_return = false;
}


// =====================================
// RESTORE GAMEPLAY LOCK
// Setelah mati lalu respawn
// =====================================

if (!is_dead) {

    global.game_paused = false;
    global.shake_lock = false;
}
