if (global.teralis_3_terbuka) gate_open = true;

if (instance_exists(obj_player) && !global.game_paused) {

    var player_near = point_in_rectangle(
        obj_player.x, obj_player.y,
        x - interaction_left, y - interaction_top,
        x + interaction_right, y + interaction_bottom
    );

    if (player_near && keyboard_check_pressed(ord("E"))) {

        if (gate_open) {
            room_goto(ARC_3_Tangga);   // ganti sesuai room tujuan
        }
		
        else if (!instance_exists(obj_lock_3_detail)) {
            instance_create_layer(0, 0, layer, obj_lock_3_detail);
        }
    }
}

// DEBUG: hapus setelah pas
//if (gate_open) {
//    if (keyboard_check(ord("J"))) gate_offset_x -= 2;
//    if (keyboard_check(ord("L"))) gate_offset_x += 2;
//    if (keyboard_check(ord("I"))) gate_offset_y -= 2;
//    if (keyboard_check(ord("K"))) gate_offset_y += 2;
//    if (keyboard_check(ord("Z"))) { gate_scale_x -= 0.01; gate_scale_y -= 0.01; }
//    if (keyboard_check(ord("X"))) { gate_scale_x += 0.01; gate_scale_y += 0.01; }
//    if (keyboard_check(ord("N"))) gate_scale_x -= 0.01;
//    if (keyboard_check(ord("M"))) gate_scale_x += 0.01;
//}