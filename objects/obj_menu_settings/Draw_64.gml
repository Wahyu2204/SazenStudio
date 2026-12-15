
// ========================================
// DARK BACKGROUND OVERLAY
// ========================================

draw_set_alpha(1);
draw_set_color(c_white);

draw_set_alpha(popup_alpha * 0.75);
draw_set_color(c_black);

draw_rectangle(
    0, 0,
    gui_width, gui_height,
    false
);

// ========================================
// POPUP POSITION
// ========================================

var _left = popup_x - popup_width / 2;
var _right = popup_x + popup_width / 2;
var _top = popup_y - popup_height / 2;
var _bottom = popup_y + popup_height / 2;

// ========================================
// POPUP BACKGROUND
// ========================================

draw_set_alpha(popup_alpha);
draw_set_color(color_panel);

draw_rectangle(
    _left, _top,
    _right, _bottom,
    false
);

// Popup border

draw_set_color(color_border);

draw_rectangle(
    _left, _top,
    _right, _bottom,
    true
);

// ========================================
// SETTINGS TITLE
// ========================================

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_set_font(fnt_cinzel_large);
draw_set_color(color_text);

draw_text(
    popup_x,
    popup_y - 320,
    "SETTINGS"
);

// Top divider

draw_set_color(color_border);

draw_line(
    _left + 60,
    popup_y - 280,
    _right - 60,
    popup_y - 280
);

// ========================================
// SETTINGS TABS
// ========================================

draw_set_font(fnt_cinzel_medium);

for (var i = 0; i < 3; i++)
{
    var _tx = popup_x +
        (i - 1) * (tab_width + tab_spacing);

    var _x1 = _tx - tab_width / 2;
    var _x2 = _tx + tab_width / 2;

    var _y1 = tab_y - tab_height / 2;
    var _y2 = tab_y + tab_height / 2;

    var _selected = current_tab == i;
    var _hot = hover_previous == i;

    // Tab background

    draw_set_color(
        _selected || _hot
        ? color_selected
        : color_idle
    );

    draw_rectangle(
        _x1, _y1,
        _x2, _y2,
        false
    );

    // Tab border

    draw_set_color(color_border);

    draw_rectangle(
        _x1, _y1,
        _x2, _y2,
        true
    );

    // Tab text

    draw_set_color(
        _selected || _hot
        ? color_text
        : color_muted
    );

    draw_text(
        _tx,
        tab_y,
        settings_tabs[i]
    );
}

// ========================================
// SETTINGS CONTENT PANEL
// ========================================

draw_set_color(
    make_color_rgb(20, 16, 16)
);

draw_rectangle(
    _left + 60,
    popup_y - 175,
    _right - 60,
    popup_y + 245,
    false
);

draw_set_color(color_border);

draw_rectangle(
    _left + 60,
    popup_y - 175,
    _right - 60,
    popup_y + 245,
    true
);

// ========================================
// TAB 1: AUDIO SETTINGS
// ========================================

if (current_tab == 0)
{
    var _volumes = [
        global.master_volume,
        global.music_volume,
        global.sfx_volume
    ];

    for (var i = 0; i < 3; i++)
    {
        var _sy = slider_y +
            i * slider_spacing;

        var _value = clamp(
            _volumes[i], 0, 1
        );

        var _fill = slider_width * _value;

        var _hot =
            hover_previous == 10 + i ||
            slider_dragging == i;

        // Audio label

        draw_set_font(fnt_garamond_large);
        draw_set_halign(fa_left);
        draw_set_color(color_text);

        draw_text(
            _left + 110,
            _sy,
            audio_labels[i]
        );

        // Slider background

        draw_set_color(color_slider_bg);

        draw_rectangle(
            slider_x,
            _sy - slider_height / 2,
            slider_x + slider_width,
            _sy + slider_height / 2,
            false
        );

        // Slider fill

        draw_set_color(color_slider_fill);

        draw_rectangle(
            slider_x,
            _sy - slider_height / 2,
            slider_x + _fill,
            _sy + slider_height / 2,
            false
        );

        // Slider handle

        draw_set_color(color_text);

        draw_circle(
            slider_x + _fill,
            _sy,
            _hot ? 14 : 11,
            false
        );

        // Volume percentage

        draw_set_font(fnt_cinzel_small);
        draw_set_halign(fa_right);

        draw_text(
            _right - 95,
            _sy,
            string(round(_value * 100)) + "%"
        );
    }

    // Audio instruction

    draw_set_font(fnt_garamond_small);
    draw_set_halign(fa_center);
    draw_set_color(color_muted);

    draw_text(
        popup_x,
        popup_y + 200,
        "Click and drag to adjust volume."
    );
}

// ========================================
// TAB 2: DISPLAY SETTINGS
// ========================================

