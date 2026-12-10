if (!global.game_paused) {
    image_speed = 1;

    // --- 1. JIKA SUDAH MATI ---
    if (is_dead) {
        sprite_index = ash_sprite(arc, "death", facing_direction == "left");
        image_speed = 1;

        if (image_index >= image_number - 1) {
            image_speed = 0;
            instance_destroy();
        }
        exit;
    }

    // --- DIALOG ASH WALK: saat Ash walk pertama terlihat di layar ---
    if (ash_type == "walk" && arc == 2 && !sudah_terlihat) {
	    var _cam = view_camera[0];
	    var _cx = camera_get_view_x(_cam);
	    var _cw = camera_get_view_width(_cam);

	    // Seluruh badan harus berada di dalam layar
	    if (bbox_left > _cx + 20 && bbox_right < _cx + _cw - 20) {
	        sudah_terlihat = true;

	        if (!global.dialog_ash_walk_2_done && !instance_exists(obj_dialog_ash_walk_2)) {
	            instance_create_depth(0, 0, -300, obj_dialog_ash_walk_2);
	        }
	    }
	}
	
	// Ash run pertama terlihat: memicu dialog Baskara terkejut
	if (arc == 4 && ash_type == "run" && !sudah_terlihat) {
	    var _cam4 = view_camera[0];
	    var _cx4 = camera_get_view_x(_cam4);
	    var _cw4 = camera_get_view_width(_cam4);
	    if (bbox_right > _cx4 && bbox_left < _cx4 + _cw4) {
	        sudah_terlihat = true;
	        global.ash4_run_seen = true;
	    }
	}

    // --- DAMAGE KE BASKARA ---
    if (!is_hurt && instance_exists(obj_player)) {
        var _hit = collision_rectangle(
            bbox_left - attack_margin, bbox_top,
            bbox_right + attack_margin, bbox_bottom,
            obj_player, false, true
        );

        if (_hit != noone) {
            _hit.take_hit(damage_to_player, x);
        }
    }

    // --- 2. LOGIKA HURT ---
    if (is_hurt) {
        sprite_index = ash_sprite(arc, "hurt", facing_direction == "left");

        image_speed = 1;
        hurt_timer -= 1;

        if (hurt_timer <= 0) {
            is_hurt = false;
            image_index = 0;
        }
    }

    // --- 3. IDLE ATAU WALK ---
    else {

        if ((ash_type == "walk" || ash_type == "run") && instance_exists(obj_player)) {

            // Hadap dan jalan ke arah Baskara
            var _dir = sign(obj_player.x - x);
            if (_dir != 0) facing_direction = (_dir < 0) ? "left" : "right";

            // Berhenti tepat sebelum menempel di Baskara
            if (!place_meeting(x + _dir * walk_speed, y, obj_player)) {
                x += _dir * walk_speed;
            }

            sprite_index = ash_sprite(arc, ash_type, facing_direction == "left");
            image_speed = 1;
        }
        else {
            // Idle: diam di tempat
            sprite_index = ash_sprite(arc, "idle", facing_direction == "left");
            image_speed = 0.5;
        }
    }

    // --- 4. CEK HP DAN TRIGGER KEMATIAN ---
    if (hp_ash <= 0 && !is_dead) {
        is_dead = true;

        // Flag ini khusus Ash idle penghalang di Arc 1
        if (ash_type == "idle" && arc == 1) global.ash_defeated = true;

        sprite_index = (facing_direction == "left") ? death_the_ash_left : death_the_ash_right;
        image_index = 0;
        image_speed = 1;
    }

} else {
    image_speed = 0;
}