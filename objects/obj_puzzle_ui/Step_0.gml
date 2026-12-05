// 1. Ambil kunci menggunakan klik kiri
if (!global.has_key && mouse_check_button_pressed(mb_left)) {

    var mx = device_mouse_x_to_gui(0);
    var my = device_mouse_y_to_gui(0);

    // Posisi kunci di tengah layar
    var center_x = display_get_gui_width() / 2;
    var center_y = display_get_gui_height() / 2;

    var key_x = center_x;
    var key_y = center_y;

    // Area klik kunci
    var key_size = 40;

    if (point_in_rectangle(
        mx, my,
        key_x - key_size,
        key_y - key_size,
        key_x + key_size,
        key_y + key_size
    )) {

        global.has_key = true;
		// Unlock Collections - Kunci Pagar
		collection_unlock(1);

        show_debug_message("Kunci berhasil didapatkan!");

        // Tampilkan popup informasi kunci
        if (!instance_exists(obj_key_popup)) {
            instance_create_layer(0, 0, "Instances", obj_key_popup);
        }
    }
}

// 2. Keluar dari tampilan zoom menggunakan ESC
if (keyboard_check_pressed(vk_escape) && !global.item_popup_active) {
    global.game_paused = false;
    instance_destroy();
}