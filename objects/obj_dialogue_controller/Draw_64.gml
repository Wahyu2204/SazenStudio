if (!global.dialogue_active) exit;

// ========================================
// DRAW DIALOGUE CHOICES
// ========================================

if (choice_active) {

    draw_set_font(fnt_garamond_medium);
    draw_set_halign(fa_left);
    draw_set_valign(fa_middle);

    for (var i = 0; i < array_length(choice_options); i++) {

        var _x = choice_x;
        var _y = choice_y + i * choice_spacing;

        var _selected = (i == choice_index);

        // Choice Background
        draw_set_alpha(0.90);

        draw_set_color(
            _selected
            ? choice_color_selected
            : choice_color_normal
        );

        draw_rectangle(
            _x,
            _y,
            _x + choice_width,
            _y + choice_height,
            false
        );

        // Selected Border
        draw_set_alpha(1);

        if (_selected) {

            draw_set_color(choice_color_border);

            draw_rectangle(
                _x,
                _y,
                _x + choice_width,
                _y + choice_height,
                true
            );
        }

        // Choice Text
        draw_set_color(c_white);

        draw_text_ext(
            _x + 30,
            _y + choice_height / 2,
            choice_options[i],
            34,
            choice_width - 60
        );
    }

    // Control Indicator
    draw_set_font(fnt_garamond_small);
    draw_set_halign(fa_right);
    draw_set_valign(fa_top);

    draw_text(
        choice_x + choice_width,
        choice_y + array_length(choice_options)
        * choice_spacing,
        "W / S - SELECT     E - CONFIRM"
    );

    // Reset Drawing
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_font(-1);

    exit;
}

// ========================================
// DIALOGUE BOX
// ========================================

draw_set_color(color_box);
draw_set_alpha(box_alpha);

draw_rectangle(
    box_x,
    box_y,
    box_x + box_width,
    box_y + box_height,
    false
);

draw_set_alpha(1);

// ========================================
// CHARACTER PORTRAIT
// ========================================

if (sprite_exists(current_portrait)) {

    var _sw = sprite_get_width(current_portrait);
    var _sh = sprite_get_height(current_portrait);

    var _scale = min(
        portrait_width / _sw,
        portrait_height / _sh
    );

    draw_sprite_ext(
        current_portrait,
        0,
        portrait_x,
        portrait_y,
        _scale,
        _scale,
        0,
        c_white,
        1
    );
}

// ========================================
// CHARACTER NAME
// ========================================

draw_set_halign(fa_left);
draw_set_valign(fa_top);

draw_set_font(font_name);
draw_set_color(color_name);

draw_text(name_x, name_y, current_name);

// ========================================
// DIALOGUE TEXT
// ========================================

draw_set_font(font_text);
draw_set_color(color_text);

var _visible_text = string_copy(
    current_text,
    1,
    floor(visible_characters)
);

draw_text_ext(
    text_x,
    text_y,
    _visible_text,
    text_line_height,
    text_width
);

// ========================================
// CONTINUE INDICATOR
// ========================================

if (text_finished) {

    draw_set_font(fnt_garamond_small);
    draw_set_halign(fa_right);
    draw_set_valign(fa_bottom);

    draw_set_color(color_text);
    draw_set_alpha(0.8);

    draw_text(
        box_x + box_width - 30,
        box_y + box_height - 20,
        "SPACE - CONTINUE"
    );
}

// ========================================
// RESET DRAWING
// ========================================

draw_set_alpha(1);
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_font(-1);