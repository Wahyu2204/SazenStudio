
// ========================================
// OPENING CONTROLLER - STEP
// ========================================

if (opening_finished) exit;

var _dt = delta_time / 1000000;

// FINISH CHECK
if (stage >= array_length(stages))
{
    finish_opening();
    exit;
}

var _scene = stages[stage];

// ========================================
// VIDEO SCENE
// ========================================

if (_scene.type == "video")
{
    if (!video_started)
    {
        video_open(_scene.file);
        video_enable_loop(false);

        video_started = true;
        video_timer = 0;

        exit;
    }

    video_timer += _dt;

    // SKIP INDICATOR FADE
    skip_alpha = clamp(
        (video_timer - skip_delay)
        / skip_fade_duration,
        0,
        1
    );

    // SKIP VIDEO
    if (video_timer >= skip_delay
        && keyboard_check_pressed(ord("E")))
    {
        finish_opening();
        exit;
    }

    // VIDEO FINISHED
    if (video_timer >= 1
        && video_get_status() == video_status_closed)
    {
        finish_opening();
        exit;
    }

    exit;
}

// ========================================
// LOGO SCENE
// ========================================

scene_timer += _dt;

var _duration = _scene.time;

var _fade_in =
    scene_timer / fade_in_duration;

var _fade_out =
    (_duration - scene_timer)
    / fade_out_duration;

scene_alpha = clamp(
    min(_fade_in, _fade_out),
    0,
    1
);

// NEXT SCENE
if (scene_timer >= _duration)
{
    next_stage();
}
