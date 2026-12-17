if (msg_timer > 0) msg_timer--;

if (mouse_check_button_pressed(mb_left)
    && position_meeting(mouse_x, mouse_y, id)
    && !global.game_paused
    && !instance_exists(obj_kompor_detail_3)
    && !instance_exists(obj_masak_detail_3)) {

    if (!global.kompor_menyala) {
        // Belum menyala: puzzle katup
        instance_create_depth(0, 0, -100, obj_kompor_detail_3);
    }
    else if (global.piring_siap) {
        msg = "Makanan sudah di piring.";
        msg_timer = room_speed * 2;
    }
    else if (!global.resep_benar && !DEV_MODE) {
        msg = "Aku belum tahu apa yang harus dimasak. Cek buku resep.";
        msg_timer = room_speed * 2.5;
    }
    else {
        // Kompor menyala dan resep dipilih: panel memasak
        instance_create_depth(0, 0, -100, obj_masak_detail_3);
    }
}