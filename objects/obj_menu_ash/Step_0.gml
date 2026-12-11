
var _dt = min(delta_time / 1000000, 0.05);

switch (ash_state)
{
    // ====================================
    // STATE 0: WAITING
    // ====================================

    case 0:

        ash_timer -= _dt;

        if (ash_timer <= 0)
        {
            ash_state = 1;
            ash_alpha = 0;

            // Stop previous sound
            if (ash_audio_id != -1)
            {
                audio_stop_sound(ash_audio_id);
            }

            // Appearance sound
            ash_audio_id = audio_play_sound(
                snd_menu_ash, 8, false
            );

            audio_sound_gain(
                ash_audio_id,
                ash_volume,
                0
            );
        }

        break;

    // ====================================
    // STATE 1: FADE IN
    // ====================================

    case 1:

        ash_alpha +=
            (_dt / ash_fade_in) * ash_max_alpha;

        if (ash_alpha >= ash_max_alpha)
        {
            ash_alpha = ash_max_alpha;
            ash_state = 2;

            ash_state_timer = random_range(
                ash_duration_min,
                ash_duration_max
            );
        }

        break;

    // ====================================
    // STATE 2: APPEARANCE
    // ====================================

    case 2:

        ash_state_timer -= _dt;

        if (ash_state_timer <= 0)
        {
            ash_state = 3;
        }

        break;

    // ====================================
    // STATE 3: FADE OUT
    // ====================================

    case 3:

        ash_alpha -=
            (_dt / ash_fade_out) * ash_max_alpha;

        if (ash_alpha <= 0)
        {
            ash_alpha = 0;
            ash_state = 0;

            ash_timer = random_range(
                ash_interval_min,
                ash_interval_max
            );
        }

        break;
}
