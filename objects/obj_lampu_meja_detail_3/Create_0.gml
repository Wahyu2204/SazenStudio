if (!variable_global_exists("bohlam_diambil")) global.bohlam_diambil = false;

depth = -200;
gui_alpha = 0;
zoom = 0.8;
closing = false;
click_delay = 3;
close_timer = -1;

msg = global.bohlam_terpasang ? "" : "Lampu ini tidak punya bohlam.";
msg_timer = 0;
msg_delay = room_speed * 0.5;   // tunggu zoom in selesai
lamp_size = 0.6;