// ========================================
// PAUSE MENU
// ========================================

if (global.game_paused ||
    global.pause_menu_active) {
    exit;
}

if (keyboard_check_pressed(vk_escape)) {

    var _can_pause =
        can_move &&
        !global.dialogue_active &&
        !global.item_popup_active &&
        !global.shake_lock &&
        !instance_exists(obj_pause_menu);

    if (_can_pause) {

        instance_create_layer(
            0,
            0,
            layer,
            obj_pause_menu
        );

        exit;
    }
}

// Dialogue Freeze
if (global.dialogue_active) {

    if (!dialogue_frozen) {
        dialogue_saved_speed = image_speed;
        dialogue_frozen = true;
    }

    image_speed = 0;
    exit;
}

// Resume Gameplay
if (dialogue_frozen) {
    image_speed = dialogue_saved_speed;
    dialogue_frozen = false;
}

var _dt = min(delta_time / 1000000, 0.05);

// ========================================
// MOVEMENT INPUT
// ========================================

move_direction = 0;

if (can_move) {

    var _left =
        keyboard_check(global.control_keys[0]) ||
        keyboard_check(global.control_keys[2]);

    var _right =
        keyboard_check(global.control_keys[1]) ||
        keyboard_check(global.control_keys[3]);

    move_direction = _right - _left;
}

// Movement
x += move_direction * move_speed * _dt;

// Boundary
x = clamp(x, boundary_left, boundary_right);

// ========================================
// WALKING ANIMATION
// ========================================

if (move_direction != 0)
{
    facing = move_direction;

    if (sprite_index != spr_arc6_baskara_walk)
    {
        sprite_index = spr_arc6_baskara_walk;
        image_index = 0;
    }
}
else
{
    if (sprite_index != spr_baskara_idle)
    {
        sprite_index = spr_baskara_idle;
        image_index = 0;
    }
}


// ========================================
// FACING DIRECTION
// ========================================

image_xscale = facing * player_scale;
image_yscale = player_scale;