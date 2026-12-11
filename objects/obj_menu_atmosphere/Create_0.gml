
// ========================================
// ATMOSPHERE CONFIGURATION
// ========================================

atmosphere_time = 0;

// Corridor light
light_x = 1045;
light_y = 390;

// Light flickering
flicker_timer = random_range(8, 20);
flicker_duration = 0;
flicker_active = false;
flicker_alpha = random_range(0.15, 0.65);

// Red window light
red_light_alpha = 0.03;
red_light_speed = 0.6;

// Dark atmosphere
dark_alpha = 0.03;

// ========================================
// FLOATING DUST CONFIGURATION
// ========================================

dust_width = 1920;
dust_height = 1080;

dust_count = 100;
dust_speed_multiplier = 2.0;
dust_particles = array_create(dust_count);

dust_time = 0;

// ========================================
// CREATE DUST PARTICLES
// ========================================

for (var i = 0; i < dust_count; i++)
{
    dust_particles[i] = {
        px: random(dust_width),
        py: random(dust_height),

        size: random_range(0.8, 2.5),

        speed_x: random_range(-12, 12),
        speed_y: random_range(-15, -3),

        alpha: random_range(0.10, 0.40),

        phase: random(2 * pi),
        frequency: random_range(0.3, 1.2),

        tint: choose(
            make_color_rgb(220, 210, 190),
            make_color_rgb(180, 170, 150),
            make_color_rgb(230, 180, 130)
        )
    };
}
