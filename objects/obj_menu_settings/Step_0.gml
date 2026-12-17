// ========================================
// PARENT LIFECYCLE PROTECTION
// ========================================

if (room != settings_room)
{
    instance_destroy();
    exit;
}

if (overlay)
{
    if (!instance_exists(settings_owner))
    {
        instance_destroy();
        exit;
    }
}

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
// WINDOW RESIZE DELAY
// ========================================

if (resize_wait >= 0)
{
    resize_wait--;

    if (resize_wait == 0)
    {
        if (!global.display_fullscreen)
        {
            var _res = resolutions[
                global.resolution_index
            ];

            window_set_size(_res[0], _res[1]);

            center_wait = 12;
        }

        resize_wait = -1;
    }
}

if (center_wait >= 0)
{
    center_wait--;

    if (center_wait == 0)
    {
        window_center();
        center_wait = -1;
    }
}

// ========================================
// CLOSE POPUP
// ========================================

if (popup_closing)
{
    if (popup_alpha <= 0.01 &&
        resize_wait == -1 &&
        center_wait == -1)
    {
        if (instance_exists(settings_owner))
        {
            if (variable_instance_exists(
                settings_owner,
                "skip_input"
            ))
            {
                settings_owner.skip_input = 2;
            }
        }

        instance_destroy();
    }

    exit;
}

// ========================================
// INPUT DELAY
// ========================================

input_delay = max(0, input_delay - _dt);

if (input_delay > 0)
{
    exit;
}

// ========================================
// MOUSE INPUT
// ========================================

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

var _pressed = mouse_check_button_pressed(mb_left);
var _held = mouse_check_button(mb_left);
var _released = mouse_check_button_released(mb_left);

var _hover = -1;
var _clicked = false;

// ========================================
// CONTROL REBINDING
// ========================================

if (waiting_key != -1)
{
    if (keyboard_check_pressed(vk_escape))
    {
        waiting_key = -1;
    }
    else if (keyboard_check_pressed(vk_anykey))
    {
        var _key = keyboard_key;

        if (_key != vk_nokey &&
            _key != vk_escape &&
            _key != vk_anykey)
        {
            global.control_keys[waiting_key] = _key;

            waiting_key = -1;

            settings_save();

            var _snd = audio_play_sound(
                snd_menu_click, 10, false
            );

            audio_sound_gain(
                _snd, click_volume, 0
            );
        }
    }

    exit;
}

// ========================================
// ESCAPE / CLOSE SETTINGS
// ========================================

if (keyboard_check_pressed(vk_escape))
{
    var _snd = audio_play_sound(
        snd_menu_back, 10, false
    );

    audio_sound_gain(_snd, back_volume, 0);

    settings_save();

    popup_closing = true;
    slider_dragging = -1;

    exit;
}

// ========================================
// SETTINGS TAB NAVIGATION
// ========================================

for (var i = 0; i < 3; i++)
{
    var _tx = popup_x +
        (i - 1) * (tab_width + tab_spacing);

    if (point_in_rectangle(
        _mx, _my,
        _tx - tab_width / 2,
        tab_y - tab_height / 2,
        _tx + tab_width / 2,
        tab_y + tab_height / 2
    ))
    {
        _hover = i;

        if (_pressed && current_tab != i)
        {
            current_tab = i;
            slider_dragging = -1;

            _clicked = true;
        }
    }
}

// ========================================
// TAB 1: AUDIO SETTINGS
// ========================================

if (current_tab == 0)
{
    // Detect slider interaction

    for (var i = 0; i < 3; i++)
    {
        var _sy = slider_y +
            i * slider_spacing;

        if (point_in_rectangle(
            _mx, _my,
            slider_x - 15,
            _sy - 25,
            slider_x + slider_width + 15,
            _sy + 25
        ))
        {
            _hover = 10 + i;

            if (_pressed)
            {
                slider_dragging = i;
            }
        }
    }

    // Update volume

    if (slider_dragging != -1 &&
        (_held || _pressed))
    {
        var _value = clamp(
            (_mx - slider_x) / slider_width,
            0,
            1
        );

        // Volume precision: 1%

        _value = round(_value * 100) / 100;

        var _changed = false;

        switch (slider_dragging)
        {
            case 0:

                if (global.master_volume != _value)
                {
                    global.master_volume = _value;
                    _changed = true;
                }

                break;

            case 1:

                if (global.music_volume != _value)
                {
                    global.music_volume = _value;
                    _changed = true;
                }

                break;

            case 2:

                if (global.sfx_volume != _value)
                {
                    global.sfx_volume = _value;
                    _changed = true;
                }

                break;
        }

        if (_changed)
        {
            settings_apply_audio();
        }
    }

    // Save after releasing slider

    if (slider_dragging != -1 &&
        (_released || (!_held && !_pressed)))
    {
        slider_dragging = -1;

        settings_save();
    }
}

// ========================================
// TAB 2: DISPLAY SETTINGS
// ========================================

