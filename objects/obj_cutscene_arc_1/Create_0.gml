// =====================================
// CUTSCENE ARC 1
// =====================================

// Buka video
video_open("Cutscene_ARC_1.mp4");

// Matikan loop
video_enable_loop(false);

// Timer cutscene
cutscene_timer = 0;

// Timer kedipan tulisan
blink_timer = 0;
show_skip_text = true;

// Durasi sebelum skip tersedia (5 detik)
skip_delay = room_speed * 5;


// =====================================
// UNLOCK MEMORY ARTWORK ARC 1
// =====================================

ini_open("save.ini");

ini_write_real(
    "MemoryArtwork",
    "arc1",
    1
);

ini_close();