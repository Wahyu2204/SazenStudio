fog_count = 28;                 // jumlah kabut di layar
trigger_x = room_width / 2;     // titik tengah rooftop, bisa diubah
trigger_range = 120;            // jarak dari titik tengah yang memicu

if (!global.fog_cleared) {
    for (var i = 0; i < fog_count; i++) {
        instance_create_depth(
            random(room_width),
            random_range(room_height * 0.25, room_height * 0.95),
            -500,
            obj_kabut
        );
    }
}