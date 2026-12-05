// Tentukan BGM berdasarkan room
var target_bgm = -1;

// Main Menu
if (room == Main_Menu
    || room == Load_Menu
    || room == Gallery_Menu
    || room == Credits_Menu
    || room == Character_Artwork_Menu
    || room == Memory_Artwork_Menu
	|| room == Memory_Artwork_Detail_Menu
	|| room == Setting_Menu) {

    target_bgm = snd_main_menu;
}

// Gameplay Arc 1
else if (
    room == ARC_1 ||
    room == ARC_1_DOOR ||
    room == ARC_1_Tangga
) {
    target_bgm = snd_game_arc_1;
}

else if (
    room == ARC_2 ||
    room == ARC_2_Puzzle_1 ||
	room == ARC_2_Puzzle_2 ||
	room == ARC_2_Puzzle_3 ||
    room == ARC_2_Tangga
) {
    target_bgm = snd_game_arc_2;
}

else if (
    room == ARC_5
) {
    target_bgm = snd_game_arc_5;
}

// Ganti musik hanya jika target berbeda
if (target_bgm != current_bgm) {

    // Hentikan musik sebelumnya
    if (bgm_handle != -1) {
        audio_stop_sound(bgm_handle);
    }

    current_bgm = target_bgm;
    bgm_handle = -1;

    // Mainkan musik baru secara looping
    if (target_bgm != -1) {
        bgm_handle = audio_play_sound(target_bgm, 0, true);
        audio_sound_gain(bgm_handle, 1, 0);
    }
}