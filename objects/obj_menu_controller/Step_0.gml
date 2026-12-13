
// ========================================
// MAIN MENU CONTROLLER - STEP
// ========================================

var _dt = min(delta_time / 1000000, 0.05);

// ========================================
// ROOM TRANSITION
// ========================================

if (transition_active)
{
    transition_alpha = min(
        1,
        transition_alpha
        + _dt / transition_duration
    );

    if (transition_alpha >= 1)
    {
        room_goto(transition_target);
    }

    exit;
}

// ========================================
// LOCK INPUT WHEN POPUP IS ACTIVE
// ========================================

if (instance_exists(obj_menu_exit)
    || instance_exists(obj_menu_settings)
    || instance_exists(obj_menu_credit))
{
    exit;
}

// ========================================
// POPUP RETURN INPUT PROTECTION
// ========================================

if (skip_input > 0)
{
    skip_input--;

    mouse_last_x = device_mouse_x_to_gui(0);
    mouse_last_y = device_mouse_y_to_gui(0);

    exit;
}

// ========================================
// MOUSE INPUT
// ========================================

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

var _count = array_length(menu_items);

menu_hover = -1;

// ========================================
// HOVER DETECTION
// ========================================

for (var i = 0; i < _count; i++)
{
    var _y = menu_y + i * menu_spacing;

    if (point_in_rectangle(
        _mx,
        _my,
        menu_x - 20,
        _y - menu_height / 2,
        menu_x + menu_width,
        _y + menu_height / 2
    ))
    {
        menu_hover = i;
        break;
    }
}

// ========================================
// MOUSE NAVIGATION
// ========================================

if (_mx != mouse_last_x
    || _my != mouse_last_y)
{
    if (menu_hover != -1)
    {
        menu_selected = menu_hover;
    }
}

mouse_last_x = _mx;
mouse_last_y = _my;

// ========================================
// KEYBOARD NAVIGATION
// ========================================

if (keyboard_check_pressed(vk_up)
    || keyboard_check_pressed(ord("W")))
{
    menu_selected =
        (menu_selected - 1 + _count) mod _count;
}

if (keyboard_check_pressed(vk_down)
    || keyboard_check_pressed(ord("S")))
{
    menu_selected =
        (menu_selected + 1) mod _count;
}

// ========================================
// CONFIRM INPUT
// ========================================

var _confirm = keyboard_check_pressed(vk_enter);

if (mouse_check_button_pressed(mb_left))
{
    if (menu_hover != -1)
    {
        menu_selected = menu_hover;
        _confirm = true;
    }
}

// ========================================
// HOVER SOUND
// ========================================

if (menu_selected != previous_selected)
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

    previous_selected = menu_selected;
}

// ========================================
// MENU CONFIRMATION
// ========================================

if (_confirm)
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

    switch (menu_selected)
    {
        // NEW GAME

        case 0:

            game_reset_all();

            start_transition(ARC_1_Cutscene);

            break;

        // LOAD GAME

        case 1:

            start_transition(Load_Menu);

            break;

        // GALLERY

        case 2:

            start_transition(Gallery_Menu);

            break;

		// SETTINGS POPUP

		case 3:

		    instance_create_depth(
		        0, 0, -1000,
		        obj_menu_settings,
		        {
		            overlay: true,
		            settings_owner: id
		        }
		    );

		    break;

        // CREDITS

        case 4:

		if (!instance_exists(obj_menu_credit))
		{
		    instance_create_depth(
		        0,
		        0,
		        -1000,
		        obj_menu_credit
		    );
		}

            break;

	// EXIT CONFIRMATION

	case 5:

	    if (!instance_exists(obj_menu_exit))
	    {
	        instance_create_depth(
	            0,
	            0,
	            -1000,
	            obj_menu_exit
	        );
	    }

	    break;
    }
}

// ========================================
// INDICATOR ANIMATION
// ========================================

var _target_y =
    menu_y + menu_selected * menu_spacing;

indicator_y = lerp(
    indicator_y,
    _target_y,
    1 - exp(-indicator_speed * _dt)
);

// ========================================
// TEXT ANIMATION
// ========================================

for (var i = 0; i < _count; i++)
{
    var _target =
        (i == menu_selected)
        ? text_offset_max
        : 0;

    text_offset[i] = lerp(
        text_offset[i],
        _target,
        1 - exp(-text_anim_speed * _dt)
    );
}

// ========================================
// GLOW ANIMATION
// ========================================

glow_time += _dt;
