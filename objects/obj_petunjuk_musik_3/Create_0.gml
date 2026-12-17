// Hanya boleh dibuat dari objek petunjuk di room
if (!variable_instance_exists(id, "idx") || !variable_instance_exists(id, "spr")) {
    instance_destroy();
    exit;
}

depth = -100;
global.game_paused = true;
gui_alpha = 0;
zoom = 0.8;
closing = false;
click_delay = 3;

if (!variable_global_exists("petunjuk_musik_lihat")) global.petunjuk_musik_lihat = [false, false, false];
global.petunjuk_musik_lihat[idx] = true;