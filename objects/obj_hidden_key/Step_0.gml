// --- AMBIL KUNCI ARC ---
var player = instance_nearest(x, y, obj_player);

if (
    player != noone
    && point_distance(x, y, player.x, player.y) <= 48
    && keyboard_check_pressed(ord("E"))
    && !global.has_key
) {
    global.has_key = true;
	// Unlock Collections - Kunci Pagar
	collection_unlock(1);

    show_debug_message("Kunci berhasil diambil!");

    // Tampilkan popup kunci
    if (!instance_exists(obj_key_popup)) {
        instance_create_layer(0, 0, "Instances", obj_key_popup);
    }

    // Hapus objek kunci
    instance_destroy();
}