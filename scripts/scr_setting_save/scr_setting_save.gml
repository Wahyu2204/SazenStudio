function settings_save() {

    ini_open("settings.ini");

    // AUDIO
    ini_write_real(
        "Audio", "master",
        global.master_volume
    );

    ini_write_real(
        "Audio", "music",
        global.music_volume
    );

    ini_write_real(
        "Audio", "sfx",
        global.sfx_volume
    );

    // DISPLAY
    ini_write_real(
        "Display", "resolution",
        global.resolution_index
    );

    ini_write_real(
        "Display", "fullscreen",
        global.display_fullscreen
    );

    // CONTROL
    for (var i = 0; i < 6; i++) {

        ini_write_real(
            "Control",
            "key_" + string(i),
            global.control_keys[i]
        );
    }

    ini_close();
}