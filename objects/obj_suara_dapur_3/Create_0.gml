if (room != ARC_3) { instance_destroy(); exit; }
if (!variable_global_exists("suara_dapur_pending")) global.suara_dapur_pending = false;
if (!variable_global_exists("makanan_habis")) global.makanan_habis = false;

timer = room_speed * 1.5;     // jeda setelah pemain keluar
msg_timer = 0;