if (current_tab == 1)
{
    // Display mode buttons

    for (var i = 0; i < 2; i++)
    {
        var _bx = popup_x + 100 + i * 220;
        var _by = popup_y - 100;

        if (point_in_rectangle(
            _mx, _my,
            _bx - 105,
            _by - 30,
            _bx + 105,
            _by + 30
        ))
        {
            _hover = 20 + i;

            if (_pressed)
            {
                var _fullscreen = (i == 0);

                if (global.display_fullscreen !=
                    _fullscreen)
                {
                    global.display_fullscreen =
                        _fullscreen;

                    window_set_fullscreen(_fullscreen);

                    if (_fullscreen)
                    {
                        resize_wait = -1;
                        center_wait = -1;
                    }
                    else
                    {
                        resize_wait = 12;
                        center_wait = -1;
                    }

                    settings_save();

                    _clicked = true;
                }
            }
        }
    }

    // Windowed resolution selector

    if (!global.display_fullscreen)
    {
        var _rx = popup_x + 210;
        var _ry = popup_y + 30;

        var _res_count = array_length(resolutions);

        // Left arrow

        if (point_in_rectangle(
            _mx, _my,
            _rx - 210,
            _ry - 32,
            _rx - 140,
            _ry + 32
        ))
        {
            _hover = 30;

            if (_pressed)
            {
                global.resolution_index = (
                    global.resolution_index
                    - 1 + _res_count
                ) mod _res_count;

                resize_wait = 12;
                center_wait = -1;

                settings_save();

                _clicked = true;
            }
        }

        // Right arrow

        if (point_in_rectangle(
            _mx, _my,
            _rx + 140,
            _ry - 32,
            _rx + 210,
            _ry + 32
        ))
        {
            _hover = 31;

            if (_pressed)
            {
                global.resolution_index = (
                    global.resolution_index + 1
                ) mod _res_count;

                resize_wait = 12;
                center_wait = -1;

                settings_save();

                _clicked = true;
            }
        }
    }
}

// ========================================
// TAB 3: CONTROL REBINDING
// ========================================

if (current_tab == 2)
{
    for (var i = 0;
        i < array_length(control_names);
        i++)
    {
        var _cy = control_y +
            i * control_spacing;

        if (point_in_rectangle(
            _mx, _my,
            control_x - control_width / 2,
            _cy - control_height / 2,
            control_x + control_width / 2,
            _cy + control_height / 2
        ))
        {
            _hover = 50 + i;

            if (_pressed)
            {
                waiting_key = i;

                _clicked = true;
            }
        }
    }
}

// ========================================
// RESET DEFAULT SETTINGS
// ========================================

if (point_in_rectangle(
    _mx, _my,
    reset_x - button_width / 2,
    button_y - button_height / 2,
    reset_x + button_width / 2,
    button_y + button_height / 2
))
{
    _hover = 40;

    if (_pressed)
    {
        // Reset audio

        global.master_volume = 1;
        global.music_volume = 1;
        global.sfx_volume = 1;

        // Reset display

        global.display_fullscreen = true;
        global.resolution_index = 4;

        window_set_fullscreen(true);

        resize_wait = -1;
        center_wait = -1;

        // Reset controls

        global.control_keys = [
            ord("A"),
            ord("D"),
            vk_left,
            vk_right,
            vk_space,
            ord("E")
        ];

        // Reset interaction state

        waiting_key = -1;
        slider_dragging = -1;

        // Apply and save

        settings_apply_audio();
        settings_save();

        current_tab = 0;

        _clicked = true;
    }
}

// ========================================
// BACK BUTTON
// ========================================

if (point_in_rectangle(
    _mx, _my,
    back_x - button_width / 2,
    button_y - button_height / 2,
    back_x + button_width / 2,
    button_y + button_height / 2
))
{
    _hover = 41;

    if (_pressed)
    {
        var _snd = audio_play_sound(
            snd_menu_back, 10, false
        );

        audio_sound_gain(_snd, back_volume, 0);

        settings_save();

        popup_closing = true;
        slider_dragging = -1;

        exit;
    }
}

// ========================================
// HOVER SOUND
// ========================================

if (_hover != hover_previous)
{
    if (_hover != -1 && slider_dragging == -1)
    {
        if (hover_audio_id != -1)
        {
            audio_stop_sound(hover_audio_id);
        }

        hover_audio_id = audio_play_sound(
            snd_menu_hover, 10, false
        );

        audio_sound_gain(
            hover_audio_id,
            hover_volume,
            0
        );
    }

    hover_previous = _hover;
}

// ========================================
// CLICK SOUND
// ========================================

if (_clicked)
{
    if (click_audio_id != -1)
    {
        audio_stop_sound(click_audio_id);
    }

    click_audio_id = audio_play_sound(
        snd_menu_click, 10, false
    );

    audio_sound_gain(
        click_audio_id,
        click_volume,
        0
    );
}
