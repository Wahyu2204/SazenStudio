settings_init();

// =====================================
// BASKARA MATI -> ANIMASI -> FADE -> ULANG ARC
// =====================================

if (is_dead) {

    // Tahan di frame terakhir sebelum animasi sempat loop
    if (!death_anim_done) {

        death_timer++;

        var last_frame = image_index >= image_number - 1;
        var timeout = death_timer > 180; // pengaman: 3 detik

        if (last_frame || timeout) {
            image_index = image_number - 1;
            image_speed = 0;
            death_anim_done = true;
        }
    }
    else {

    death_wait++;

    // Jeda di pose terakhir sebelum fade
    if (death_wait > 30) {

        fade_alpha = min(fade_alpha + death_fade_speed, 1);

        // Layar sudah hitam penuh -> tahan dulu
        if (fade_alpha >= 1) {

            death_black_timer++;


			if (death_black_timer >= death_black_hold) {

			    arc_restart_to_gameplay(true);

			    exit;
			}

        }
    }
}

    exit;
}

// =====================================
// PROSES FADE TO BLACK
// =====================================

	if (fade_to_black) {
    fade_alpha = min(fade_alpha + fade_speed, 1);

    // Pindah room setelah layar sepenuhnya hitam
    if (fade_alpha >= 1) {
	    if (room == ARC_1_Tangga) {
	        room_goto(ARC_2_Cutscene);
	    }
	    else if (room == ARC_2_Tangga) {
	        room_goto(ARC_3_Cutscene);   // ganti ke ARC_3_Cutscene kalau room-nya sudah dibuat
	    }
		else if (room == ARC_3_Tangga) {
	        room_goto(ARC_4_Cutscene);   // ganti ke ARC_3_Cutscene kalau room-nya sudah dibuat
	    }
		else if (room == ARC_4_Tangga) {
			room_goto(ARC_5_Cutscene);   // GANTI dengan nama room cutscene Akibat
	    }
	}
}
	
 // =====================================
 // CUTSCENE NAIK TANGGA
 // =====================================

if (is_climbing) {

    // Kunci sprite selama cutscene
    sprite_index = climb_baskara;
    image_speed = 1;

    // Gerakkan Baskara lurus ke atas
    y = max(climb_target_y, y - climb_move_speed);

    // Hitung progres perjalanan (0 sampai 1)
    var progress = clamp(
        (climb_start_y - y) / (climb_start_y - climb_target_y),
        0,
        1
    );

    // Perkecil ukuran Baskara secara bertahap
    image_xscale = lerp(climb_start_scale_x, 0.5, progress);
    image_yscale = lerp(climb_start_scale_y, 0.6, progress);
	
	// Mainkan suara langkah selama naik tangga
	if (!audio_is_playing(walk_sfx_id)) {
	    walk_sfx_id = audio_play_sound(snd_walk, 1, true);
	}

	audio_sound_pitch(walk_sfx_id, 1.0);
	
	// Mulai fade ketika pendakian mencapai 80%
	var progress = clamp(
	    (climb_start_y - y) / (climb_start_y - climb_target_y),
	    0,
	    1
	);

	if (progress >= 0.8) {
	    fade_to_black = true;
	}

    // Jika sudah sampai tujuan
    if (y <= climb_target_y) {

	    x = climb_target_x;
	    y = climb_target_y;

	    image_xscale = 0.5;
	    image_yscale = 0.6;

	    is_climbing = false;
	    climb_finished = true;

	    // Hentikan suara langkah
	    if (audio_is_playing(walk_sfx_id)) {
	        audio_stop_sound(walk_sfx_id);
	        walk_sfx_id = noone;
	    }

	    // Ganti ke sprite idle
	    if (global.has_wood_weapon) {
	        sprite_index = idle_baskara_weapon_right;
	    } else {
	        sprite_index = idle_baskara_right;
	    }

	    image_index = 0;
	    image_speed = 0;

	    // Gameplay tetap terkunci
	    global.game_paused = true;
	}

    // Hentikan seluruh kode Step di bawah selama cutscene
    exit;
}	

// =====================================
// GAMEPLAY NORMAL
// Berjalan setelah cutscene selesai
// =====================================

