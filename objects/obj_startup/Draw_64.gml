
var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

// =====================================
// BACKGROUND HITAM FULLSCREEN
// =====================================

draw_set_alpha(1);
draw_set_color(c_black);
draw_rectangle(0, 0, _gw, _gh, false);
draw_set_color(c_white);

if (stage >= array_length(stages)) exit;

var _s = stages[stage];

// =====================================
// VIDEO CUTSCENE FULLSCREEN
// =====================================

if (_s.type == "video") {

    if (video_started) {

        var _r = video_draw();

        if (_r[0] == 0 && surface_exists(_r[1])) {

            draw_surface_stretched(
                _r[1],
                0, 0,
                _gw, _gh
            );
        }
    }

    exit;
}

// =====================================
// FADE IN / FADE OUT
// =====================================

var _total = _s.time * room_speed;
var _fade = fade_time * room_speed;

var _a = 1;

if (timer < _fade) {
    _a = timer / _fade;
}
else if (timer > _total - _fade) {
    _a = max(0, (_total - timer) / _fade);
}

// =====================================
// LOGO STUDIO FULLSCREEN
// =====================================

if (_s.type == "logo") {

    draw_sprite_stretched_ext(
        _s.spr,
        0,
        0, 0,
        _gw, _gh,
        c_white,
        _a
    );
}

// =====================================
// GAME TITLE FULLSCREEN
// =====================================

if (_s.type == "title") {

    if (title_sprite != -1) {

        draw_sprite_stretched_ext(
            title_sprite,
            0,
            0, 0,
            _gw, _gh,
            c_white,
            _a
        );

    } else {

        draw_set_alpha(_a);
        draw_set_color(c_white);

        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);

        draw_text_transformed(
            _gw / 2,
            _gh / 2,
            "ECHOES OF THE TICKING MIND",
            2, 2, 0
        );

        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
    }
}

// =====================================
// RESET DRAW
// =====================================

draw_set_alpha(1);
draw_set_color(c_white);
