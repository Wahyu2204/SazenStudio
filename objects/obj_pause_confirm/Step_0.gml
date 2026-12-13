
// ========================================
// PAUSE CONFIRMATION - STEP EVENT
// ECHOES OF THE TICKING MIND
// ========================================


// ========================================
// 1. DELTA TIME
// ========================================

var _dt = min(delta_time / 1000000, 0.05);


// ========================================
// 2. PARENT INSTANCE VALIDATION
// ========================================

if (!instance_exists(pause_owner)) {

    instance_destroy();
    exit;
}


// ========================================
// 3. POPUP ANIMATION
// ========================================

var _target_alpha = popup_closing ? 0 : 1;

popup_alpha = lerp(
    popup_alpha,
    _target_alpha,
    1 - exp(-popup_speed * _dt)
);


// ========================================
// 4. BUTTON GLOW ANIMATION
// ========================================

for (var i = 0; i < 2; i++) {

    var _target_glow =
        (selected_button == i) ? 1 : 0;

    button_glow[i] = lerp(
        button_glow[i],
        _target_glow,
        1 - exp(-button_glow_speed * _dt)
    );
}


// ========================================
// 5. CLOSE POPUP
// ========================================

if (popup_closing) {

    if (popup_alpha <= 0.01) {

        // Protect parent from forwarded input
        pause_owner.skip_input = 2;

        // Send confirmation result to parent
        if (confirmed) {

            pause_owner.confirmed_action =
                confirm_mode;
        }

        instance_destroy();
        exit;
    }

    exit;
}


// ========================================
// 6. INPUT DELAY
// ========================================

if (input_delay > 0) {

    input_delay = max(
        0,
        input_delay - _dt
    );

    last_mouse_x = device_mouse_x_to_gui(0);
    last_mouse_y = device_mouse_y_to_gui(0);

    exit;
}


// ========================================
// 7. PREVIOUS SELECTION
// ========================================

previous_selected = selected_button;


// ========================================
// 8. KEYBOARD NAVIGATION
// ========================================

var _left = keyboard_check_pressed(vk_left)
         || keyboard_check_pressed(ord("A"));

var _right = keyboard_check_pressed(vk_right)
          || keyboard_check_pressed(ord("D"));

var _keyboard_navigation = false;


if (_left && !_right) {

    selected_button = 0;
    _keyboard_navigation = true;
}


if (_right && !_left) {

    selected_button = 1;
    _keyboard_navigation = true;
}


// ========================================
// 9. MOUSE POSITION
// ========================================

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

mouse_moved =
    abs(_mx - last_mouse_x) > 0.5
    || abs(_my - last_mouse_y) > 0.5;

last_mouse_x = _mx;
last_mouse_y = _my;


// ========================================
// 10. MOUSE HOVER DETECTION
// ========================================

hover_button = -1;

for (var i = 0; i < 2; i++) {

    var _bx = button_positions[i];

    if (point_in_rectangle(
        _mx,
        _my,
        _bx - button_width * 0.5,
        button_y - button_height * 0.5,
        _bx + button_width * 0.5,
        button_y + button_height * 0.5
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
// 11. ESCAPE / CANCEL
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

    confirmed = false;
    popup_closing = true;

    exit;
}


// ========================================
// 12. CONFIRM INPUT
// ========================================

var _confirm = keyboard_check_pressed(vk_enter);


if (mouse_check_button_pressed(mb_left)) {

    if (hover_button >= 0) {

        selected_button = hover_button;
        _confirm = true;
    }
}


// ========================================
// 13. HOVER SOUND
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
// 14. EXECUTE CONFIRMATION
// ========================================

if (_confirm) {

    if (hover_sound_id != -1) {

        if (audio_is_playing(hover_sound_id)) {

            audio_stop_sound(hover_sound_id);
        }
    }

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


    // YES = Confirm action
    // NO  = Cancel action

    confirmed = (selected_button == 0);

    popup_closing = true;

    exit;
}
