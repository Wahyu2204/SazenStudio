
// ========================================
// PAUSE MENU - STEP EVENT
// ECHOES OF THE TICKING MIND
// ========================================

// ========================================
// GUI RESOLUTION PROTECTION
// ========================================

if (display_get_gui_width() != gui_width ||
    display_get_gui_height() != gui_height)
{
    display_set_gui_size(
        gui_width,
        gui_height
    );
}

// ========================================
// 1. DELTA TIME
// ========================================

var _dt = min(delta_time / 1000000, 0.05);

// Wait until the first gameplay frame has been captured.
if (!pause_frozen) exit;


// ========================================
// 2. POPUP ANIMATION
// ========================================

var _popup_target = popup_closing ? 0 : 1;

popup_alpha = lerp(
    popup_alpha,
    _popup_target,
    1 - exp(-popup_speed * _dt)
);


// ========================================
// 3. CLOSING STATE
// ========================================

if (popup_closing) {

    if (popup_alpha <= 0.01) {

        instance_destroy();
        exit;
    }

    exit;
}


// ========================================
// 4. SELECTION INDICATOR ANIMATION
// ========================================

indicator_target_y =
    button_start_y
    + selected_button * button_spacing;

indicator_y = lerp(
    indicator_y,
    indicator_target_y,
    1 - exp(-indicator_speed * _dt)
);


// ========================================
// 5. BUTTON GLOW ANIMATION
// ========================================

for (var i = 0; i < menu_count; i++) {

    var _target_glow =
        (selected_button == i) ? 1 : 0;

    button_glow[i] = lerp(
        button_glow[i],
        _target_glow,
        1 - exp(-button_glow_speed * _dt)
    );
}


// ========================================
// 6. CHILD POPUP INPUT PROTECTION
// ========================================

if (instance_exists(obj_menu_settings)
    || instance_exists(obj_pause_confirm)) {

    hover_button = -1;

    last_mouse_x = device_mouse_x_to_gui(0);
    last_mouse_y = device_mouse_y_to_gui(0);

    exit;
}

// ========================================
// 7. CONFIRMED ACTION PROCESSING
// ========================================

if (confirmed_action != -1) {

    var _action = confirmed_action;

    confirmed_action = -1;

    transition_action = _action;
    transition_alpha = 0;
    transition_active = true;
}


// ========================================
// 7.1 TRANSITION PROCESSING
// ========================================

if (transition_active) {

    transition_alpha = min(
        1,
        transition_alpha
        + _dt / max(transition_duration, 0.001)
    );

    if (transition_alpha >= 1) {

        var _target_action = transition_action;

        transition_active = false;
        transition_action = -1;

        switch (_target_action) {

            // ============================
            // RESTART CHAPTER
            // ============================

            case 0:

                pause_release();

                arc_restart_to_gameplay(false);

                instance_destroy();

                exit;


            // ============================
            // EXIT TO MAIN MENU
            // ============================

            case 1:

                // Release frozen gameplay
                pause_release();

                // Clear gameplay locks
                global.game_paused = false;
                global.pause_menu_active = false;
                global.item_popup_active = false;
                global.shake_lock = false;

                // Stop previous gameplay audio
                audio_stop_all();

                // Return to Main Menu
                room_goto(Main_Menu);

                // Destroy pause controller
                instance_destroy();

                exit;
        }
    }

    // Block all input during transition
    exit;
}


// ========================================
// 8. INPUT DELAY
// ========================================

if (skip_input > 0) {

    skip_input--;

    last_mouse_x = device_mouse_x_to_gui(0);
    last_mouse_y = device_mouse_y_to_gui(0);

    exit;
}


if (input_delay > 0) {

    input_delay = max(0, input_delay - _dt);

    last_mouse_x = device_mouse_x_to_gui(0);
    last_mouse_y = device_mouse_y_to_gui(0);

    exit;
}


// ========================================
// 9. PREVIOUS SELECTION
// ========================================

previous_selected = selected_button;


// ========================================
// 10. KEYBOARD NAVIGATION
// ========================================

var _up = keyboard_check_pressed(ord("W"))
       || keyboard_check_pressed(vk_up);

