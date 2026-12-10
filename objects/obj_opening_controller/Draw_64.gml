
// ========================================
// OPENING CONTROLLER - DRAW GUI
// ========================================

// BLACK BACKGROUND
draw_set_alpha(1);
draw_set_color(c_black);

draw_rectangle(
    0, 0,
    gui_width, gui_height,
    false
);

draw_set_color(c_white);

if (opening_finished) exit;
if (stage >= array_length(stages)) exit;

var _scene = stages[stage];

// ========================================
// VIDEO RENDERING
// ========================================

if (_scene.type == "video")
{
    if (!video_started) exit;

    var _data = video_draw();

    if (_data[0] == 0)
    {
        if (surface_exists(_data[1]))
        {
            var _use_yuv = false;

            if (array_length(_data) >= 3)
            {
                _use_yuv =
                    surface_exists(_data[2]);
            }

            if (_use_yuv)
            {
                shader_set(shd_video_yuv);

                texture_set_stage(
                    video_chroma,
                    surface_get_texture(_data[2])
                );
            }

            draw_surface_stretched(
                _data[1],
                0, 0,
                gui_width,
                gui_height
            );

            if (_use_yuv)
            {
                shader_reset();
            }
        }
    }

    exit;
}

// ========================================
// LOGO RENDERING
// ========================================

if (_scene.type == "logo")
{
    var _spr = _scene.spr;

    var _sw = sprite_get_width(_spr);
    var _sh = sprite_get_height(_spr);

    var _scale = min(
        gui_width / _sw,
        gui_height / _sh
    );

    draw_sprite_ext(
        _spr,
        0,
        gui_width / 2,
        gui_height / 2,
        _scale,
        _scale,
        0,
        c_white,
        scene_alpha
    );
}

// RESET DRAW STATE
draw_set_alpha(1);
draw_set_color(c_white);
