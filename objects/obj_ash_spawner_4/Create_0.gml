spawn_delay  = room_speed * 7;
spawn_timer  = room_speed * 2;
max_chasers  = 3;                     // walk + run hidup sekaligus
spawn_margin = 150;
first_spawned = false;

idle_points  = [room_width * 0.3, room_width * 0.65];   // GANTI: titik Ash idle
idle_timer   = room_speed * 3;
idle_respawn = room_speed * 20;

spawn_ash = function(_type, _x) {
    var _left = (_x < 0);
    instance_create_layer(_x, obj_player.y, "Instances", obj_the_ash, {
        ash_type : _type, arc : 4,
        facing_direction : (_type == "idle") ? "left" : (_left ? "right" : "left")
    });
};