if (global.game_paused) exit;

if (!instance_exists(obj_player)) { instance_destroy(); exit; }

// Tunggu giliran (untuk pola berurutan)
if (delay > 0) { delay--; exit; }

// Tempatkan mark lurus dengan Baskara
if (!placed) {
    placed = true;
    visible = true;
    x = clamp(obj_player.x + off_x, 60, room_width - 60);
    y = obj_player.bbox_bottom + 0;   // ubah angkanya sampai elips pas di kaki
}

t++;
image_alpha = min(1, t / 15);
image_index = min(2, floor(t / warn_time * 3));   // frame 0 -> 1 -> 2

// Peringatan selesai -> api jatuh
if (t >= warn_time && !dropped) {
    dropped = true;
    var _top = camera_get_view_y(view_camera[0]) - 150;
    instance_create_layer(x, _top, "Instances", obj_fireball, {
        target_y : y,
        mark     : id,
        hit_rx   : hit_rx
    });
}