// ========================================
// ARC 6 ENDING CONTROLLER - CLEAN UP
// ========================================

if (video_started) {

    video_close();

    video_started = false;
}

video_frame_ready = false;

global.dialogue_active = false;

draw_set_alpha(1);
draw_set_color(c_white);