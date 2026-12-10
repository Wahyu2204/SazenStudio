depth = -100;
global.game_paused = true;

gui_alpha = 0;
zoom = 0.8;                 // mulai kecil, membesar = efek zoom in
closing = false;
click_delay = 3;

first_time = !global.dialog_gate_3_done;
dialog_started = false;
start_delay = room_speed * 0.8;   // jeda agar zoom in terlihat dulu