if (current_tab == 1)
{
    // Display mode label

    draw_set_font(fnt_garamond_large);
    draw_set_halign(fa_left);
    draw_set_color(color_text);

    draw_text(
        _left + 110,
        popup_y - 100,
        "Display Mode"
    );

    // Display mode buttons

    draw_set_font(fnt_cinzel_small);
    draw_set_halign(fa_center);

    for (var i = 0; i < 2; i++)
    {
        var _bx = popup_x + 100 + i * 220;
        var _by = popup_y - 100;

        var _selected =
            (i == 0 && global.display_fullscreen)
            ||
            (i == 1 && !global.display_fullscreen);

        var _hot = hover_previous == 20 + i;

        // Button background

        draw_set_color(
            _selected || _hot
            ? color_selected
            : color_idle
        );

        draw_rectangle(
            _bx - 105,
            _by - 30,
            _bx + 105,
            _by + 30,
            false
        );

        // Button border

        draw_set_color(color_border);

        draw_rectangle(
            _bx - 105,
            _by - 30,
            _bx + 105,
            _by + 30,
            true
        );

        // Button text

        draw_set_color(
            _selected || _hot
            ? color_text
            : color_muted
        );

        draw_text(
            _bx,
            _by,
            display_modes[i]
        );
    }

    // Resolution label

    draw_set_font(fnt_garamond_large);
    draw_set_halign(fa_left);
    draw_set_color(color_text);

    draw_text(
        _left + 110,
        popup_y + 30,
        "Resolution"
    );

    // Resolution selector

    var _rx = popup_x + 210;
    var _ry = popup_y + 30;

    var _res = resolutions[
        global.resolution_index
    ];

    draw_set_color(color_idle);

    draw_rectangle(
        _rx - 210,
        _ry - 32,
        _rx + 210,
        _ry + 32,
        false
    );

    draw_set_color(color_border);

    draw_rectangle(
        _rx - 210,
        _ry - 32,
        _rx + 210,
        _ry + 32,
        true
    );

    // Resolution text

    draw_set_font(fnt_cinzel_medium);
    draw_set_halign(fa_center);

    draw_set_color(
        global.display_fullscreen
        ? color_muted
        : color_text
    );

    draw_text(
        _rx,
        _ry,
        string(_res[0]) +
        " x " +
        string(_res[1])
    );

    // Left arrow

    draw_set_color(
        global.display_fullscreen
        ? color_muted
        : (hover_previous == 30
            ? color_slider_fill
            : color_text)
    );

    draw_triangle(
        _rx - 180, _ry,
        _rx - 162, _ry - 10,
        _rx - 162, _ry + 10,
        false
    );

    // Right arrow

    draw_set_color(
        global.display_fullscreen
        ? color_muted
        : (hover_previous == 31
            ? color_slider_fill
            : color_text)
    );

    draw_triangle(
        _rx + 180, _ry,
        _rx + 162, _ry - 10,
        _rx + 162, _ry + 10,
        false
    );

    // Display information

    draw_set_font(fnt_garamond_small);
    draw_set_color(color_muted);

    if (global.display_fullscreen)
    {
        draw_text(
            _rx,
            _ry + 60,
            "Available in Windowed mode only."
        );
    }
}

// ========================================
// TAB 3: CONTROL REBINDING
// ========================================

if (current_tab == 2)
{
    for (var i = 0;
        i < array_length(control_names);
        i++)
    {
        var _cy = control_y +
            i * control_spacing;

        var _waiting = waiting_key == i;
        var _hot = hover_previous == 50 + i;

        // Control label

        draw_set_font(fnt_garamond_large);
        draw_set_halign(fa_left);
        draw_set_color(color_text);

        draw_text(
            _left + 110,
            _cy,
            control_names[i]
        );

        // Key background

        draw_set_color(
            _waiting || _hot
            ? color_selected
            : color_idle
        );

        draw_rectangle(
            control_x - control_width / 2,
            _cy - control_height / 2,
            control_x + control_width / 2,
            _cy + control_height / 2,
            false
        );

        // Key border

        draw_set_color(color_border);

        draw_rectangle(
            control_x - control_width / 2,
            _cy - control_height / 2,
            control_x + control_width / 2,
            _cy + control_height / 2,
            true
        );

        // Key text

        draw_set_font(fnt_cinzel_small);
        draw_set_halign(fa_center);
        draw_set_color(color_text);

        var _key_text = _waiting
            ? "PRESS A KEY..."
            : key_name(global.control_keys[i]);

        draw_text(
            control_x,
            _cy,
            _key_text
        );
    }

    // Rebinding instruction

    draw_set_font(fnt_garamond_small);
    draw_set_halign(fa_center);
    draw_set_color(color_muted);

    draw_text(
        popup_x,
        popup_y + 230,
        waiting_key != -1
        ? "Press ESC to cancel."
        : "Click a key to change its binding."
    );
}

// ========================================
// BOTTOM DIVIDER
// ========================================

draw_set_color(color_border);

draw_line(
    _left + 60,
    popup_y + 270,
    _right - 60,
    popup_y + 270
);

// ========================================
// RESET DEFAULT & BACK BUTTONS
// ========================================

var _button_labels = [
    "RESET DEFAULT",
    "BACK"
];

var _button_positions = [
    reset_x,
    back_x
];

draw_set_font(fnt_cinzel_small);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

for (var i = 0; i < 2; i++)
{
    var _bx = _button_positions[i];

    var _x1 = _bx - button_width / 2;
    var _x2 = _bx + button_width / 2;

    var _y1 = button_y - button_height / 2;
    var _y2 = button_y + button_height / 2;

    var _hot = hover_previous == 40 + i;

    // Button background

    draw_set_color(
        _hot
        ? color_selected
        : color_idle
    );

    draw_rectangle(
        _x1, _y1,
        _x2, _y2,
        false
    );

    // Button border

    draw_set_color(color_border);

    draw_rectangle(
        _x1, _y1,
        _x2, _y2,
        true
    );

    // Button text

    draw_set_color(color_text);

    draw_text(
        _bx,
        button_y,
        _button_labels[i]
    );
}

// ========================================
// ESCAPE INSTRUCTION
// ========================================

draw_set_font(fnt_cinzel_small);
draw_set_halign(fa_center);
draw_set_color(color_muted);

draw_text(
    popup_x,
    _bottom + 40,
    waiting_key != -1
    ? "[ESC] CANCEL"
    : "[ESC] BACK"
);

// ========================================
// RESET DRAW STATE
// ========================================

draw_set_alpha(1);
draw_set_color(c_white);
draw_set_font(-1);

draw_set_halign(fa_left);
draw_set_valign(fa_top);
