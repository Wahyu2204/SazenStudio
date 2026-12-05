if (!variable_global_exists("tut_walk_done"))   global.tut_walk_done = false;
if (!variable_global_exists("tut_run_done"))    global.tut_run_done = false;
if (!variable_global_exists("tut_attack_done")) global.tut_attack_done = false;

// 0 tunggu dialog, 1 tampil jalan, 2 jeda, 3 tampil lari,
// 4 tunggu senjata, 5 tampil attack, 6 selesai
stage = 0;
if (global.tut_attack_done)    stage = 6;
else if (global.tut_run_done)  stage = 4;
else if (global.tut_walk_done) stage = 2;

timer = 0;
held = 0;
alpha = 0;
target_alpha = 0;

run_delay = room_speed * 4;   // jeda dari tutorial jalan ke lari (detik)

tut_keys = [];
tut_title = "";
tut_hint = "";