
// ========================================
// DELTA TIME
// ========================================

var _dt = min(delta_time / 1000000, 0.05);


// ========================================
// POPUP FADE IN / FADE OUT
// ========================================

var _target = popup_closing ? 0 : 1;

popup_alpha = lerp(
    popup_alpha,
    _target,
    1 - exp(-popup_speed * _dt)
);


// ========================================
// CLOSE POPUP
// ========================================

if (popup_closing)
{
    if (popup_alpha <= 0.01)
    {
        instance_destroy();
    }

    exit;
}


// ========================================
// INPUT DELAY
// ========================================

input_delay -= _dt;

if (input_delay > 0)
{
    exit;
}


// ========================================
// PAUSE / RESUME AUTO SCROLL
// ========================================

if (keyboard_check_pressed(vk_space))
{
    scroll_paused = !scroll_paused;
}


// ========================================
// MANUAL SCROLL
// ========================================

var _manual = false;

// MOUSE WHEEL UP

if (mouse_wheel_up())
{
    scroll_position -= manual_scroll_speed;
    _manual = true;
}

// MOUSE WHEEL DOWN

if (mouse_wheel_down())
{
    scroll_position += manual_scroll_speed;
    _manual = true;
}

// ARROW UP

if (keyboard_check(vk_up))
{
    scroll_position -= 350 * _dt;
    _manual = true;
}

// ARROW DOWN

if (keyboard_check(vk_down))
{
    scroll_position += 350 * _dt;
    _manual = true;
}


// ========================================
// AUTO SCROLL
// ========================================

if (!scroll_paused
    && !scroll_finished
    && !_manual)
{
    scroll_position += scroll_speed * _dt;
}


// ========================================
// SCROLL BOUNDARIES
// ========================================

scroll_position = clamp(
    scroll_position,
    0,
    scroll_max
);

scroll_finished = (scroll_position >= scroll_max);


// ========================================
// MOUSE POSITION
// ========================================

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);


// ========================================
// BACK BUTTON VISUAL HOVER
// ========================================

back_hover = point_in_rectangle(
    _mx,
    _my,
    back_x - button_width / 2,
    back_y - button_height / 2,
    back_x + button_width / 2,
    back_y + button_height / 2
);


// ========================================
// BACK INPUT
// ========================================

var _back_pressed =
    keyboard_check_pressed(vk_escape)
    ||
    (
        back_hover
        && mouse_check_button_pressed(mb_left)
    );


// ========================================
// RETURN TO MAIN MENU
// ========================================

if (_back_pressed)
{
    var _snd = audio_play_sound(
        snd_menu_back,
        10,
        false
    );

    audio_sound_gain(
        _snd,
        back_volume,
        0
    );

    popup_closing = true;

    exit;
}
