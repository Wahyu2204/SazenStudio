// Default: Arc 1 idle. Kalau diisi dari spawner, nilai itu yang dipakai
if (!variable_instance_exists(id, "ash_type")) ash_type = "idle";
if (!variable_instance_exists(id, "arc"))      arc = 1;

// Aturan khusus Arc 1 (idle yang menghalangi jalan)
if (room == ARC_1) {

    if (instance_number(obj_the_ash) > 1) {
        instance_destroy();
        exit;
    }

    if (global.ash_defeated) {

        if (global.ash_respawn_ready) {
            global.ash_defeated = false;
            global.ash_respawn_ready = false;

            // Dialog hanya di Arc 1, hanya sekali
            if (!global.dialog_ash_respawn_done) {
                instance_create_layer(0, 0, layer, obj_dialog_ash_muncul_lagi);
            }
        }
        else {
            instance_destroy();
            exit;
        }
    }
}

max_hp_ash = ash_get_max_hp(arc, ash_type);
hp_ash = max_hp_ash;

damage_to_player = ash_get_damage(ash_type);

attack_margin = 10;
walk_speed = (ash_type == "run") ? 4.5 : 1.5;
sudah_terlihat = false;

if (!variable_instance_exists(id, "facing_direction")) facing_direction = "left";

is_hurt = false;
hurt_timer = 0;
is_dead = false;

// Skala dan posisi kaki Ash walk (kode kamu yang sekarang, tidak berubah)
if ((ash_type == "walk" || arc == 4) && instance_exists(obj_player)) {
    var _spr = ash_sprite(arc, ash_type, true);
    var _ash_h = sprite_get_bbox_bottom(_spr) - sprite_get_bbox_top(_spr);

    // Acuan tetap: bbox idle Baskara dikali skala Baskara saat ini
    var _ps = abs(obj_player.image_yscale);
    var _pl_h = (sprite_get_bbox_bottom(idle_baskara_right) - sprite_get_bbox_top(idle_baskara_right)) * _ps;

    var _sc = (_pl_h * 1.1) / _ash_h;
    image_xscale = _sc;
    image_yscale = _sc;

    var _pl_feet = obj_player.y + (sprite_get_bbox_bottom(idle_baskara_right) - sprite_get_yoffset(idle_baskara_right)) * _ps;
    var _ash_feet = y + (sprite_get_bbox_bottom(_spr) - sprite_get_yoffset(_spr)) * image_yscale;
    y += _pl_feet - _ash_feet;
}

// Hitung ulang HP dan damage setelah Creation Code selesai
alarm[0] = 1;

depth = -50;   // Ash di depan pintu