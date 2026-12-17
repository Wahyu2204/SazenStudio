if (click_delay > 0) click_delay--;
if (msg_timer > 0) msg_timer--;

var _busy = instance_exists(obj_gear_pasang_3);
var _skip = prev_busy;     // klik kanan yang menutup halaman gear tidak boleh ikut menutup halaman ini
prev_busy = _busy;

if (!closing) {
    gui_alpha = min(gui_alpha + 0.08, 1);
    zoom = lerp(zoom, 1, 0.15);

    if (!_busy && !_skip && click_delay <= 0 && close_timer < 0) {

        if (!gear_semua_terpasang()) {
            // Pasang roda gigi
            if (keyboard_check_pressed(ord("E"))) {
                instance_create_depth(0, 0, -200, obj_gear_pasang_3);
            }
        }
        else if (!global.jam_berputar) {
            // Aktifkan jam
            if (keyboard_check_pressed(ord("E"))) {
                global.jam_berputar = true;
                global.jam_berdetak = true;
                msg = "Roda gigi berputar. Seluruh jam di lorong mulai berdetak.";
                msg_timer = room_speed * 3;
                audio_play_sound(snd_detak_jam, 1, false);
            }
        }
        else if (!global.teralis_3_terbuka) {
            // Atur jarum
            if (keyboard_check_pressed(vk_right)) global.jam_jam = (global.jam_jam mod 12) + 1;
            if (keyboard_check_pressed(vk_left))  global.jam_jam = ((global.jam_jam + 10) mod 12) + 1;
            if (keyboard_check_pressed(vk_up))    global.jam_menit = (global.jam_menit + 5) mod 60;
            if (keyboard_check_pressed(vk_down))  global.jam_menit = (global.jam_menit + 55) mod 60;

            if (keyboard_check_pressed(vk_space)) {
                if (global.jam_jam == 11 && global.jam_menit == 0) {
                    global.teralis_3_terbuka = true;
                    global.jam_berdetak = false;     // semua jam di lorong berhenti
                    msg = "DENG... DENG... DENG...";
                    msg_timer = room_speed * 3;
                    close_timer = room_speed * 3;
                    audio_play_sound(snd_dentang, 1, false);
                } else {
                    msg = "Waktunya belum tepat. Teralis tidak terbuka.";
                    msg_timer = room_speed * 2.5;
                }
            }
        }

        if (mouse_check_button_pressed(mb_right)) closing = true;
    }

    if (close_timer > 0) {
        close_timer--;
        if (close_timer <= 0) closing = true;
    }
}
else {
    gui_alpha = max(gui_alpha - 0.1, 0);
    zoom = lerp(zoom, 0.8, 0.15);

    if (gui_alpha <= 0) {
        global.game_paused = false;
        if (instance_exists(obj_player)) obj_player.input_lock = 10;

        if (global.teralis_3_terbuka && !global.dialog_jam_done) {
            instance_create_depth(0, 0, -200, obj_dialog_jam_selesai_3);
        }
        instance_destroy();
    }
}