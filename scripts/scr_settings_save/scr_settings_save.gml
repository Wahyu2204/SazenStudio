function scr_settings_save()
{
    ini_open("settings.ini");

    // AUDIO SETTINGS
    ini_write_real(
        "Audio", "Master", global.master_volume
    );

    ini_write_real(
        "Audio", "Music", global.music_volume
    );

    ini_write_real(
        "Audio", "SFX", global.sfx_volume
    );

    // DISPLAY SETTINGS
    ini_write_real(
        "Display", "Fullscreen", global.fullscreen
    );

    ini_write_real(
        "Display", "Resolution", global.resolution_index
    );

    ini_close();
}