if (keyboard_check_pressed(ord("E"))) {

    var player = instance_nearest(x, y, obj_player);

    if (player != noone) {

        // Pastikan Baskara tetap idle setelah popup ditutup
        if (
            player.sprite_index == walk_baskara_weapon_left
            || player.sprite_index == run_baskara_weapon_left
        ) {
            player.sprite_index = idle_baskara_weapon_left;
        }
        else {
            player.sprite_index = idle_baskara_weapon_right;
        }

        player.image_index = 0;
        player.image_speed = 0.5;
        player.is_attacking = false;
    }

    global.item_popup_active = false;
    instance_destroy();
}