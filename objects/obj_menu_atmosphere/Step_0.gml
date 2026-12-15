
var _dt = min(delta_time / 1000000, 0.05);

atmosphere_time += _dt;
dust_time += _dt;

// ========================================
// RANDOM LIGHT FLICKERING
// ========================================

if (!flicker_active)
{
    flicker_timer -= _dt;

    if (flicker_timer <= 0)
    {
        flicker_active = true;
        flicker_duration = random_range(0.3, 0.8);
    }
}
else
{
    flicker_duration -= _dt;

    flicker_alpha = random_range(0.05, 0.30);

    if (flicker_duration <= 0)
    {
        flicker_active = false;
        flicker_alpha = 0;

        flicker_timer = random_range(8, 20);
    }
}

// ========================================
// RED LIGHT BREATHING
// ========================================

red_light_alpha = 0.03 +
    sin(atmosphere_time * red_light_speed) * 0.02;

// ========================================
// DARK ATMOSPHERE
// ========================================

dark_alpha = 0.03 +
    sin(atmosphere_time * 0.4) * 0.02;

// ========================================
// FLOATING DUST MOVEMENT
// ========================================

for (var i = 0; i < dust_count; i++)
{
    var _p = dust_particles[i];

    _p.px += (
        _p.speed_x +
        sin(dust_time * _p.frequency + _p.phase) * 8
    ) * _dt * dust_speed_multiplier;

    _p.py +=
        _p.speed_y * _dt * dust_speed_multiplier;

    // Horizontal wrapping
    if (_p.px < -10)
    {
        _p.px = dust_width + 10;
    }

    if (_p.px > dust_width + 10)
    {
        _p.px = -10;
    }

    // Respawn from bottom
    if (_p.py < -10)
    {
        _p.py = dust_height + 10;
        _p.px = random(dust_width);
    }
}
