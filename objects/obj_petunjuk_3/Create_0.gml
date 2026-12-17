if (!variable_instance_exists(id, "idx")) idx = 0;
if (!variable_instance_exists(id, "spr")) spr = -1;

depth = -100;
global.game_paused = true;
gui_alpha = 0;
zoom = 0.8;
closing = false;
click_delay = 3;

if (!variable_global_exists("petunjuk_lihat")) global.petunjuk_lihat = [false, false, false];
global.petunjuk_lihat[idx] = true;