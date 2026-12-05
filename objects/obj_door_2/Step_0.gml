if (msg_timer > 0) msg_timer--;

if (
    !global.game_paused
    && global.dialog_gate_2_done
    && instance_exists(obj_player)
    && target_room != noone
) {

    if (
        point_distance(x, y, obj_player.x, obj_player.y) < interact_range
        && keyboard_check_pressed(ord("E"))
    ) {

        // Hitung kedua syarat di awal, supaya selalu terdefinisi
        var _sealed = needs_linggis && !global.puzzle2_unsealed;
        var _locked = needs_kunci && !global.has_kunci_puzzle3;

        if (_locked) {
            msg = "Pintu ini terkunci. Aku butuh kunci.";
            msg_timer = room_speed * 2.5;
        }
        else if (_sealed) {
            if (global.has_linggis) {
                global.puzzle2_unsealed = true;
				audio_play_sound(snd_segel_kayu_lepas, 1, false);
                msg = "Segel kayu terlepas dengan linggis.";
            } else {
                msg = "Pintu ini disegel papan kayu. Aku butuh sesuatu untuk melepasnya.";
            }
            msg_timer = room_speed * 2.5;
        }
        else {
            audio_play_sound(snd_open_door, 1, false);

            if (audio_is_playing(obj_player.walk_sfx_id)) {
                audio_stop_sound(obj_player.walk_sfx_id);
            }
            obj_player.walk_sfx_id = noone;

            global.return_x = obj_player.x;
            global.return_y = obj_player.y;
            global.target_x = target_x;
            global.target_y = target_y;

            room_goto(target_room);
        }
    }
}