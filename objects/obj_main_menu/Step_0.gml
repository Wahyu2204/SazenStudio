
var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();

// =====================================
// POSISI MOUSE BERDASARKAN GUI FULLSCREEN
// =====================================

var img_mx = device_mouse_x_to_gui(0) / gui_w;
var img_my = device_mouse_y_to_gui(0) / gui_h;

// =====================================
// DETEKSI HOVER TOMBOL
// =====================================

hover_button = -1;

for (var i = 0; i < array_length(buttons); i++) {

    var b = buttons[i];

    if (
        img_mx >= b[0] &&
        img_mx <= b[2] &&
        img_my >= b[1] &&
        img_my <= b[3]
    ) {

        hover_button = i;
        break;
    }
}

// Matikan hover jika popup Exit muncul
if (instance_exists(obj_exit_confirm)) {
    hover_button = -1;
}

// =====================================
// INTERAKSI TOMBOL MAIN MENU
// =====================================

if (
    mouse_check_button_pressed(mb_left) &&
    !instance_exists(obj_exit_confirm)
) {

    switch (hover_button) {

        case 0:
            // START
            game_reset_all();
            audio_stop_all();
            room_goto(ARC_1_Cutscene);
            break;

        case 1:
            // LOAD
            room_goto(Load_Menu);
            break;

        case 2:
            // GALLERY
            room_goto(Gallery_Menu);
            break;

        case 3:
            // COLLECTION
            room_goto(Collection_Menu);
            break;

        case 4:
            // SETTINGS
            room_goto(Setting_Menu);
            break;

        case 5:
            // CREDITS
            room_goto(Credits_Menu);
            break;

        case 6:
            // EXIT
            instance_create_depth(
                0, 0, -1000,
                obj_exit_confirm
            );
            break;
    }
}
