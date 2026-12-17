// DEBUG: hapus setelah posisi pas
//if (keyboard_check_pressed(ord("P"))) {          // P = langsung bobol 100%
//    progress = 100;
//    global.dialog_baskara_terkejut_4_done = true;
//}
//if (keyboard_check_pressed(ord("O"))) {          // O = pindah ke slot berikutnya
//    global.gate4_slot = (global.gate4_slot + 1) mod 3;
//    x = slot_x[global.gate4_slot];
//}

var _tp_on = global.dialog_baskara_terkejut_4_done && !global.tp_stop
          && !gate_open && !global.game_paused;

if (fail_cd > 0) fail_cd--;

shake_x = 0;

if (final_anim) {
    shake_x = random_range(-3, 3);
    final_timer--;
    if (final_timer <= 0) {
        final_anim = false;
        shake_x = 0;
        gate_open = true;
        is_breaking = false;
        audio_play_sound(snd_segel_kayu_lepas, 1, false);
        msg = "Teralis berhasil dibobol.";
        msg_timer = room_speed * 2.5;
    }
    exit;   // decay, QTE, dan teleport tidak jalan lagi
}

if (fail_tp_timer > 0) {
    fail_tp_timer--;
    shake_x = random_range(-4, 4);

    if (fail_tp_timer <= 0) {
        shake_x = 0;
		audio_play_sound(snd_gate_sudah_teleport, 1, false);
        var _n = global.gate4_slot;
        while (_n == global.gate4_slot) _n = irandom(2);
        global.gate4_slot = _n;
        x = slot_x[_n];
        // global.tp_timer TIDAK direset, timer otomatis tetap berjalan
    }
}

if (_tp_on) {
    global.tp_timer++;

    // 2 detik sebelum teleport: teralis bergetar dan terdengar derit logam
    if (tp_interval - global.tp_timer <= tp_warn) {
        shake_x = random_range(-4, 4);
        if (!tp_warned) {
            tp_warned = true;
            // audio_play_sound(snd_logam_berderit, 1, false);   // GANTI nama suara
        }
    }

    // Waktunya teleport
    if (global.tp_timer >= tp_interval) {
        global.tp_timer = 0;
        tp_warned = false;
        shake_x = 0;

        // Hentikan pembobolan, jeda QTE kalau aktif
        is_breaking = false;
        qte_lock = false;
        if (qte_active) qte_paused = true;
		
		// Sound saat gate berpindah
		audio_play_sound(snd_gate_sudah_teleport, 1, false);

		// Pindah ke slot lain
		var _n = global.gate4_slot;
		while (_n == global.gate4_slot) _n = irandom(2);
		global.gate4_slot = _n;
		x = slot_x[_n];

        // Pindah ke slot lain
        var _n = global.gate4_slot;
        while (_n == global.gate4_slot) _n = irandom(2);
        global.gate4_slot = _n;
        x = slot_x[_n];
    }
}

if (msg_timer > 0) msg_timer--;

is_breaking = false;

