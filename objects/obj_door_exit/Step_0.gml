// Cek klik kiri mouse
if (mouse_check_button_pressed(mb_left)) {

    // Pastikan UI puzzle tidak sedang terbuka
    if (!instance_exists(obj_puzzle_ui)) {

        var _mx = mouse_x;
        var _my = mouse_y;

        // Area klik pintu
        var x1 = 300;
        var y1 = 200;
        var x2 = 400;
        var y2 = 800;

        // Cek apakah klik berada di dalam area pintu
        if (_mx >= x1 && _mx <= x2 && _my >= y1 && _my <= y2) {

            // Sound effect tutup pintu
            audio_play_sound(snd_close_door, 1, false);

            global.target_x = global.return_x;
            global.target_y = global.return_y;

            room_goto(ARC_1);
        }
    }
}