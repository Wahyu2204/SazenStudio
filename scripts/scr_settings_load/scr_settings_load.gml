function scr_settings_load()
{
    ini_open("settings.ini");

    // AUDIO SETTINGS
    global.master_volume = clamp(
        ini_read_real("Audio", "Master", 1.0), 0, 1
    );

    global.music_volume = clamp(
        ini_read_real("Audio", "Music", 1.0), 0, 1
    );

    global.sfx_volume = clamp(
        ini_read_real("Audio", "SFX", 1.0), 0, 1
    );

    // DISPLAY SETTINGS
    global.fullscreen = ini_read_real(
        "Display", "Fullscreen", 1
    ) != 0;

    global.resolution_index = clamp(
        floor(ini_read_real("Display", "Resolution", 0)),
        0, 2
    );

    ini_close();

    // AVAILABLE RESOLUTIONS
    global.resolutions = [
        [1920, 1080],
        [1600, 900],
        [1280, 720]
    ];
}