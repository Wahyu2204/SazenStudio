
 // ========================================
// OPENING CONTROLLER - CREATE
// ========================================

// GUI RESOLUTION
gui_width = 1920;
gui_height = 1080;

display_set_gui_size(gui_width, gui_height);

// EXISTING SETTINGS SYSTEM
settings_init();
settings_apply_audio();

// SCENE CONFIGURATION
stages = [
    { type: "black", time: 4 },

    { type: "logo",
      spr: spr_intro_sazen,
      time: 4 },

    { type: "logo",
      spr: spr_intro_developer,
      time: 5 },

    { type: "logo",
      spr: spr_intro_artist,
      time: 7 },

    { type: "logo",
      spr: spr_intro_writer,
      time: 4 },

    { type: "logo",
      spr: spr_intro_warning,
      time: 4 },

    { type: "video",
      file: "Cutscene_Misterius.mp4" }
];

// SCENE STATE
stage = 0;
scene_timer = 0;
scene_alpha = 0;

fade_in_duration = 1.0;
fade_out_duration = 1.0;

opening_finished = false;

// VIDEO STATE
video_started = false;
video_timer = 0;

video_chroma = shader_get_sampler_index(
    shd_video_yuv,
    "v_chroma"
);

// SKIP INDICATOR
skip_delay = 3.0;
skip_fade_duration = 1.5;
skip_alpha = 0;

// NEXT SCENE
next_stage = function()
{
    stage++;

    scene_timer = 0;
    scene_alpha = 0;

    video_timer = 0;
    skip_alpha = 0;
};

// FINISH OPENING
finish_opening = function()
{
    if (video_started)
    {
        video_close();
        video_started = false;
    }

    opening_finished = true;

    room_goto(Main_Menu);
};
