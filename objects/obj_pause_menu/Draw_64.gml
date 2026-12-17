
// ========================================
// PAUSE MENU - DRAW GUI EVENT
// ECHOES OF THE TICKING MIND
// ========================================


// ========================================
// 1. GUI DIMENSIONS
// ========================================

if (!pause_frozen || pause_released) exit;

var _gui_w = display_get_gui_width();
var _gui_h = display_get_gui_height();

// Animated popup opacity
var _alpha = clamp(popup_alpha, 0, 1);


// ========================================
// 2. GAMEPLAY DARK OVERLAY
// ========================================

draw_set_color(c_black);
draw_set_alpha(overlay_alpha * _alpha);

draw_rectangle(
    0,
    0,
    _gui_w,
    _gui_h,
    false
);

draw_set_alpha(_alpha);


// ========================================
// 3. PANEL SHADOW
// ========================================

draw_set_color(c_black);
draw_set_alpha(0.35 * _alpha);

draw_rectangle(
    panel_left + 10,
    panel_top + 12,
    panel_right + 10,
    panel_bottom + 12,
    false
);

draw_set_alpha(_alpha);


// ========================================
// 4. MAIN PANEL
// ========================================

draw_set_color(col_panel);

draw_rectangle(
    panel_left,
    panel_top,
    panel_right,
    panel_bottom,
    false
);


// Outer border
draw_set_color(col_border);

draw_rectangle(
    panel_left,
    panel_top,
    panel_right,
    panel_bottom,
    true
);


// Inner border
draw_set_alpha(0.30 * _alpha);

draw_rectangle(
    panel_left + 8,
    panel_top + 8,
    panel_right - 8,
    panel_bottom - 8,
    true
);

draw_set_alpha(_alpha);


// ========================================
// 5. GAME TITLE
// ========================================

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_set_font(fnt_garamond_small);
draw_set_color(col_text_muted);

draw_text(
    gui_center_x,
    game_title_y,
    game_title
);


// ========================================
// 6. PAUSE TITLE
// ========================================

draw_set_font(fnt_cinzel_large);
draw_set_color(col_text);

draw_text(
    gui_center_x,
    pause_title_y,
    pause_title
);


// ========================================
// 7. TITLE DIVIDER
// ========================================

draw_set_color(col_border);

draw_line(
    panel_left + 80,
    title_divider_y,
    panel_right - 80,
    title_divider_y
);


// ========================================
// 8. MENU BUTTONS
// ========================================

for (var i = 0; i < menu_count; i++) {

    var _button = buttons[i];

    var _x1 = _button[0];
    var _y1 = _button[1];
    var _x2 = _button[2];
    var _y2 = _button[3];

    var _cx = (_x1 + _x2) * 0.5;
    var _cy = (_y1 + _y2) * 0.5;

    // Unified keyboard and mouse selection
    var _active = (selected_button == i);

    var _glow = clamp(button_glow[i], 0, 1);


    // ------------------------------------
    // Animated Button Glow
    // ------------------------------------

    if (_glow > 0.01) {

        // Outer glow
        draw_set_color(col_accent);

        draw_set_alpha(
            0.05 * _glow * _alpha
        );

        draw_rectangle(
            _x1 - 10,
            _y1 - 10,
            _x2 + 10,
            _y2 + 10,
            false
        );


        // Inner glow
        draw_set_alpha(
            0.12 * _glow * _alpha
        );

        draw_rectangle(
            _x1 - 4,
            _y1 - 4,
            _x2 + 4,
            _y2 + 4,
            false
        );

        draw_set_alpha(_alpha);
    }


    // ------------------------------------
    // Animated Button Background
    // ------------------------------------

    draw_set_color(
        merge_color(
            col_button_idle,
            col_button_selected,
            _glow
        )
    );

    draw_rectangle(
        _x1,
        _y1,
        _x2,
        _y2,
        false
    );


    // ------------------------------------
    // Animated Button Border
    // ------------------------------------

    draw_set_color(
        merge_color(
            col_border,
            col_accent,
            _glow
        )
    );

    draw_rectangle(
        _x1,
        _y1,
        _x2,
        _y2,
        true
    );


    // ------------------------------------
    // Button Text
    // ------------------------------------

    draw_set_font(fnt_cinzel_medium);

    draw_set_color(
        _active
        ? col_text_selected
        : col_text
    );

    draw_text(
        _cx,
        _cy,
        menu_items[i]
    );
}


// ========================================
// 8.1 SMOOTH SELECTION INDICATOR
// ========================================

var _indicator_x =
    button_x - button_width * 0.5;

var _indicator_half_h =
    button_height * 0.5;

draw_set_alpha(_alpha);


// Moving accent bar
draw_set_color(col_accent);

draw_rectangle(
    _indicator_x,
    indicator_y - _indicator_half_h,
    _indicator_x + 6,
    indicator_y + _indicator_half_h,
    false
);


// Moving selection arrow
draw_set_color(col_text);

draw_triangle(
    _indicator_x + 30,
    indicator_y - 10,
    _indicator_x + 40,
    indicator_y,
    _indicator_x + 30,
    indicator_y + 10,
    false
);


// ========================================
// 9. FOOTER DIVIDER
// ========================================

draw_set_color(col_border);

draw_line(
    panel_left + 80,
    footer_divider_y,
    panel_right - 80,
    footer_divider_y
);


// ========================================
// 10. NAVIGATION HINT
// ========================================

draw_set_font(fnt_garamond_small);
draw_set_color(col_text_muted);

draw_text(
    gui_center_x,
    footer_text_y,
    footer_text
);


// ========================================
// 11. RESTORE DRAW STATE
// ========================================

draw_set_alpha(1);
draw_set_color(c_white);

draw_set_halign(fa_left);
draw_set_valign(fa_top);

draw_set_font(-1);


// ========================================
// TRANSITION FADE TO BLACK
// ========================================

if (transition_active) {

    draw_set_color(c_black);

    draw_set_alpha(
        clamp(transition_alpha, 0, 1)
    );

    draw_rectangle(
        0,
        0,
        display_get_gui_width(),
        display_get_gui_height(),
        false
    );
}


// ========================================
// RESTORE DRAW STATE
// ========================================

draw_set_alpha(1);
draw_set_color(c_white);
