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