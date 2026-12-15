
// ========================================
// DELTA TIME
// ========================================

var _dt = min(delta_time / 1000000, 0.05);


// ========================================
// POPUP FADE ANIMATION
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
// PREVIOUS SELECTION
// ========================================

var _previous = exit_selected;


// ========================================
// KEYBOARD NAVIGATION
// ========================================

if (keyboard_check_pressed(vk_left)
    || keyboard_check_pressed(ord("A")))
{
    exit_selected = 0;
}

if (keyboard_check_pressed(vk_right)
    || keyboard_check_pressed(ord("D")))
{
    exit_selected = 1;
}


// ========================================
// MOUSE NAVIGATION
// ========================================

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

var _hover = -1;

for (var i = 0; i < 2; i++)
{
    var _bx = (i == 0) ? yes_x : no_x;

    if (point_in_rectangle(
        _mx,
        _my,
        _bx - button_width / 2,
        button_y - button_height / 2,
        _bx + button_width / 2,
        button_y + button_height / 2
    ))
    {
        _hover = i;
    }
}


// ========================================
// UPDATE MOUSE SELECTION
// ========================================

if (_mx != mouse_last_x || _my != mouse_last_y)
{
    if (_hover != -1)
    {
        exit_selected = _hover;
    }
}

mouse_last_x = _mx;
mouse_last_y = _my;


// ========================================
// HOVER SOUND
// ========================================

if (exit_selected != _previous)
{
    var _snd = audio_play_sound(
        snd_menu_hover,
        10,
        false
    );

    audio_sound_gain(
        _snd,
        hover_volume,
        0
    );
}


// ========================================
// CONFIRM INPUT
// ========================================

var _confirm = keyboard_check_pressed(vk_enter);

if (mouse_check_button_pressed(mb_left))
{
    if (_hover != -1)
    {
        exit_selected = _hover;
        _confirm = true;
    }
}


// ========================================
// CONFIRM SELECTION
// ========================================

if (_confirm)
{
    var _snd = audio_play_sound(
        snd_menu_click,
        10,
        false
    );

    audio_sound_gain(
        _snd,
        click_volume,
        0
    );

    // YES

    if (exit_selected == 0)
    {
        game_end();
    }

    // NO

    else
    {
        popup_closing = true;
    }

    exit;
}


// ========================================
// ESCAPE / BACK
// ========================================

if (keyboard_check_pressed(vk_escape))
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
}
