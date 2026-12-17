if (click_delay > 0) click_delay--;
if (msg_timer > 0) msg_timer--;
if (note_flash > 0) note_flash--;
if (btn_timer > 0) btn_timer--; else btn_press = -1;


// TIMER DIALOG KOTAK MUSIK RUSAK
if (dialog_delay > 0) {
    dialog_delay--;

    if (dialog_delay <= 0) {
        show_debug_message("TIMER DIALOG SELESAI");

        if (!global.dialog_kotak_rusak_done) {
            show_debug_message("MEMBUAT DIALOG KOTAK RUSAK");

            instance_create_depth(
                0, 0, -300,
                obj_dialog_kotak_rusak_3
            );
        }

        dialog_delay = -1;
    }
}

// SISTEM PEMUTARAN MELODI TAHAP 4

if (melodi_state >= 1 && melodi_state <= 5) {

    if (melodi_timer > 0) {
        melodi_timer--;
    }

    if (melodi_timer <= 0) {
        switch (melodi_state) {
			
            // 1. MEMAINKAN MELODI BENAR
            case 1:
                if (melodi_play_index < 4) {
                    var _simbol = melodi_benar[melodi_play_index];

                    // Mainkan suara nada
                    // audio_play_sound(snd_nada, 1, false);

                    // Efek tombol menyala
                    melodi_flash_symbol = _simbol;

                    btn_press = _simbol;
                    btn_timer = room_speed * 0.3;

                    melodi_play_index++;
                    melodi_timer = room_speed * 0.65;
                }
                else {

                    // Melodi selesai
                    melodi_state = 2;
                    melodi_timer = room_speed * 1.2;
                    msg = "Melodi berhasil dimainkan...";
                    msg_timer = room_speed * 2;
                }
            break;
            // 2. MENUNGGU NADA TAMBAHAN

            case 2:
                melodi_state = 3;
                melodi_timer = room_speed * 0.3;
            break;
            // 3. NADA TAMBAHAN MISTERIUS
			case 3:
			    melodi_flash_symbol = -1;

			    // Mainkan suara tambahan
			    audio_melodi_tambahan = audio_play_sound(
			        snd_melodi_tambahan, 1, false
			    );

			    melodi_state = 4;
			    melodi_timer = 1;
			break;


			// 4. MENUNGGU MELODI TAMBAHAN SELESAI
			case 4:

			    if (audio_is_playing(audio_melodi_tambahan)) {
			        // Tunggu sampai suara tambahan selesai
			        melodi_timer = 1;
			    }
			    else {
			        // Baru mainkan suara nada
			        audio_play_sound(snd_nada, 1, false);

			        msg = "Baskara menoleh ke sekeliling kamar, tetapi tidak ada siapa-siapa.";
			        msg_timer = room_speed * 3;

			        melodi_state = 5;
			        melodi_timer = room_speed * 3;
			    }
			break;

            // 5. ZOOM OUT SEBELUM DIALOG BASKARA
			case 5:
			    room_transition = 1;
			    melodi_state = 6;
			break;
        }
    }
}

var _sub =
    instance_exists(obj_dialog_kotak_rusak_3)
    || instance_exists(obj_pasang_komponen_3)
    || instance_exists(obj_dialog_suara_nada_3)
    || room_transition != 0;

// =================================
// TRANSISI KOTAK MUSIK DAN RUANGAN
// =================================

// FASE 1: ZOOM OUT KE RUANGAN
if (!closing && room_transition == 1) {

    zoom = lerp(zoom, 0.8, 0.08);
    gui_alpha = max(gui_alpha - 0.06, 0);

    if (gui_alpha <= 0.01) {
        gui_alpha = 0;
        zoom = 0.8;

        room_transition = 2;

        // Izinkan animasi Baskara di ruangan berjalan
        global.game_paused = false;

        dialog_suara_dipicu = true;

        instance_create_depth(
            0, 0, -300,
            obj_dialog_suara_nada_3
        );
    }
}

