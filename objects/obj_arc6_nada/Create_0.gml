
// ========================================
// NADA - CREATE EVENT
// ========================================


// ========================================
// CHARACTER CONFIGURATION
// ========================================

character_scale = 0.75;

facing = -1;
sprite_native_facing = -1;


// ========================================
// SPRITE CONFIGURATION
// ========================================

sprite_index = spr_nada_idle;

image_index = 0;
image_speed = 1;

image_blend = c_white;


// ========================================
// CHARACTER SCALE & DIRECTION
// ========================================

image_xscale =
    facing *
    sprite_native_facing *
    character_scale;

image_yscale = character_scale;
