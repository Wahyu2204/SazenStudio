
// ========================================
// UNIVERSAL VIDEO RENDERER
// ECHOES OF THE TICKING MIND
// SAZEN STUDIO
// ========================================

function scr_video_render(
    _x,
    _y,
    _width,
    _height,
    _keep_aspect = true
)
{
    // ====================================
    // GET VIDEO FRAME
    // ====================================

    var _data = video_draw();

    if (array_length(_data) < 2)
        return false;

    if (_data[0] != 0)
        return false;

    var _surface = _data[1];

    if (!surface_exists(_surface))
        return false;

    // ====================================
    // CALCULATE VIDEO SIZE
    // ====================================

    var _draw_x = _x;
    var _draw_y = _y;

    var _draw_w = _width;
    var _draw_h = _height;

    if (_keep_aspect)
    {
        var _sw = surface_get_width(_surface);
        var _sh = surface_get_height(_surface);

        var _scale = min(
            _width / max(1, _sw),
            _height / max(1, _sh)
        );

        _draw_w = _sw * _scale;
        _draw_h = _sh * _scale;

        _draw_x = _x + (_width - _draw_w) / 2;
        _draw_y = _y + (_height - _draw_h) / 2;
    }

    // ====================================
    // DETECT YUV VIDEO FORMAT
    // ====================================

    var _use_yuv = false;

    if (array_length(_data) >= 3)
    {
        _use_yuv = surface_exists(_data[2]);
    }

    // ====================================
    // RESET DRAW STATE
    // ====================================

    shader_reset();

    draw_set_alpha(1);
    draw_set_color(c_white);

    // ====================================
    // YUV TO RGB CONVERSION
    // ====================================

    if (_use_yuv)
    {
        var _chroma = shader_get_sampler_index(
            shd_video_yuv,
            "v_chroma"
        );

        shader_set(shd_video_yuv);

        texture_set_stage(
            _chroma,
            surface_get_texture(_data[2])
        );
    }

    // ====================================
    // DRAW VIDEO FRAME
    // ====================================

    draw_surface_stretched(
        _surface,
        _draw_x,
        _draw_y,
        _draw_w,
        _draw_h
    );

    // ====================================
    // RESTORE DRAW STATE
    // ====================================

    shader_reset();

    draw_set_alpha(1);
    draw_set_color(c_white);

    return true;
}
