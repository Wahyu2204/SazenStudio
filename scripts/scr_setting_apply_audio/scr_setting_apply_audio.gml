function settings_apply_audio() {

    // Master Volume
    audio_set_master_gain(
        0,
        global.master_volume
    );

    // Music Volume
    audio_group_set_gain(
        audiogroup_music,
        global.music_volume,
        0
    );

    // SFX Volume
    audio_group_set_gain(
        audiogroup_sfx,
        global.sfx_volume,
        0
    );
}