// FASE 2: MENUNGGU DIALOG DI RUANGAN
else if (!closing && room_transition == 2) {

    if (global.dialog_suara_nada_done
        && !instance_exists(obj_dialog_suara_nada_3)) {

        global.game_paused = true;

        // Sprite rahasia sudah siap ditampilkan
        secret_sprite_visible = true;

        zooming_in_secret = true;
        room_transition = 3;
    }
}

// FASE 3: ZOOM IN KEMBALI
else if (!closing && room_transition == 3) {

    zoom = lerp(zoom, 1, 0.08);
    gui_alpha = min(gui_alpha + 0.06, 1);

    if (abs(zoom - 1) < 0.01 && gui_alpha >= 0.99) {

        zoom = 1;
        gui_alpha = 1;

        zooming_in_secret = false;
        room_transition = 0;

        global.kompartemen_musik_terbuka = true;

        msg = "Ada sesuatu di dalam kotak musik...";
        msg_timer = room_speed * 3;

        if (instance_exists(obj_kotak_musik_3)) {
            with (obj_kotak_musik_3) {
                sprite_index = spr_kotak_musik_rahasia;
            }
        }
    }
}

if (!closing) {
	
	if (room_transition == 0) {
        gui_alpha = min(gui_alpha + 0.08, 1);
        zoom = lerp(zoom, 1, 0.15);
    }

	    // Memutar nada, lalu berhenti
	    if (play_state == 1) {
	        play_timer--;
	        if (play_timer <= 0) {
	            if (note_count < notes_total) {
	                note_count++;
	                note_flash = room_speed * 0.3;
	                play_timer = note_gap;
	                // audio_play_sound(...)
	            }
	            else if (!global.kotak_musik_diperbaiki) {
				    play_state = 2;
				    global.kotak_musik_dicoba = true;
				    global.kotak_musik_visual_rusak = true;

				    // Hentikan suara melodi utama
				    if (audio_musik != -1) {
				        audio_stop_sound(audio_musik);
				        audio_musik = -1;
				    }

				    if (!global.dialog_kotak_rusak_done) {
				        dialog_delay = room_speed * 0.5;
				    }
				    else {
				        play_state = 0;
				    }
				}
	            else {
	                play_state = 0;
	                global.tombol_musik_muncul = true;
	                msg = "Melodinya terhenti di tengah... Ada empat tombol di kotak ini.";
	                msg_timer = room_speed * 4;
	            }
	        }
	    }

	    if (!_sub && click_delay <= 0) {
	        if (mouse_check_button_pressed(mb_left)
		    && play_state == 0
		    && melodi_state == 0
		    && !secret_sprite_visible) {
	            var _gw = display_get_gui_width();
	            var _gh = display_get_gui_height();
	            var _sp = global.kotak_musik_diperbaiki ? spr_kotak_musik_diperbaiki : spr_kotak_musik_rusak;
	            var _w = sprite_get_width(_sp);
	            var _h = sprite_get_height(_sp);
	            var _fit = min(_gw * kotak_size / _w, _gh * kotak_size / _h) * zoom;
	            var _cx = _gw / 2, _cy = _gh * 0.45;
	            var _mx = device_mouse_x_to_gui(0);
	            var _my = device_mouse_y_to_gui(0);

	            // Tombol simbol
	            var _btn = -1;
	            if (global.tombol_musik_muncul) {
	                for (var i = 0; i < 4; i++) {
	                    var _b = tombol_pos(i);
	                    if (point_in_rectangle(_mx, _my, _b.x - _b.sz / 2, _b.y - _b.sz / 2,
	                                                     _b.x + _b.sz / 2, _b.y + _b.sz / 2)) _btn = i;
	                }
	            }

	            if (_btn >= 0 && melodi_state == 0) {

				    btn_press = _btn;
				    btn_timer = room_speed * 0.3;

				    // Masukkan tombol ke urutan input
				    array_push(melodi_input, _btn);

				    var _urutan = melodi_urutan();

				    var _pos = array_length(melodi_input) - 1;

				    // Periksa apakah tombol sesuai urutan
				    if (melodi_input[_pos] != _urutan[_pos]) {

				        // Urutan salah
				        melodi_input = [];

				        msg = "Melodinya salah. Coba lagi!";
				        msg_timer = room_speed * 2;

				        // Efek gagal
				        // audio_play_sound(snd_melodi_gagal, 1, false);

				    }
				    else {

				        // Urutan masih benar
				        msg = "Nada benar!";
				        msg_timer = room_speed;

				        // Jika empat tombol sudah ditekan
				        if (array_length(melodi_input) >= array_length(_urutan)) {

				            global.melodi_selesai = true;

				            // Mulai memainkan melodi otomatis
				            melodi_state = 1;

				            melodi_play_index = 0;
				            melodi_timer = room_speed * 0.5;

				            msg = "Kotak musik mulai memainkan melodi...";
				            msg_timer = room_speed * 3;

				        }
				    }
				}
	            else if (point_in_rectangle(_mx, _my, _cx - _w * _fit / 2, _cy - _h * _fit / 2,
	                                                  _cx + _w * _fit / 2, _cy + _h * _fit / 2)) {
	                if (!global.kotak_musik_diperbaiki) {
	                    if (!global.kotak_musik_dicoba) {
						    play_state = 1;
						    notes_total = 4;
						    play_timer = room_speed * 0.5;
						    note_count = 0;

						    // Mainkan melodi utama
						    audio_musik = audio_play_sound(snd_kotak_musik, 1, false);
						} else {
	                        instance_create_depth(0, 0, -200, obj_pasang_komponen_3);
	                    }
	                }
	                else if (!global.tombol_musik_muncul) {
	                    // Pertama kali setelah diperbaiki: melodi parsial
	                    play_state = 1;
	                    notes_total = 6;
	                    play_timer = room_speed * 0.5;
	                    note_count = 0;
						
						audio_musik = audio_play_sound(snd_kotak_musik, 1, false);
	                }
	                else {
	                    msg = "Melodinya belum lengkap. Aku harus menekan tombolnya dengan urutan yang benar.";
	                    msg_timer = room_speed * 3;
	                }
	            }
	        }
		
			// INTERAKSI LACI DAN GEAR 3
			if (secret_sprite_visible
		    && !global.gear_3_didapat
		    && mouse_check_button_pressed(mb_left)) {

		    var _gw = display_get_gui_width();
		    var _gh = display_get_gui_height();

		    var _w = sprite_get_width(spr_kotak_musik_rahasia);
		    var _h = sprite_get_height(spr_kotak_musik_rahasia);

		    var _fit = min(_gw * kotak_size / _w, _gh * kotak_size / _h) * zoom;

		    var _cx = _gw / 2;
		    var _cy = _gh * 0.45;

		    var _gear_x = _cx + (_w * _fit * (gear_x - 0.5));
		    var _gear_y = _cy + (_h * _fit * (gear_y - 0.5));

		    var _mx = device_mouse_x_to_gui(0);
		    var _my = device_mouse_y_to_gui(0);

		    var _gear_scale = _fit * 0.03;
		    var _radius = max(25, sprite_get_width(spr_gear_3) * _gear_scale * 0.5);

		    if (point_distance(_mx, _my, _gear_x, _gear_y) <= _radius) {
		        global.gear_3_didapat = true;
		        gear_3_didapat = true;

		        msg = "Gear 3 berhasil didapatkan!";
		        msg_timer = room_speed * 3;
		    }
		}
	}
        if (room_transition == 0
		    && mouse_check_button_pressed(mb_right)) {
		    closing = true;
		}
    }
else {
    gui_alpha = max(gui_alpha - 0.1, 0);
    zoom = lerp(zoom, 0.8, 0.15);
    if (gui_alpha <= 0) { global.game_paused = false; instance_destroy(); }
}