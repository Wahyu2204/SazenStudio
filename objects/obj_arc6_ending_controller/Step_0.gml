
// ========================================
// ARC 6 ENDING CONTROLLER - STEP
// ========================================

if (ending_finished) exit;

var _dt = clamp(
    delta_time / 1000000,
    0,
    0.05
);


// ========================================
// GUI SIZE GUARD
// ========================================

if (display_get_gui_width() != gui_width ||
    display_get_gui_height() != gui_height)
{
    display_set_gui_size(
        gui_width,
        gui_height
    );
}


// ========================================
// OPEN VIDEO
// ========================================

if (!video_started && !video_failed)
{
    video_open_delay -= _dt;

    if (video_open_delay > 0)
    {
        exit;
    }

    show_debug_message(
        "[ARC 6] Opening video: " + video_file
    );

show_debug_message(
    "[ARC 6] Working Directory: " +
    working_directory
);

show_debug_message(
    "[ARC 6] Video File Exists: " +
    string(file_exists(video_file))
);

    video_open(video_file);

    video_enable_loop(false);

    video_started = true;
    video_timer = 0;

    exit;
}


// ========================================
// VIDEO PLAYBACK
// ========================================

if (video_started && !video_failed)
{
    video_timer += _dt;

    var _status = video_get_status();

if (floor(video_timer) !=
    floor(video_timer - _dt))
{
    show_debug_message(
        "[ARC 6] Video Status: " +
        string(_status) +
        " | Frame Ready: " +
        string(video_frame_ready)
    );
}


    // Fade after first valid frame

    if (video_frame_ready)
    {
        ending_fade_alpha = max(
            0,
            ending_fade_alpha -
            _dt / ending_fade_duration
        );
    }


    // Normal Video Completion

    if (video_frame_ready &&
        _status == video_status_closed)
    {
        finish_ending();

        exit;
    }


    // Video Startup Failure

    if (!video_frame_ready &&
        video_timer >= video_start_timeout)
    {
        show_debug_message(
            "[ARC 6] ERROR: No video frame received."
        );

        video_failed = true;

        video_close();
        video_started = false;
    }


    // Maximum Playback Timeout

    if (!video_failed &&
        video_timer >= video_max_duration)
    {
        show_debug_message(
            "[ARC 6] ERROR: Video playback timeout."
        );

        video_failed = true;

        video_close();
        video_started = false;
    }
}


// ========================================
// FALLBACK ENDING
// ========================================

if (video_failed)
{
    ending_failure_timer += _dt;

    if (ending_failure_timer >=
        ending_failure_duration)
    {
        finish_ending();

        exit;
    }
}
