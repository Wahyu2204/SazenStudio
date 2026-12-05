// Sudah pernah ditemukan: hilang (dicek di sini karena Creation Code jalan setelah Create)
if (!picked && global.teddy_found[teddy_id]) {
    instance_destroy();
    exit;
}

if (picked) {
    popup_timer--;
    if (popup_timer <= 0) instance_destroy();
    exit;
}

// Klik teddy
if (mouse_check_button_pressed(mb_left) && position_meeting(mouse_x, mouse_y, id)) {
    picked = true;
    global.teddy_found[teddy_id] = true;
    global.teddy_sprite[teddy_id] = sprite_index;   // BARU
    global.teddy_frame[teddy_id]  = image_index;    // BARU
    popup_timer = popup_duration;
}