var _down = keyboard_check_pressed(ord("S"))
         || keyboard_check_pressed(vk_down);

var _keyboard_navigation = false;


if (_up && !_down) {

    selected_button =
        (selected_button - 1 + menu_count)
        mod menu_count;

    _keyboard_navigation = true;
}


if (_down && !_up) {

    selected_button =
        (selected_button + 1)
        mod menu_count;

    _keyboard_navigation = true;
}


// ========================================
// 11. MOUSE POSITION
// ========================================

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

mouse_moved =
    abs(_mx - last_mouse_x) > 0.5
    || abs(_my - last_mouse_y) > 0.5;

last_mouse_x = _mx;
last_mouse_y = _my;


// ========================================
// 12. MOUSE HOVER DETECTION
// ========================================

hover_button = -1;

for (var i = 0; i < menu_count; i++) {

    var _button = buttons[i];

    if (point_in_rectangle(
        _mx,
        _my,
        _button[0],
        _button[1],
        _button[2],
        _button[3]
    )) {

        hover_button = i;
        break;
    }
}


if (mouse_moved
    && !_keyboard_navigation
    && hover_button >= 0) {

    selected_button = hover_button;
}


// ========================================
// 13. CANCEL / RESUME INPUT
// ========================================

if (keyboard_check_pressed(vk_escape)) {

    if (hover_sound_id != -1) {

        if (audio_is_playing(hover_sound_id)) {

            audio_stop_sound(hover_sound_id);
        }
    }

    back_sound_id = audio_play_sound(
        snd_menu_back,
        10,
        false
    );

    audio_sound_gain(
        back_sound_id,
        back_volume,
        0
    );

    popup_closing = true;

    exit;
}


// ========================================
// 14. CONFIRM INPUT
// ========================================

var _confirm = false;


if (mouse_check_button_pressed(mb_left)) {

    if (hover_button >= 0) {

        selected_button = hover_button;
        _confirm = true;
    }
}


if (keyboard_check_pressed(vk_enter)) {

    _confirm = true;
}


// ========================================
// 15. HOVER SOUND
// ========================================

if (selected_button != previous_selected
    && !_confirm) {

    if (hover_sound_id != -1) {

        if (audio_is_playing(hover_sound_id)) {

            audio_stop_sound(hover_sound_id);
        }
    }

    hover_sound_id = audio_play_sound(
        snd_menu_hover,
        10,
        false
    );

    audio_sound_gain(
        hover_sound_id,
        hover_volume,
        0
    );
}


// ========================================
// 16. EXECUTE SELECTED MENU
// ========================================

if (_confirm) {

    // Stop previous hover sound
    if (hover_sound_id != -1) {

        if (audio_is_playing(hover_sound_id)) {

            audio_stop_sound(hover_sound_id);
        }
    }


    // Stop previous click sound
    if (click_sound_id != -1) {

        if (audio_is_playing(click_sound_id)) {

            audio_stop_sound(click_sound_id);
        }
    }


    // Play confirmation sound
    click_sound_id = audio_play_sound(
        snd_menu_click,
        10,
        false
    );

    audio_sound_gain(
        click_sound_id,
        click_volume,
        0
    );


    switch (selected_button) {

        // --------------------------------
        // RESUME
        // --------------------------------

        case 0:

            popup_closing = true;

            exit;


        // --------------------------------
        // RESTART CONFIRMATION
        // --------------------------------

        case 1:

            instance_create_depth(
                0,
                0,
                -2000,
                obj_pause_confirm,
                {
                    confirm_mode: 0,
                    pause_owner: id
                }
            );

            exit;


        // --------------------------------
        // SETTINGS
        // --------------------------------

		// --------------------------------
		// SETTINGS
		// --------------------------------

		case 2:

		    instance_create_depth(
		        0,
		        0,
		        -1500,
		        obj_menu_settings,
		        {
		            overlay: true,
		            settings_owner: id
		        }
		    );

		    exit;


        // --------------------------------
        // EXIT CONFIRMATION
        // --------------------------------

        case 3:

            instance_create_depth(
                0,
                0,
                -2000,
                obj_pause_confirm,
                {
                    confirm_mode: 1,
                    pause_owner: id
                }
            );

            exit;
    }
}
