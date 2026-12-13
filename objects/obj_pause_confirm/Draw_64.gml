
// ========================================
// PAUSE CONFIRMATION - DRAW GUI EVENT
// ECHOES OF THE TICKING MIND
// ========================================


// ========================================
// 1. GUI DIMENSIONS
// ========================================

var _gui_w = display_get_gui_width();
var _gui_h = display_get_gui_height();

var _alpha = clamp(popup_alpha, 0, 1);


// ========================================
// 2. DARK BACKGROUND OVERLAY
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
// 3. POPUP BOUNDS
// ========================================

var _left = popup_x - popup_width * 0.5;
var _right = popup_x + popup_width * 0.5;

var _top = popup_y - popup_height * 0.5;
var _bottom = popup_y + popup_height * 0.5;


// ========================================
// 4. PANEL SHADOW
// ========================================

draw_set_color(c_black);
draw_set_alpha(0.35 * _alpha);

draw_rectangle(
    _left + 10,
    _top + 12,
    _right + 10,
    _bottom + 12,
    false
);

draw_set_alpha(_alpha);


// ========================================
// 5. PANEL BACKGROUND
// ========================================

draw_set_color(col_panel);

draw_rectangle(
    _left,
    _top,
    _right,
    _bottom,
    false
);


// ========================================
// 6. PANEL BORDER
// ========================================

draw_set_color(col_border);

draw_rectangle(
    _left,
    _top,
    _right,
    _bottom,
    true
);


// Inner border
draw_set_alpha(0.30 * _alpha);

draw_rectangle(
    _left + 8,
    _top + 8,
    _right - 8,
    _bottom - 8,
    true
);

draw_set_alpha(_alpha);


// ========================================
// 7. TEXT ALIGNMENT
// ========================================

draw_set_halign(fa_center);
draw_set_valign(fa_middle);


// ========================================
// 8. POPUP TITLE
// ========================================

draw_set_font(fnt_cinzel_large);
draw_set_color(col_text);

draw_text(
    popup_x,
    _top + 58,
    popup_title
);


// ========================================
// 9. TITLE DIVIDER
// ========================================

draw_set_color(col_border);

draw_line(
    popup_x - 250,
    _top + 100,
    popup_x + 250,
    _top + 100
);


// ========================================
// 10. CONFIRMATION MESSAGE
// ========================================

draw_set_font(fnt_garamond_medium);
draw_set_color(col_text);

draw_text(
    popup_x,
    _top + 144,
    popup_message
);


// ========================================
// 11. PROGRESS WARNING
// ========================================

draw_set_font(fnt_garamond_small);
draw_set_color(col_text_muted);

draw_text(
    popup_x,
    _top + 186,
    popup_warning
);


// ========================================
// 12. YES / NO BUTTONS
// ========================================

for (var i = 0; i < 2; i++) {

    var _bx = button_positions[i];

    var _x1 = _bx - button_width * 0.5;
    var _x2 = _bx + button_width * 0.5;

    var _y1 = button_y - button_height * 0.5;
    var _y2 = button_y + button_height * 0.5;

    var _active = (selected_button == i);

    var _glow = clamp(
        button_glow[i],
        0,
        1
    );


    // ------------------------------------
    // Animated Button Glow
    // ------------------------------------

    if (_glow > 0.01) {

        draw_set_color(col_accent);

        draw_set_alpha(
            0.05 * _glow * _alpha
        );

        draw_rectangle(
            _x1 - 8,
            _y1 - 8,
            _x2 + 8,
            _y2 + 8,
            false
        );

        draw_set_alpha(
            0.12 * _glow * _alpha
        );

        draw_rectangle(
            _x1 - 3,
            _y1 - 3,
            _x2 + 3,
            _y2 + 3,
            false
        );

        draw_set_alpha(_alpha);
    }


    // ------------------------------------
    // Button Background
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
    // Button Border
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
        _bx,
        button_y,
        button_labels[i]
    );
}


// ========================================
// 13. NAVIGATION HINT
// ========================================

draw_set_font(fnt_garamond_small);
draw_set_color(col_text_muted);

draw_text(
    popup_x,
    _bottom - 32,
    "A / D Navigate  |  ENTER Select  |  ESC Cancel"
);


// ========================================
// 14. RESTORE DRAW STATE
// ========================================

draw_set_alpha(1);
draw_set_color(c_white);

draw_set_halign(fa_left);
draw_set_valign(fa_top);

draw_set_font(-1);
