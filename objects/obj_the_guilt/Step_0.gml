if (global.game_paused) {
    image_speed = 0;
    exit;
}

if (state != "death") image_speed = 0.5;
image_alpha = min(image_alpha + fade_in_speed, 1);

// Selalu menghadap Baskara
if (instance_exists(obj_player) && state != "death") {
    facing_direction = (obj_player.x < x) ? "left" : "right";
}
var _l = (facing_direction == "left");

// Sprite sesuai state
switch (state) {
    case "wait":
        sprite_index = _l ? the_guilt_idle_left : the_guilt_idle_right; break;
    case "descend":
    case "kneel":
        sprite_index = _l ? the_guilt_kneeling_left : the_guilt_kneeling_right; break;
    case "hurt":
        sprite_index = _l ? the_guilt_hurt_left : the_guilt_hurt_right; break;
	case "final":
		sprite_index = _l ? the_guilt_idle_left : the_guilt_idle_right; break;
	case "death":
	    sprite_index = _l ? the_guilt_death_left : the_guilt_death_right; break;
   default:   // rise, float, rise2
	    if (phase == 3)      sprite_index = _l ? the_guilt_combination_left : the_guilt_combination_right;
	    else if (phase == 2) sprite_index = _l ? the_guilt_ground_spike_left : the_guilt_ground_spike_right;
	    else                 sprite_index = _l ? the_guilt_fireball_left : the_guilt_fireball_right;
    break;
}

switch (state) {

    case "wait":
        if (global.guilt_fight_started) {
            state = "rise";
            global.guilt_shield_active = true;
        }
        break;

    case "rise":
        var _target = ground_y - float_height;
        y = lerp(y, _target, rise_speed);
        shield_alpha = min(shield_alpha + 0.02, 1);
        if (abs(y - _target) < 2) {
            y = _target;
            state = "float";
            float_timer = float_duration;
            attack_timer = room_speed * 2;
        }
        break;

    case "float":
        float_t += 0.05;
        y = (ground_y - float_height) + sin(float_t) * 8;
		
		if (phase == 1) {
		    // Serangan Fireball Rain
	        if (attack_timer > 0) {
	            attack_timer--;
	        } else {
	            var _p = patterns[irandom(array_length(patterns) - 1)];
	            var _last_delay = 0;
	            for (var i = 0; i < array_length(_p); i++) {
	                instance_create_layer(0, 0, "Instances", obj_mark_fireball, {
	                    off_x : _p[i][0],
	                    delay : _p[i][1]
	                });
	                _last_delay = max(_last_delay, _p[i][1]);
	            }
	            attack_timer = _last_delay + 60 + room_speed * irandom_range(2, 3);
	        }
		} else if (phase == 2) {
		    if (attack_timer > 0) {
		        attack_timer--;
		    } else {
		        var _p = patterns[irandom(array_length(patterns) - 1)];
		        var _last_delay = 0;
		        for (var i = 0; i < array_length(_p); i++) {
		            instance_create_layer(0, 0, "Instances", obj_mark_ground_spike, {
		                off_x : _p[i][0],
		                delay : _p[i][1]
		            });
		            _last_delay = max(_last_delay, _p[i][1]);
		        }
		        attack_timer = _last_delay + 60 + room_speed * irandom_range(2, 3);
		    }
		} else if (phase == 3) {
		    if (attack_timer > 0) {
		        attack_timer--;
		    } else {
		        var _p = patterns_combo[irandom(array_length(patterns_combo) - 1)];
		        var _last_delay = 0;
		        for (var i = 0; i < array_length(_p); i++) {
		            var _obj = (_p[i][2] == 0) ? obj_mark_fireball : obj_mark_ground_spike;
		            instance_create_layer(0, 0, "Instances", _obj, {
		                off_x : _p[i][0],
		                delay : _p[i][1]
		            });
		            _last_delay = max(_last_delay, _p[i][1]);
		        }
		        attack_timer = _last_delay + 60 + room_speed * irandom_range(2, 3);
		    }
		}

        // 20 detik habis -> kelelahan
        float_timer--;
        if (float_timer <= 0) {
            state = "descend";
            global.guilt_shield_active = false;
        }
        break;

    case "descend":
        y = lerp(y, ground_y, descend_speed);
        if (abs(y - ground_y) < 2) {
		    y = ground_y;
		    state = "kneel";
		    can_be_hit = true;
		    kneel_timer = kneel_duration;
		}
        break;

    case "kneel":
	    can_be_hit = true;
	    kneel_timer--;
	    if (kneel_timer <= 0) {
	        // Pemain tidak menyelesaikan 5 hit -> progres hangus
	        hits_taken = 0;               // <-- baris baru
	        can_be_hit = false;
	        state = "rise2";
	        global.guilt_shield_active = true;
	    }
		break;

    case "hurt":
    hurt_timer--;
	    if (hurt_timer <= 0) {
	        if (hits_taken >= hits_needed) {
	            hits_taken = 0;
	            if (phase >= 3) {
	                // Pukulan terakhir: pertarungan selesai
	                state = "final";
	                can_be_hit = false;
	                final_stage = true;
	                final_timer = room_speed * 2;
	                global.guilt_shield_active = false;
	                global.guilt_defeated_hit = true;
	            } else {
	                phase++;
	                state = "rise2";
	                global.guilt_shield_active = true;
	            }
	        } else {
	            // Belum 5 hit: kembali kneeling, timer di-reset
	            state = "kneel";
	            can_be_hit = true;
	            kneel_timer = kneel_duration;
	        }
	    }
	    break;

    case "rise2":
	    var _t2 = ground_y - float_height;
	    y = lerp(y, _t2, rise_speed);
	    if (abs(y - _t2) < 2) {
	        y = _t2;
	        state = "float";
	        float_timer = (phase == 3) ? phase3_float_duration : float_duration;
	        attack_timer = room_speed * 2;
	    }
	    break;
	
	case "final":
	    if (final_timer > 0) final_timer--;
	    // Dialog terakhir selesai -> mati
	    if (global.guilt_death_start) {
	        state = "death";
	        image_index = 0;
	        image_speed = 1;	
	        death_done = false;
	        death_wait = 0;
			
			audio_play_sound(snd_the_guilt_kalah, 1, false);
	    }
	    break;
	
	case "death":
	    if (!death_done) {
	        image_speed = 1;
	        // Tahan di frame terakhir
	        if (image_index >= image_number - 1) {
	            image_index = image_number - 1;
	            image_speed = 0;
	            death_done = true;
	        }
	    } else {
	        death_wait++;
	        if (death_wait > room_speed * 1.5) {      // jeda singkat di pose terakhir
	            global.guilt_defeated = true;
	            room_goto(ARC_5_Cutscene_The_Guilt_Menghilang);  // GANTI dengan room cutscene akhir
	        }
	    }
	    break;
}

shield_t += 0.08;