if (instance_exists(obj_player) && !global.game_paused) {

    var _near = abs(obj_player.x - (x + gate_offset_x)) < interaction_range;

    // ===== Gerbang sudah terbuka =====
    if (gate_open) {
        if (_near && keyboard_check_pressed(ord("E"))) room_goto(ARC_4_Tangga);
    }
    // ===== Interaksi pertama: dialog =====
    else if (!global.dialog_gate_4_done) {
        if (_near && keyboard_check_pressed(ord("E"))) {
            var dialog = instance_find(obj_dialog_gate_terkunci_4, 0);
            if (dialog != noone && !dialog.already_triggered) {
                dialog.already_triggered = true;
                global.game_paused = true;
            }
        }
    }
	// ===== Setelah dialog pertama, tapi dialog terkejut belum selesai =====
	else if (!global.dialog_baskara_terkejut_4_done) {
	    // Belum bisa membobol (cutscene Ash dan dialog terkejut masih berjalan)
	    if (_near && keyboard_check_pressed(ord("E"))) {
	        msg = "Teralis ini terkunci rapat.";
	        msg_timer = room_speed * 2.5;
	    }
	}
    // ===== Pembobolan =====
	else {
	    var _hold = _near && keyboard_check(ord("E")) && global.has_linggis;

	    if (_near && keyboard_check_pressed(ord("E")) && !global.has_linggis) {
	        msg = "Teralis ini terkunci rapat. Aku butuh sesuatu untuk membobolnya.";
	        msg_timer = room_speed * 2.5;
	    }

	    if (fail_lock > 0) { fail_lock--; _hold = false; }
	    if (qte_flash_timer > 0) qte_flash_timer--;

	    var _decay = true;
	    qte_lock = false;

	    if (qte_active) {

		    if (qte_paused) {
		        // Dijeda: lanjut kalau pemain di dekat teralis dan menekan E lagi
		        if (_near && global.has_linggis && keyboard_check_pressed(ord("E"))) {
		            qte_paused = false;
					qte_ready = room_speed * 0.75;   // jeda persiapan
		        }
		    }
		    else {
		        // QTE berjalan, Baskara terkunci
		        qte_lock = _near;
		        _decay = false;
		        is_breaking = false;
				
				var _exit = keyboard_check_pressed(ord("E"))
		         || (instance_exists(obj_player) && obj_player.is_hurt);
				
				if (_exit) {
				    qte_paused = true;
				    qte_lock = false;
				}
				else if (qte_ready > 0) {
				    qte_ready--;
				}
				else {
				    qte_angles[qte_stage] = (qte_angles[qte_stage] + qte_speed[qte_stage]) mod 360;
			        qte_time_left--;

			        var _fail = false;

			        if (keyboard_check_pressed(vk_space)) {
				        var _diff = abs(angle_difference(qte_angles[qte_stage], qte_target[qte_stage]));
				        if (_diff <= qte_tol) {
				            qte_stage++;
				            if (qte_stage >= 3) {
				                progress = min(100, progress + 3);
				                qte_active = false;
				                qte_lock = false;
				                qte_timer = 0;
				                qte_next = room_speed * irandom_range(6, 8);
				                qte_flash = 1; qte_flash_timer = room_speed * 0.8;
				            }
				        } else {
				            _fail = true;
				        }
				    }

			        if (qte_active && qte_time_left <= 0) _fail = true;

			        if (_fail) {
					    qte_active = false;
					    qte_lock = false;
					    qte_paused = false;
					    qte_timer = 0;
					    qte_next = room_speed * irandom_range(6, 8);
					    qte_flash = -1; qte_flash_timer = room_speed * 0.8;
					    fail_lock = room_speed * 1.5;      // pembobolan langsung berhenti

					    // Teleport hanya kalau cooldown sudah selesai
					    if (fail_cd <= 0) {
					        fail_cd = fail_cd_time;        // mulai cooldown 8 detik
					        fail_tp_timer = fail_tp_delay; // getar dulu, lalu pindah
					        audio_play_sound(snd_gate_teleport, 1, false);
					    }
					    // Kalau cooldown masih aktif: hanya berhenti membobol, tanpa teleport
					}
				}
		        
		    }
		}
	    else if (_hold) {
	        _decay = false;
	        is_breaking = true;
	        progress = min(100, progress + break_rate / room_speed);
	        qte_timer++;                                   // timer QTE hanya jalan saat membobol
	        if (qte_timer >= qte_next) qte_start();
	    }

	    if (_decay) {
	        idle_timer++;
	        if (idle_timer >= decay_delay && progress > 0) {
	            decay_timer++;
	            if (decay_timer >= decay_interval) {
	                decay_timer = 0;
	                progress = max(0, progress - decay_amount);
	            }
	        }
	    } else {
	        idle_timer = 0;
	        decay_timer = 0;
	    }

	    global.gate4_progress = progress;

	    if (progress >= 100 && !final_anim) {
		    final_anim = true;
		    final_timer = final_duration;
		    is_breaking = true;             // sprite bobol dipakai untuk animasi terakhir
		    qte_active = false; qte_paused = false; qte_lock = false;
		    fail_tp_timer = 0;
		    global.tp_stop = true;
		    global.ash4_spawn_stop = true;
		    global.gate4_open = true;
		    global.gate4_slot = 0;
		    x = slot_x[0];                  // pindah ke ujung kiri lalu diam
		    with (obj_the_ash) if (arc == 4) instance_destroy();   // bersihkan Ash
		}
	}
}