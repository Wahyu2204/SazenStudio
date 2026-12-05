function settings_init() {

    if (variable_global_exists("settings_loaded")) {
        if (global.settings_loaded) return;
    }

    // =====================================
    // DEFAULT AUDIO
    // =====================================

    global.master_volume = 1;
    global.music_volume = 1;
    global.sfx_volume = 1;

    // =====================================
    // DEFAULT DISPLAY
    // =====================================

    global.resolution_index = 4;
    global.display_fullscreen = true;

    // =====================================
    // DEFAULT CONTROL
    // =====================================

    // 0 = Left A
    // 1 = Right D
    // 2 = Left Arrow
    // 3 = Right Arrow
    // 4 = Attack
    // 5 = Interaction

    global.control_keys = [
        ord("A"),
        ord("D"),
        vk_left,
        vk_right,
        vk_space,
        ord("E")
    ];

    // =====================================
    // LOAD SETTINGS
    // =====================================

    ini_open("settings.ini");

    global.master_volume = clamp(
        ini_read_real("Audio", "master", 1), 0, 1
    );

    global.music_volume = clamp(
        ini_read_real("Audio", "music", 1), 0, 1
    );

    global.sfx_volume = clamp(
        ini_read_real("Audio", "sfx", 1), 0, 1
    );

    global.resolution_index = clamp(
        floor(ini_read_real("Display", "resolution", 4)),
        0, 4
    );

    global.display_fullscreen =
        ini_read_real("Display", "fullscreen", 1) == 1;

    for (var i = 0; i < 6; i++) {
        global.control_keys[i] = ini_read_real(
            "Control",
            "key_" + string(i),
            global.control_keys[i]
        );
    }

    ini_close();

	// =====================================
	// LOAD AUDIO GROUP
	// =====================================

	audio_group_load(audiogroup_music);
	audio_group_load(audiogroup_sfx);

    global.settings_loaded = true;

    // Terapkan audio
    settings_apply_audio();

    // Terapkan mode layar
    window_set_fullscreen(global.display_fullscreen);

    // Resolusi window
    if (!global.display_fullscreen) {

        var _widths  = [640, 960, 1280, 1600, 1920];
        var _heights = [360, 540, 720, 900, 1080];

        var _i = global.resolution_index;

        window_set_size(
            _widths[_i],
            _heights[_i]
        );
    }
}