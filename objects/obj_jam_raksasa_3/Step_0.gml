if (instance_exists(obj_player) && !global.game_paused) {

    var _near = abs(obj_player.x - x) < interaction_range;

    if (_near && keyboard_check_pressed(ord("E"))
        && !instance_exists(obj_jam_3_detail)
        && !instance_exists(obj_lock_3_detail)) {

        instance_create_depth(0, 0, -100, obj_jam_3_detail);
    }
}