
// ========================================
// DARK OVERLAY
// ========================================

draw_set_alpha(popup_alpha * overlay_alpha);
draw_set_color(c_black);

draw_rectangle(
    0, 0,
    gui_width,
    gui_height,
    false
);


// ========================================
// CREDIT PANEL
// ========================================

var _left = popup_x - popup_width / 2;
var _right = popup_x + popup_width / 2;
var _top = popup_y - popup_height / 2;
var _bottom = popup_y + popup_height / 2;

draw_set_alpha(popup_alpha);

draw_set_color(color_panel);

draw_rectangle(
    _left, _top,
    _right, _bottom,
    false
);

draw_set_color(color_border);

draw_rectangle(
    _left, _top,
    _right, _bottom,
    true
);


// ========================================
// HEADER
// ========================================

draw_set_font(fnt_cinzel_large);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_set_color(color_text);

draw_text(
    popup_x,
    _top + 50,
    "CREDITS"
);


// ========================================
// HEADER DIVIDER
// ========================================

draw_set_color(color_border);

draw_line(
    _left + 60,
    _top + 90,
    _right - 60,
    _top + 90
);


// ========================================
// SCROLLING CREDIT CONTENT
// ========================================

var _y = scroll_bottom - scroll_position;

for (var i = 0; i < array_length(credit_data); i++)
{
    var _type = credit_data[i][0];
    var _value = credit_data[i][1];

    var _spacing = 0;
    var _font = fnt_garamond_medium;
    var _color = color_text;


    // ====================================
    // TEXT STYLE
    // ====================================

    switch (_type)
    {
        case "title":
            _font = fnt_cinzel_medium;
            _color = color_text;
            _spacing = 100;
        break;

        case "studio":
            _font = fnt_cinzel_large;
            _color = color_text;
            _spacing = 90;
        break;

        case "section":
            _font = fnt_cinzel_medium;
            _color = color_heading;
            _spacing = section_spacing;
        break;

        case "role":
            _font = fnt_garamond_medium;
            _color = color_muted;
            _spacing = role_spacing;
        break;

        case "name":
            _font = fnt_garamond_large;
            _color = color_text;
            _spacing = name_spacing;
        break;

        case "message":
            _font = fnt_garamond_italic;
            _color = color_text;
            _spacing = 60;
        break;

        case "space":
            _y += _value;
            continue;
    }


    // ====================================
    // TEXT SIZE
    // ====================================

    draw_set_font(_font);

    var _text_height = string_height(_value);
    var _text_width = string_width(_value);

    var _half_height = _text_height / 2;


    // ====================================
    // SCROLL AREA BOUNDARIES
    // ====================================

    if (_y - _half_height >= scroll_top
        && _y + _half_height <= scroll_bottom)
    {
        // FADE AT TOP

        var _fade_top = clamp(
            (_y - _half_height - scroll_top)
            / fade_distance,
            0,
            1
        );

        // FADE AT BOTTOM

        var _fade_bottom = clamp(
            (scroll_bottom - _y - _half_height)
            / fade_distance,
            0,
            1
        );

        var _fade = min(
            _fade_top,
            _fade_bottom
        );


        // PREVENT TEXT OVERFLOW

        var _max_width = popup_width - 140;

        var _scale = min(
            1,
            _max_width / max(1, _text_width)
        );


        // DRAW CREDIT TEXT

        draw_set_alpha(popup_alpha * _fade);
        draw_set_color(_color);

        draw_text_transformed(
            popup_x,
            _y,
            _value,
            _scale,
            _scale,
            0
        );
    }


    // NEXT CREDIT LINE

    _y += _spacing;
}


// ========================================
// FOOTER DIVIDER
// ========================================

draw_set_alpha(popup_alpha);
draw_set_color(color_border);

draw_line(
    _left + 60,
    910,
    _right - 60,
    910
);


// ========================================
// BACK BUTTON
// ========================================

var _bx1 = back_x - button_width / 2;
var _bx2 = back_x + button_width / 2;

var _by1 = back_y - button_height / 2;
var _by2 = back_y + button_height / 2;

draw_set_color(
    back_hover ? color_selected : color_idle
);

draw_rectangle(
    _bx1, _by1,
    _bx2, _by2,
    false
);

draw_set_color(color_border);

draw_rectangle(
    _bx1, _by1,
    _bx2, _by2,
    true
);


// ========================================
// BACK BUTTON TEXT
// ========================================

draw_set_font(fnt_cinzel_small);
draw_set_color(color_text);

draw_text(
    back_x,
    back_y,
    "BACK"
);


// ========================================
// RESET DRAW SETTINGS
// ========================================

draw_set_alpha(1);
draw_set_color(c_white);
draw_set_font(-1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
