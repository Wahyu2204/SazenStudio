var _mx = mouse_x;
var _my = mouse_y;

if (mouse_check_button_pressed(mb_left)) {

    // Pastikan tidak ada UI yang sedang terbuka
    if (!instance_exists(obj_puzzle_ui)
        && !instance_exists(obj_kulkas_detail)
        && !instance_exists(obj_rak_buku_detail)
        && !instance_exists(obj_brangkas_detail)) {

        if (_mx >= x1 && _mx <= x2 && _my >= y1 && _my <= y2) {

            audio_play_sound(snd_close_door, 1, false);

            global.target_x = global.return_x;
            global.target_y = global.return_y;
			
			// Setelah makanan diletakkan dan dialog selesai, suara dari dapur akan terdengar di lorong
			if (room == ARC_3_Puzzle_2 && global.piring_diletakkan && global.dialog_makan_3_done && !global.makanan_habis) {
			    global.suara_dapur_pending = true;
			}

            room_goto(ARC_3);
        }
    }
}