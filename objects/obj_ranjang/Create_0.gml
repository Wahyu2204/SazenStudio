if (!variable_global_exists("teddy_found"))    global.teddy_found    = array_create(7, false);
if (!variable_global_exists("teddy_placed"))   global.teddy_placed   = array_create(7, false);
if (!variable_global_exists("teddy_sprite"))   global.teddy_sprite   = array_create(7, -1);
if (!variable_global_exists("teddy_frame"))    global.teddy_frame    = array_create(7, 0);
if (!variable_global_exists("cube_dropped"))   global.cube_dropped   = false;
if (!variable_global_exists("block_kubus"))    global.block_kubus    = false;
if (!variable_global_exists("game_paused"))    global.game_paused    = false;

// 0 = menunggu, 1 = jeda, 2 = jatuh, 3 = memantul/mendarat, 4 = siap diambil, 5 = sudah diambil
var _placed = 0;
for (var i = 0; i < 7; i++) if (global.teddy_placed[i]) _placed++;

if (global.block_kubus) state = 5;
else if (global.cube_dropped) state = 4;
else if (_placed >= 7) state = 1;
else state = 0;

wait_timer = room_speed * 2.5;   // jeda setelah teddy terakhir, supaya pesannya terbaca dulu
drop_height = 700;               // tinggi awal di atas kasur
cube_y_off = -drop_height;       // posisi vertikal balok relatif ke kasur
vspd = 0;
grav = 1.2;
bounce_count = 0;

block_size = 100;                // ukuran balok di room
cube_x_off = 50;   // geser kiri (-) / kanan (+)
cube_y_base = -80;     // geser atas (-) / bawah (+) posisi mendarat
cube_cx = x + cube_x_off;
cube_cy = y + cube_y_base + cube_y_off;   // diperbarui tiap Step

msg = "";
msg_timer = 0;