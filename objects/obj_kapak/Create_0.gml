// Sudah pernah diambil: objek tidak perlu ada lagi
if (global.has_kapak) {
    instance_destroy();
    exit;
}

picked = false;
popup_timer = 0;
popup_duration = room_speed * 2;