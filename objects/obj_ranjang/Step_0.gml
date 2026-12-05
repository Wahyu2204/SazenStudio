if (msg_timer > 0) msg_timer--;

// Posisi tengah balok (ikut jatuh) dan area kliknya
cube_cx = x + cube_x_off;
cube_cy = y + cube_y_base + cube_y_off;

// Klik ranjang: bisa dibuka di semua state
var _cube_hit = false;
if (state == 4) {
    var _cs = block_size / 2 + 10;   // +10 supaya lebih mudah diklik
    _cube_hit = point_in_rectangle(mouse_x, mouse_y,
        cube_cx - _cs, cube_cy - _cs, cube_cx + _cs, cube_cy + _cs);
}

if (mouse_check_button_pressed(mb_left)
    && position_meeting(mouse_x, mouse_y, id)
    && !_cube_hit
    && !instance_exists(obj_ranjang_detail)
    && !global.game_paused) {
    instance_create_depth(0, 0, -100, obj_ranjang_detail);
}

switch (state) {

    case 0:
    // Semua teddy sudah terpasang dan halaman sudah ditutup
    var _p = 0;
    for (var i = 0; i < 7; i++) if (global.teddy_placed[i]) _p++;
    if (_p >= 7 && !instance_exists(obj_ranjang_detail)) state = 1;
    break;

    case 1:
        wait_timer--;
        if (wait_timer <= 0) {
            state = 2;
            vspd = 0;
        }
        break;

    case 2:
        vspd += grav;
        cube_y_off += vspd;

        if (cube_y_off >= 0) {
            cube_y_off = 0;
            audio_play_sound(snd_balok_jatuh, 1, false);
            bounce_count++;
            vspd = -vspd * 0.35;    // memantul kecil
            if (abs(vspd) < 2 || bounce_count >= 3) {
                vspd = 0;
                state = 3;
            }
        }
        break;

    case 3:
        global.cube_dropped = true;
        state = 4;
        break;

    case 4:
    if (mouse_check_button_pressed(mb_left)
        && !instance_exists(obj_ranjang_detail)
        && _cube_hit) {
        global.block_kubus = true;
        state = 5;
        msg = "Mendapatkan Balok Kubus";
        msg_timer = room_speed * 2.5;
        // audio_play_sound(snd_ambil_item, 1, false);
    }
    break;
}