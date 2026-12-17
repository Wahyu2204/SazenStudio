
// ========================================
// DELTA TIME
// ========================================

var _dt = min(delta_time / 1000000, 0.05);

// ========================================
// ROOM CLASSIFICATION
// ========================================

var _menu_room = (
    room == Main_Menu ||
    room == Load_Menu ||
    room == Gallery_Menu
);

var target_bgm = -1;

// ========================================
// MAIN MENU BGM
// ========================================

if (_menu_room)
{
    target_bgm = snd_menu_bgm;
}

// ========================================
// ARC 1 BGM
// ========================================

else if (
    room == ARC_1 ||
    room == ARC_1_DOOR ||
    room == ARC_1_Tangga
)
{
    target_bgm = snd_game_arc_1;
}

// ========================================
// ARC 2 BGM
// ========================================

else if (
    room == ARC_2 ||
    room == ARC_2_Puzzle_1 ||
    room == ARC_2_Puzzle_2 ||
    room == ARC_2_Puzzle_3 ||
    room == ARC_2_Tangga
)
{
    target_bgm = snd_game_arc_2;
}

// ========================================
// ARC 3 BGM
// ========================================

else if (
    room == ARC_3 ||
    room == ARC_3_Puzzle_1 ||
    room == ARC_3_Puzzle_2 ||
    room == ARC_3_Puzzle_3 ||
    room == ARC_3_Tangga
)
{
    target_bgm = snd_game_arc_3;
}

// ========================================
// ARC 4 BGM
// ========================================

else if (
    room == ARC_4 ||
    room == ARC_4_Tangga
)
{
    target_bgm = snd_game_arc_4;
}

// ========================================
// ARC 5 BGM
// ========================================

else if (room == ARC_5)
{
    target_bgm = snd_game_arc_5;
}

// ========================================
// ARC 6 NARRATIVE & ENDING AUDIO
// ========================================

else if (
    room == ARC_6 ||
    room == ARC_6_Ending
)
{
    target_bgm = -1;
}

// ========================================
// BGM MANAGEMENT
// ========================================

if (
    target_bgm != current_bgm ||
    (
        target_bgm != -1 &&
        !audio_is_playing(bgm_handle)
    )
)
{
    if (bgm_handle != -1)
    {
        audio_stop_sound(bgm_handle);
    }

    current_bgm = target_bgm;
    bgm_handle = -1;

    if (target_bgm != -1)
    {
        bgm_handle = audio_play_sound(
            target_bgm, 0, true
        );

        if (_menu_room)
        {
            audio_sound_gain(bgm_handle, 0, 0);

            audio_sound_gain(
                bgm_handle,
                menu_bgm_volume,
                2000
            );
        }
        else
        {
            audio_sound_gain(bgm_handle, 1, 0);
        }
    }
}

// ========================================
// START MAIN MENU AMBIENCE
// ========================================

if (room == Main_Menu)
{
    if (!ambience_active)
    {
        ambience_active = true;

		// Ambient wind

		ambience_id = audio_play_sound(
		    snd_menu_ambience, 5, false
		);

        audio_sound_gain(ambience_id, 0, 0);

        audio_sound_gain(
            ambience_id,
            ambience_volume,
            3000
        );

        // Clock ticking

        ticking_id = audio_play_sound(
            snd_menu_ticking, 5, true
        );

        audio_sound_gain(ticking_id, 0, 0);

        audio_sound_gain(
            ticking_id,
            ticking_volume,
            2000
        );

        whisper_timer = random_range(
            whisper_interval_min,
            whisper_interval_max
        );
    }

    // ====================================
    // RANDOM HORROR WHISPER
    // ====================================

    whisper_timer -= _dt;

    if (whisper_timer <= 0)
    {
        if (whisper_id != -1)
        {
            audio_stop_sound(whisper_id);
        }

        whisper_id = audio_play_sound(
            snd_menu_whisper, 6, false
        );

        audio_sound_gain(
            whisper_id,
            whisper_volume,
            0
        );

        whisper_timer = random_range(
            whisper_interval_min,
            whisper_interval_max
        );
    }
}

// ========================================
// STOP AMBIENCE WHEN LEAVING MAIN MENU
// ========================================

else if (ambience_active)
{
    ambience_active = false;

    if (ambience_id != -1)
    {
        audio_stop_sound(ambience_id);
    }

    if (ticking_id != -1)
    {
        audio_stop_sound(ticking_id);
    }

    if (whisper_id != -1)
    {
        audio_stop_sound(whisper_id);
    }

    ambience_id = -1;
    ticking_id = -1;
    whisper_id = -1;
}
