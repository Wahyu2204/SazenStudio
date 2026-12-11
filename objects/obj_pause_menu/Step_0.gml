// Selama settings terbuka, pause menu diam
if (instance_exists(obj_menu_settings)) {
    hover_button = -1;
    exit;
}

// Lewati beberapa frame setelah settings ditutup
if (skip_input > 0) {
    skip_input--;
    exit;
}

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

hover_button = -1;
for (var i = 0; i < array_length(buttons); i++) {
    var b = buttons[i];
    if (point_in_rectangle(_mx, _my, b[0], b[1], b[2], b[3])) hover_button = i;
}

if (mouse_check_button_pressed(mb_left)) {

    switch (hover_button) {

        case 0:   // RESUME
            instance_destroy();
            break;

        case 1:   // RESTART
            instance_activate_all();

            if (instance_exists(obj_player) && audio_is_playing(obj_player.walk_sfx_id)) {
                audio_stop_sound(obj_player.walk_sfx_id);
            }

            global.game_paused = false;
            arc_restart_to_gameplay();
            break;

        case 2:   // SETTING
            instance_create_depth(0, 0, -1500, obj_menu_settings, { overlay: true });
            break;

        case 3:   // EXIT
            instance_activate_all();
            audio_stop_all();
            room_goto(Main_Menu);
            break;
    }
}

// ESC untuk Resume
if (keyboard_check_pressed(vk_escape)) {
    instance_destroy();
}