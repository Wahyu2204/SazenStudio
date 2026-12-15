
// ========================================
// DARK ATMOSPHERE
// ========================================

draw_set_color(c_black);
draw_set_alpha(dark_alpha);

draw_rectangle(
    0, 0,
    dust_width,
    dust_height,
    false
);

// ========================================
// RED WINDOW LIGHT
// ========================================

draw_set_alpha(red_light_alpha);

draw_circle_color(
    1800,
    350,
    650,
    make_color_rgb(180, 25, 15),
    c_black,
    false
);

// ========================================
// LIGHT FLICKERING
// ========================================

if (flicker_active)
{
    draw_set_alpha(flicker_alpha);

    draw_circle_color(
        light_x,
        light_y,
        250,
        c_black,
        make_color_rgb(35, 20, 15),
        false
    );
}

// ========================================
// FLOATING DUST
// ========================================

for (var i = 0; i < dust_count; i++)
{
    var _p = dust_particles[i];

    var _pulse = 0.75 + sin(
        dust_time * _p.frequency + _p.phase
    ) * 0.25;

    draw_set_color(_p.tint);

    // Soft outer glow
    draw_set_alpha(_p.alpha * _pulse * 0.15);

    draw_circle(
        _p.px,
        _p.py,
        _p.size * 2.5,
        false
    );

    // Main dust particle
    draw_set_alpha(_p.alpha * _pulse);

    draw_circle(
        _p.px,
        _p.py,
        _p.size,
        false
    );
}

// ========================================
// RESET DRAW STATE
// ========================================

draw_set_alpha(1);
draw_set_color(c_white);
