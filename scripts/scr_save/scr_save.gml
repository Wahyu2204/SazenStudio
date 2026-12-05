/// Tandai arc sebagai terbuka (auto save)
function save_arc_progress(_arc) {
    ini_open("save.ini");
    ini_write_real("progress", "arc_" + string(_arc), 1);
    ini_close();
}

/// Apakah arc ini sudah pernah dicapai?
function arc_is_unlocked(_arc) {
    ini_open("save.ini");
    var _v = ini_read_real("progress", "arc_" + string(_arc), 0);
    ini_close();
    return _v == 1;
}

/// Mulai dari awal arc tertentu
function load_arc(_arc) {
    game_reset_all();
    audio_stop_all();

    // Item yang terbawa dari arc sebelumnya
    if (_arc >= 2) global.has_wood_weapon = true;

    switch (_arc) {
        case 1: room_goto(ARC_1_Cutscene); break;
        case 2: room_goto(ARC_2); break;           // ganti ke ARC_2_Cutscene kalau mau lewat video dulu
        default: room_goto(Coming_Soon); break;    // Arc 3 sampai 5 belum dibuat
    }
}