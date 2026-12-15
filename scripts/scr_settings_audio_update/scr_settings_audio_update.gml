function scr_settings_audio_update()
{
    // MASTER VOLUME
    audio_master_gain(global.master_volume);

    // UPDATE ACTIVE MAIN MENU AUDIO
    with (obj_menu_audio)
    {
        audio_sound_gain(
            bgm_id,
            bgm_volume * global.music_volume,
            100
        );

        audio_sound_gain(
            ambience_id,
            ambience_volume * global.sfx_volume,
            100
        );

        audio_sound_gain(
            ticking_id,
            ticking_volume * global.sfx_volume,
            100
        );

        if (whisper_id != -1)
        {
            if (audio_is_playing(whisper_id))
            {
                audio_sound_gain(
                    whisper_id,
                    whisper_volume * global.sfx_volume,
                    100
                );
            }
        }

        if (ash_audio_id != -1)
        {
            if (audio_is_playing(ash_audio_id))
            {
                audio_sound_gain(
                    ash_audio_id,
                    ash_volume * global.sfx_volume,
                    100
                );
            }
        }
    }
}