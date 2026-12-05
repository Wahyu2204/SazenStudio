// =====================================
// INTERAKSI BALOK KAYU - CONTROL SETTINGS
// =====================================

// Cari posisi player terdekat dari bangku ini
var player = instance_nearest(x, y, obj_player);

// Tombol interaksi mengikuti Settings
var interaction_key = global.control_keys[5];

// Pastikan player berada dekat dengan bangku
if (
    global.ash_encounter_seen
    && !global.game_paused
    && !global.has_wood_weapon
    && !wood_taken
    && player != noone
    && point_distance(x, y, player.x, player.y) <= 200
    && keyboard_check_pressed(interaction_key)
) {

    // =====================================
    // TANDAI SENJATA SUDAH DIAMBIL
    // =====================================

    global.has_wood_weapon = true;
    global.wood_taken = true;
    wood_taken = true;
	
	// Unlock Collections - Balok Kayu
	collection_unlock(0);

    // =====================================
    // PERIKSA ARAH HADAP BASKARA
    // =====================================

    var facing_left = (
        player.sprite_index == walk_baskara_left
        || player.sprite_index == run_baskara_left
        || player.sprite_index == idle_baskara_left
        || player.sprite_index == attack_baskara_left
        || player.sprite_index == attack_2_baskara_left
        || player.sprite_index == idle_baskara_weapon_left
        || player.sprite_index == walk_baskara_weapon_left
        || player.sprite_index == run_baskara_weapon_left
    );

    // =====================================
    // UBAH SPRITE BASKARA
    // =====================================

    if (facing_left) {
        player.sprite_index = idle_baskara_weapon_left;
    } else {
        player.sprite_index = idle_baskara_weapon_right;
    }

    player.image_index = 0;
    player.image_speed = 0.5;
    player.is_attacking = false;

    // =====================================
    // HENTIKAN SUARA LANGKAH KAKI
    // =====================================

    if (audio_is_playing(player.walk_sfx_id)) {
        audio_stop_sound(player.walk_sfx_id);
        player.walk_sfx_id = noone;
    }

    // =====================================
    // TAMPILKAN POPUP ITEM
    // =====================================

    if (!instance_exists(obj_balok_kayu_popup)) {
        instance_create_layer(
            0,
            0,
            "Instances",
            obj_balok_kayu_popup
        );
    }
}
