// Berhenti selama dialog atau pause, dan tunggu dialog start selesai
if (global.game_paused || !global.dialog_nada_2_done) exit;
if (!instance_exists(obj_player)) exit;
if (room != ARC_2) exit;

spawn_timer--;

if (spawn_timer <= 0) {
    spawn_timer = spawn_delay;

    // Hitung Ash walk yang masih hidup
    var _n = 0;
    with (obj_the_ash) {
        if (ash_type == "walk" && !is_dead) _n++;
    }

    if (_n < max_walk) {
        var _cam = view_camera[0];
        var _cx = camera_get_view_x(_cam);
        var _cw = camera_get_view_width(_cam);

        var _sx = (spawn_side < 0) ? _cx - spawn_margin : _cx + _cw + spawn_margin;

        // Kalau di luar batas room, pindah ke sisi lain
        if (_sx < 0 || _sx > room_width) {
            spawn_side = -spawn_side;
            _sx = (spawn_side < 0) ? _cx - spawn_margin : _cx + _cw + spawn_margin;
        }

        instance_create_layer(_sx, obj_player.y, "Instances", obj_the_ash, {
            ash_type : "walk",
            arc : 2,
            facing_direction : (spawn_side < 0) ? "right" : "left"
        });

        spawn_side = -spawn_side;   // gantian kiri dan kanan
    }
}