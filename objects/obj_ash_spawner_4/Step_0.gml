if (global.game_paused || !global.cutscene_arc4_ash_done) exit;
if (global.ash4_spawn_stop || global.gate4_open) exit;
if (!instance_exists(obj_player) || room != ARC_4) exit;

var _cam = view_camera[0];
var _cx = camera_get_view_x(_cam);
var _cw = camera_get_view_width(_cam);
var _xl = _cx - spawn_margin;
var _xr = _cx + _cw + spawn_margin;
var _kiri_ok  = (_xl >= 0);
var _kanan_ok = (_xr <= room_width);
var _sx;
if (_kiri_ok && _kanan_ok) _sx = (irandom(1) == 0) ? _xl : _xr;
else if (_kiri_ok)         _sx = _xl;
else                       _sx = _xr;

// Sebelum dialog: hanya satu Ash run yang memicu dialog
if (!global.ash4_run_seen) {
    if (!first_spawned) {
        spawn_timer--;
        if (spawn_timer <= 0) {
            first_spawned = true;

            // Ash run pertama muncul dari sisi yang jauh dari Baskara
            _sx = (obj_player.x < room_width / 2) ? _xr : _xl;

            instance_create_layer(_sx, obj_player.y, "Instances", obj_the_ash, {
                ash_type : "run", arc : 4,
                facing_direction : (_sx < _cx) ? "right" : "left"
            });
            spawn_timer = spawn_delay;
        }
    }
    exit;
}

// Walk dan run berkala
spawn_timer--;
if (spawn_timer <= 0) {
    spawn_timer = spawn_delay;
    var _n = 0;
    with (obj_the_ash) if (arc == 4 && ash_type != "idle" && !is_dead) _n++;
    if (_n < max_chasers) {
        var _t = (irandom(99) < 60) ? "walk" : "run";
        instance_create_layer(_sx, obj_player.y, "Instances", obj_the_ash, {
            ash_type : _t, arc : 4,
            facing_direction : (_sx < _cx) ? "right" : "left"
        });
    }
}

// Ash idle di titik strategis, muncul lagi kalau sudah dikalahkan
idle_timer--;
if (idle_timer <= 0) {
    idle_timer = idle_respawn;
    for (var i = 0; i < array_length(idle_points); i++) {
        var _px = idle_points[i];
        var _ada = false;
        with (obj_the_ash) if (arc == 4 && ash_type == "idle" && abs(x - _px) < 150) _ada = true;

        var _jauh = abs(obj_player.x - _px) > 500;
        var _luar = (_px < _cx - 100 || _px > _cx + _cw + 100);   // muncul di luar layar

        if (!_ada && _jauh && _luar) {
            instance_create_layer(_px, obj_player.y, "Instances", obj_the_ash, {
                ash_type : "idle", arc : 4, facing_direction : "left"
            });
        }
    }
}