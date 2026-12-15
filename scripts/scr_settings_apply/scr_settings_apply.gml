function scr_settings_apply()
{
    // MASTER VOLUME
    audio_master_gain(global.master_volume);

    // DISPLAY MODE
    window_set_fullscreen(global.fullscreen);

    // WINDOWED RESOLUTION
    if (!global.fullscreen)
    {
        var _res = global.resolutions[
            global.resolution_index
        ];

        window_set_size(_res[0], _res[1]);
        window_center();
    }
}