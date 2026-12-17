
// ========================================
// NADA - STEP EVENT
// ========================================


// ========================================
// SAFE PAUSE GUARD
// ========================================

if (variable_global_exists("game_paused"))
{
    if (global.game_paused)
    {
        exit;
    }
}

if (variable_global_exists("pause_menu_active"))
{
    if (global.pause_menu_active)
    {
        exit;
    }
}


// ========================================
// FIND BASKARA
// ========================================

var _baskara = instance_find(
    obj_arc6_player, 0
);


// ========================================
// FACE BASKARA
// ========================================

if (instance_exists(_baskara))
{
    var _direction = sign(_baskara.x - x);

    if (_direction != 0)
    {
        facing = _direction;
    }
}


// ========================================
// APPLY FACING DIRECTION
// ========================================

image_xscale =
    facing *
    sprite_native_facing *
    character_scale;

image_yscale = character_scale;
