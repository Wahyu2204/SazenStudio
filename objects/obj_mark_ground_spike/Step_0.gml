if (global.game_paused) exit;
if (!instance_exists(obj_player)) { instance_destroy(); exit; }

if (delay > 0) { delay--; exit; }

if (!placed) {
    placed = true;
    visible = true;
    x = clamp(obj_player.x + off_x, 60, room_width - 60);
    y = obj_player.bbox_bottom - 90;
}

t++;
image_alpha = min(1, t / 15);
image_index = (t >= warn_time * 0.5) ? 1 : 0;   // frame 2 = makin terang

if (t >= warn_time && !dropped) {
    dropped = true;
    instance_create_layer(x, y, "Instances", obj_ground_spike, {
        mark : id
    });
}