// Sudah pernah diambil: objek tidak perlu ada lagi
if (variable_global_exists("has_linggis") && global.has_linggis) {
    instance_destroy();
    exit;
}

picked = false;
popup_timer = 0;
popup_duration = room_speed * 2;   // lama pesan tampil