else {

    if (!global.game_paused && !global.item_popup_active) {

        if (damage_cooldown > 0) {
            damage_cooldown--;
        }
		
		// Healing: pulih setelah beberapa detik tidak terkena serangan
		if (global.hit_count > 0) {
		    safe_timer++;
		    if (safe_timer >= heal_delay) {
		        heal_timer++;
		        if (heal_timer >= heal_interval) {
		            global.hit_count--;
		            heal_timer = 0;
		        }
		    }
		} else {
		    safe_timer = 0;
		    heal_timer = 0;
		}
		
		if (input_lock > 0) {
		    input_lock--;
		}
		
		// Semua senjata hancur setelah pukulan terakhir ke The Guilt
		if (global.guilt_defeated_hit) {
		    global.guilt_defeated_hit = false;
		    is_attacking = false;

		    global.has_wood_weapon = false;
		    global.has_linggis = false;
		    global.has_kapak = false;
		    global.weapon_current = 0;

		    sprite_index = weapon_sprite(0, "idle", spr_is_left(sprite_index));
		    // audio_play_sound(snd_senjata_hancur, 1, false);
		}
		
		// =====================================
		// KNOCKBACK BASKARA
		// =====================================

		if (is_knockback && knockback_remaining > 0) {

		    var push_amount = min(knockback_speed, knockback_remaining);

		    x += knockback_direction * push_amount;

		    knockback_remaining -= push_amount;

		    if (knockback_remaining <= 0) {
		        is_knockback = false;
		    }
		}
		
		if (is_hurt) {
			
		// GERAKAN KNOCKBACK HORIZONTAL
		if (is_knockback && knockback_remaining > 0) {

		    var push_amount = min(knockback_speed, knockback_remaining);

		    // Dorong Baskara menjauhi The Ash
		    x += knockback_direction * push_amount;

		    knockback_remaining -= push_amount;

		    if (knockback_remaining <= 0) {
		        is_knockback = false;
		    }
		}

        // Pilih sprite berdasarkan senjata dan arah hadap
        sprite_index = hurt_facing_left ? hurt_baskara_left : hurt_baskara_right;

        image_speed = 1;

        // Jika animasi hurt sudah selesai
        if (image_index >= image_number - 1) {

            is_hurt = false;

            // Kembali ke idle sesuai kondisi
            sprite_index = weapon_sprite(global.weapon_current, "idle", hurt_facing_left);

            image_index = 0;
            image_speed = 0.5;
        }

        // Hentikan proses gerakan dan serangan selama hurt
        exit;
    }

        // Kurangi timer kombo
        if (combo_timer > 0) {
            combo_timer -= 1;
        } else {
            combo_step = 1;
        }
		
		// Validasi senjata aktif (misalnya setelah respawn)
		if (!weapon_owned(global.weapon_current)) {
		    global.weapon_current = global.has_wood_weapon ? 1 : 0;
		}

		if (!is_attacking) {
		    for (var _i = 1; _i <= 3; _i++) {
		        if (keyboard_check_pressed(ord("0") + _i) && weapon_owned(_i) && global.weapon_current != _i) {
		            global.weapon_current = _i;
		            combo_step = 1;
		            sprite_index = weapon_sprite(_i, "idle", spr_is_left(sprite_index));
		            image_index = 0;
		        }
		    }
		}

        // =====================================
        // 1. INPUT SERANG
        // =====================================

        var _qte_busy = instance_exists(obj_gate_4) && obj_gate_4.qte_lock;

		var attack_input = mouse_check_button_pressed(mb_left)
		    || keyboard_check_pressed(global.control_keys[4]);

		if (attack_input && !is_attacking && global.weapon_current > 0 && input_lock <= 0 && !_qte_busy) {

		    is_attacking = true;

		    var _w = global.weapon_current;
		    var _st = weapon_stats(_w);
		    var is_facing_left = (facing_direction == "left");

		    var check_x = is_facing_left ? x - _st.range : x + _st.range;
		    var enemy_hit = instance_place(check_x, y, obj_the_ash);

		    // Pukul The Guilt (hanya kena saat kneeling)
		    if (instance_exists(obj_the_guilt)) {
		        var _g = obj_the_guilt;
		        if (_g.can_be_hit && instance_place(check_x, y, obj_the_guilt) != noone) {
		            _g.take_hit();
		        }
		    }

		    sprite_index = weapon_sprite(_w, (combo_step == 1) ? "atk1" : "atk2", is_facing_left);
		    image_index = 0;
		    image_speed = _st.spd;

		    var sfx = audio_play_sound(snd_attack, 1, false);
		    audio_sound_pitch(sfx, random_range(0.8, 1.2));

		    if (enemy_hit != noone) {
		        enemy_hit.hp_ash -= _st.dmg;
		        enemy_hit.is_hurt = true;
		        enemy_hit.hurt_timer = 30;

		        var _kb = (combo_step == 1) ? 35 : 50;
		        if (x < enemy_hit.x) enemy_hit.x += _kb;
		        else enemy_hit.x -= _kb;
		    }

		    if (combo_step == 1) { combo_step = 2; combo_timer = 60; }
		    else { combo_step = 1; combo_timer = 0; }
		}

        // =====================================
        // 2. JIKA SEDANG MENYERANG
        // =====================================

        if (is_attacking) {

            image_speed = weapon_stats(global.weapon_current).spd;

            // Akhiri serangan saat animasi selesai
            if (image_index >= image_number - 1) {
                is_attacking = false;
                image_speed = 0.5;
            }

        } else {

            // =====================================
            // 3. INPUT PERGERAKAN
            // =====================================
			
			// Membobol teralis: diam di tempat memakai sprite bobol
			var _gate = instance_exists(obj_gate_4) ? instance_nearest(x, y, obj_gate_4) : noone;
			if (_gate != noone && (_gate.qte_lock || _gate.is_breaking)) {
			    facing_direction = (_gate.x < x) ? "left" : "right";
			    var _fl = (facing_direction == "left");

			    if (_gate.qte_lock) {
			        sprite_index = weapon_sprite(global.weapon_current, "idle", _fl);   // QTE: idle
			        image_speed = 0.5;
			    } else {
			        sprite_index = _fl ? bobol_teralis_baskara_left : bobol_teralis_baskara_right;
			        image_speed = 1;
			    }

			    if (audio_is_playing(walk_sfx_id)) { audio_stop_sound(walk_sfx_id); walk_sfx_id = noone; }
			    exit;
			}

            var move_left = keyboard_check(ord("A")) || keyboard_check(vk_left);
			var move_right = keyboard_check(ord("D")) || keyboard_check(vk_right);

			var move_speed = 8;   // satu kecepatan saja (lari). Ubah kalau terlalu cepat
			var move_dir = move_right - move_left;

            if (move_dir != 0) {

                var target_speed = move_dir * move_speed;

                // Mainkan sound jalan / lari
                if (!audio_is_playing(walk_sfx_id)) {
                    walk_sfx_id = audio_play_sound(snd_walk, 1, true);
                }

                audio_sound_pitch(walk_sfx_id, 1.5);   // suara lari

                // The Guilt hanya solid saat turun, kneeling, dan hurt (bukan saat melayang)
				var _gs = instance_exists(obj_the_guilt)
				    && (obj_the_guilt.state == "descend"
				     || obj_the_guilt.state == "kneel"
				     || obj_the_guilt.state == "hurt");

				var _block = place_meeting(x + target_speed, y, obj_the_ash)
				    || (_gs && place_meeting(x + target_speed, y, obj_the_guilt));

				if (!_block) {
				    x += target_speed;
				} else {
				    while (!(place_meeting(x + move_dir, y, obj_the_ash)
				        || (_gs && place_meeting(x + move_dir, y, obj_the_guilt)))) {
				        x += move_dir;
				    }
				}

				// Tentukan sprite berjalan (sama untuk semua senjata)
				sprite_index = (move_dir > 0) ? run_baskara_right : run_baskara_left;
				
				facing_direction = (move_dir > 0) ? "right" : "left";

				image_speed = 1;

            } else {

                // Matikan sound jika berhenti
                if (audio_is_playing(walk_sfx_id)) {
                    audio_stop_sound(walk_sfx_id);
                    walk_sfx_id = noone;
                }

                // =====================================
                // IDLE BASKARA
                // =====================================

                var _fl = (facing_direction == "left");

				sprite_index = weapon_sprite(global.weapon_current, "idle", _fl);

				image_speed = 0.5;
            }
        }

    } else {

        // =====================================
        // MATIKAN SOUND JALAN / LARI
        // =====================================

        if (audio_is_playing(walk_sfx_id)) {
            audio_stop_sound(walk_sfx_id);
            walk_sfx_id = noone;
        }

        // Hentikan animasi
        image_speed = 0;

        // Paksa Baskara kembali ke idle saat popup aktif
        if (global.item_popup_active) {

            sprite_index = weapon_sprite(global.weapon_current, "idle", spr_is_left(sprite_index));

            image_index = 0;
        }
    }


	// =====================================
	// 4. MENU PAUSE
	// =====================================

	if (keyboard_check_pressed(vk_escape)) {

	    var _can_pause =
	        !global.pause_menu_active
	        && !global.game_paused
	        && !global.item_popup_active
	        && !global.shake_lock
	        && !is_dead
	        && !instance_exists(obj_pause_menu);

	    if (_can_pause) {

	        instance_create_layer(
	            0,
	            0,
	            layer,
	            obj_pause_menu
	        );

	        exit;
	    }
	}
	
	
}

if (!global.shake_lock) {
    var _cam = view_camera[0];
    var _vw = camera_get_view_width(_cam);
    var _vh = camera_get_view_height(_cam);
    var _cx = clamp(x - _vw / 2, 0, room_width - _vw);
    var _cy = clamp(y - _vh / 2, 0, room_height - _vh);
    camera_set_view_pos(_cam, _cx, _cy);
}