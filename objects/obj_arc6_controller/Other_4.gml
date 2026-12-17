// Get Player Instance
player = instance_find(obj_arc6_player, 0);

// Narrative Movement Setup
if (instance_exists(player)) {

    player.move_speed = narrative_speed;
    player.can_move = true;
    player.boundary_left = player.x;
    player.boundary_right = trigger_x;
}