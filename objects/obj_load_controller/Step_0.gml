
// ========================================
// DELTA TIME
// ========================================

var _dt = min(delta_time / 1000000, 0.05);

// ========================================
// FADE IN
// ========================================

fade_in_alpha = max(
    0,
    fade_in_alpha - _dt / fade_in_duration
);

// ========================================
// ROOM TRANSITION
// ========================================

if (transition_active)
{
    transition_alpha = min(
        1,
        transition_alpha + _dt / transition_duration
    );

    if (transition_alpha >= 1)
    {
        if (transition_arc == -1)
        {
            room_goto(Main_Menu);
        }
        else
		{
		    if (!load_arc(transition_arc))
		    {
		        transition_active = false;
		        transition_alpha = 0;
		        transition_arc = -1;

		        msg = "Unable to load this chapter.";
		        msg_timer = msg_duration;
		    }
		}
    }

    exit;
}

// ========================================
// STATUS MESSAGE TIMER
// ========================================

msg_timer = max(0, msg_timer - _dt);

// ========================================
// INPUT DELAY
// ========================================

input_delay = max(0, input_delay - _dt);

if (input_delay > 0) exit;

// ========================================
// MOUSE INPUT
// ========================================

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

var _mouse_moved = (
    _mx != mouse_last_x ||
    _my != mouse_last_y
);

var _mouse_pressed =
    mouse_check_button_pressed(mb_left);

mouse_last_x = _mx;
mouse_last_y = _my;

// ========================================
// CARD HOVER DETECTION
// ========================================

hover_arc = -1;

for (var i = 0; i < arc_count; i++)
{
    var _card = cards[i];

    if (point_in_rectangle(
        _mx, _my,
        _card.x1, _card.y1,
        _card.x2, _card.y2
    ))
    {
        hover_arc = i;
        break;
    }
}

if (hover_arc != -1 &&
    (_mouse_moved || _mouse_pressed))
{
    selected_arc = hover_arc;
}

// ========================================
// KEYBOARD NAVIGATION
// ========================================

var _col = selected_arc mod grid_columns;
var _row = selected_arc div grid_columns;

if (
    keyboard_check_pressed(ord("A")) ||
    keyboard_check_pressed(vk_left)
)
{
    _col = (
        _col - 1 + grid_columns
    ) mod grid_columns;
}

if (
    keyboard_check_pressed(ord("D")) ||
    keyboard_check_pressed(vk_right)
)
{
    _col = (
        _col + 1
    ) mod grid_columns;
}

if (
    keyboard_check_pressed(ord("W")) ||
    keyboard_check_pressed(vk_up)
)
{
    _row = (
        _row - 1 + grid_rows
    ) mod grid_rows;
}

if (
    keyboard_check_pressed(ord("S")) ||
    keyboard_check_pressed(vk_down)
)
{
    _row = (
        _row + 1
    ) mod grid_rows;
}

selected_arc = clamp(
    _row * grid_columns + _col,
    0,
    arc_count - 1
);

// ========================================
// BACK BUTTON HOVER
// ========================================

back_hover = point_in_rectangle(
    _mx, _my,
    back_x - back_width / 2,
    back_y - back_height / 2,
    back_x + back_width / 2,
    back_y + back_height / 2
);

// ========================================
// HOVER SOUND
// ========================================

if (
    (previous_selected != -1 &&
     selected_arc != previous_selected) ||
    (back_hover && !back_hover_previous)
)
{
    if (hover_audio_id != -1)
    {
        audio_stop_sound(hover_audio_id);
    }

    hover_audio_id = audio_play_sound(
        snd_menu_hover,
        10,
        false,
        hover_volume
    );
}

previous_selected = selected_arc;
back_hover_previous = back_hover;

// ========================================
// BACK TO MAIN MENU
// ========================================

if (
    keyboard_check_pressed(vk_escape) ||
    (_mouse_pressed && back_hover)
)
{
    audio_play_sound(
        snd_menu_back,
        10,
        false,
        back_volume
    );

    start_transition(-1);

    exit;
}

// ========================================
// CONFIRM ARC SELECTION
// ========================================

var _confirm_keyboard =
    keyboard_check_pressed(vk_enter);

var _confirm_mouse =
    _mouse_pressed && hover_arc != -1;

if (_confirm_keyboard || _confirm_mouse)
{
    var _index = selected_arc;

    if (_confirm_mouse)
    {
        _index = hover_arc;
        selected_arc = _index;
    }

    // Play selection sound

    if (click_audio_id != -1)
    {
        audio_stop_sound(click_audio_id);
    }

    click_audio_id = audio_play_sound(
        snd_menu_click,
        10,
        false,
        click_volume
    );

    // ARC not implemented

    if (!available[_index])
    {
        msg = "This chapter is not available yet.";
        msg_timer = msg_duration;
    }

    // ARC locked

    else if (!unlocked[_index])
    {
        msg = "This chapter has not been unlocked.";
        msg_timer = msg_duration;
    }

    // ARC unlocked

    else
    {
        msg = "";
        msg_timer = 0;

        start_transition(_index + 1);

        exit;
    }
}

// ========================================
// CARD HIGHLIGHT ANIMATION
// ========================================

for (var i = 0; i < arc_count; i++)
{
    var _target = (i == selected_arc) ? 1 : 0;

    card_highlight[i] = lerp(
        card_highlight[i],
        _target,
        1 - exp(-card_anim_speed * _dt)
    );
}

// ========================================
// GLOW ANIMATION
// ========================================

glow_time += _dt;
