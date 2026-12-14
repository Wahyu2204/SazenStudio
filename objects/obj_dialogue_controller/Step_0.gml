
// ========================================
// DIALOGUE CONTROLLER - STEP
// ========================================


// ========================================
// DIALOGUE STATE GUARD
// ========================================

if (!global.dialogue_active)
{
    exit;
}

if (global.game_paused ||
    global.pause_menu_active)
{
    exit;
}


// ========================================
// DELTA TIME
// ========================================

var _dt = clamp(
    delta_time / 1000000,
    0,
    0.05
);

input_delay = max(0, input_delay - _dt);


// ========================================
// INPUT HANDLING
// ========================================

var _confirm = keyboard_check_pressed(vk_space);
var _choice_confirm = keyboard_check_pressed(global.control_keys[5]);

var _up =
    keyboard_check_pressed(ord("W")) ||
    keyboard_check_pressed(vk_up);

var _down =
    keyboard_check_pressed(ord("S")) ||
    keyboard_check_pressed(vk_down);


// ========================================
// DIALOGUE CHOICE HANDLING
// ========================================

if (choice_active)
{
    var _count = array_length(choice_options);

    // Validate Choice Options

    if (_count <= 0)
    {
        show_debug_message(
            "[DIALOGUE] Empty choice options."
        );

        dialogue_index++;

        if (dialogue_index < array_length(dialogue_lines))
        {
            scr_dialogue_load_line();
        }
        else
        {
            scr_dialogue_end();
        }

        exit;
    }

    choice_index = clamp(
        choice_index,
        0,
        _count - 1
    );

    if (input_delay > 0)
    {
        exit;
    }


    // Navigate Up

    if (_up && !_down)
    {
        choice_index =
            (choice_index - 1 + _count) mod _count;
    }


    // Navigate Down

    if (_down && !_up)
    {
        choice_index =
            (choice_index + 1) mod _count;
    }


    // Confirm Selected Choice

    if (_choice_confirm)
    {
        var _selected = choice_options[choice_index];

        dialogue_lines[dialogue_index] = {
            character: "Baskara",
            emotion: "sad",
            text: _selected
        };

        scr_dialogue_load_line();
    }

    exit;
}


// ========================================
// TYPEWRITER EFFECT
// ========================================

var _length = string_length(current_text);

if (!text_finished)
{
    visible_characters = min(
        _length,
        visible_characters + typewriter_speed * _dt
    );

    if (visible_characters >= _length)
    {
        visible_characters = _length;
        text_finished = true;
    }
}


// ========================================
// ADVANCE DIALOGUE
// ========================================

if (input_delay <= 0 && _confirm)
{
    // Instantly Reveal Current Dialogue

    if (!text_finished)
    {
        visible_characters = _length;
        text_finished = true;

        input_delay = 0.15;

        exit;
    }


    // Move To Next Dialogue

    dialogue_index++;

    if (dialogue_index < array_length(dialogue_lines))
    {
        scr_dialogue_load_line();
    }
    else
    {
        scr_dialogue_end();
    }
}
