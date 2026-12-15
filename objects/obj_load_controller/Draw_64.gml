
// ========================================
// RESET DRAW STATE
// ========================================

draw_set_alpha(1);
draw_set_color(c_white);

// ========================================
// BACKGROUND
// ========================================

draw_sprite_stretched(
    spr_menu_background,
    0,
    0, 0,
    gui_width,
    gui_height
);

// Dark overlay

draw_set_alpha(0.85);
draw_set_color(c_black);

draw_rectangle(
    0, 0,
    gui_width, gui_height,
    false
);

draw_set_alpha(1);

// ========================================
// TITLE
// ========================================

draw_set_font(fnt_cinzel_large);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(color_text);

draw_text(
    title_x,
    title_y,
    "LOAD GAME"
);

// Subtitle

draw_set_font(fnt_garamond_small);
draw_set_color(color_muted);

draw_text(
    title_x,
    title_y + 65,
    "Return to a chapter of your memories."
);

// ========================================
// TOP DIVIDER
// ========================================

draw_set_color(color_border);

draw_rectangle(
    grid_x,
    195,
    grid_x + grid_width,
    197,
    false
);

// ========================================
// DRAW ARC CARDS
// ========================================

for (var i = 0; i < arc_count; i++)
{
    var _card = cards[i];

    var _x1 = _card.x1;
    var _y1 = _card.y1;
    var _x2 = _card.x2;
    var _y2 = _card.y2;

    var _cx = (_x1 + _x2) / 2;
    var _cy = (_y1 + _y2) / 2;

    var _highlight = card_highlight[i];

    var _available = available[i];
    var _unlocked = unlocked[i];

    var _active = _available && _unlocked;

    // ====================================
    // CARD SHADOW
    // ====================================

    draw_set_alpha(0.45);
    draw_set_color(c_black);

    draw_rectangle(
        _x1 + 6,
        _y1 + 8,
        _x2 + 6,
        _y2 + 8,
        false
    );

    draw_set_alpha(1);

    // ====================================
    // CARD BACKGROUND
    // ====================================

    var _base_color = _active
        ? color_card
        : color_card_locked;

    draw_set_color(
        merge_color(
            _base_color,
            color_card_selected,
            _highlight * (_active ? 1 : 0.35)
        )
    );

    draw_rectangle(
        _x1, _y1,
        _x2, _y2,
        false
    );

    // ====================================
    // SELECTED CARD GLOW
    // ====================================

    if (_highlight > 0.01)
    {
        var _pulse =
            0.12 + sin(glow_time * 2) * 0.04;

        draw_set_alpha(_highlight * _pulse);
        draw_set_color(color_accent);

        for (var j = 1; j <= 5; j++)
        {
            draw_rectangle(
                _x1 - j,
                _y1 - j,
                _x2 + j,
                _y2 + j,
                true
            );
        }

        draw_set_alpha(1);
    }

    // ====================================
    // CARD BORDER
    // ====================================

    draw_set_color(
        merge_color(
            color_border,
            color_border_selected,
            _highlight
        )
    );

    draw_rectangle(
        _x1, _y1,
        _x2, _y2,
        true
    );

    // ====================================
    // TOP ACCENT
    // ====================================

    draw_set_alpha(_highlight);
    draw_set_color(color_accent);

    draw_rectangle(
        _x1 + 1,
        _y1 + 1,
        _x2 - 1,
        _y1 + 5,
        false
    );

    draw_set_alpha(1);

    // ====================================
    // ARC TITLE
    // ====================================

    draw_set_font(fnt_cinzel_medium);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    draw_set_color(
        _active ? color_text : color_locked
    );

    draw_text(
        _cx,
        _y1 + 55,
        arc_names[i]
    );

    // ====================================
    // CARD DIVIDER
    // ====================================

    draw_set_color(color_border);

    draw_rectangle(
        _cx - 65,
        _y1 + 95,
        _cx + 65,
        _y1 + 96,
        false
    );

    // ====================================
    // UNLOCKED CARD
    // ====================================

    if (_active)
    {
        // Decorative diamond

        draw_set_color(color_accent);

        draw_triangle(
            _cx, _cy - 18,
            _cx - 18, _cy,
            _cx + 18, _cy,
            false
        );

        draw_triangle(
            _cx - 18, _cy,
            _cx + 18, _cy,
            _cx, _cy + 18,
            false
        );

        draw_set_font(fnt_cinzel_small);
        draw_set_color(color_text);

        draw_text(
            _cx,
            _y2 - 75,
            "UNLOCKED"
        );

        draw_set_font(fnt_garamond_small);
        draw_set_color(color_muted);

        draw_text(
            _cx,
            _y2 - 35,
            "Begin Chapter"
        );
    }

    // ====================================
    // LOCKED / UNAVAILABLE CARD
    // ====================================

    else
    {
        draw_set_color(color_locked);

        // Lock shackle

        draw_circle(
            _cx,
            _cy - 12,
            16,
            true
        );

        draw_circle(
            _cx,
            _cy - 12,
            15,
            true
        );

        // Lock body

        draw_rectangle(
            _cx - 23,
            _cy - 5,
            _cx + 23,
            _cy + 28,
            false
        );

        // Keyhole

        draw_set_color(color_card_locked);

        draw_circle(
            _cx,
            _cy + 7,
            4,
            false
        );

        draw_rectangle(
            _cx - 2,
            _cy + 7,
            _cx + 2,
            _cy + 18,
            false
        );

        // Status text

        draw_set_font(fnt_cinzel_small);
        draw_set_color(color_locked);

        draw_text(
            _cx,
            _y2 - 75,
            _available
                ? "LOCKED"
                : "UNAVAILABLE"
        );

        draw_set_font(fnt_garamond_small);
        draw_set_color(color_muted);

        draw_text(
            _cx,
            _y2 - 35,
            _available
                ? "Chapter not reached"
                : "Coming Soon"
        );
    }
}

// ========================================
// STATUS MESSAGE
// ========================================

if (msg_timer > 0)
{
    draw_set_alpha(min(1, msg_timer * 3));

    draw_set_font(fnt_garamond_large);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    draw_set_color(
        make_color_rgb(210, 100, 90)
    );

    draw_text(
        gui_width / 2,
        895,
        msg
    );

    draw_set_alpha(1);
}

// ========================================
// BOTTOM DIVIDER
// ========================================

draw_set_color(color_border);

draw_rectangle(
    grid_x,
    925,
    grid_x + grid_width,
    927,
    false
);

// ========================================
// BACK BUTTON
// ========================================

var _bx1 = back_x - back_width / 2;
var _by1 = back_y - back_height / 2;
var _bx2 = back_x + back_width / 2;
var _by2 = back_y + back_height / 2;

draw_set_color(
    back_hover
        ? color_card_selected
        : color_panel
);

draw_rectangle(
    _bx1, _by1,
    _bx2, _by2,
    false
);

draw_set_color(
    back_hover
        ? color_border_selected
        : color_border
);

draw_rectangle(
    _bx1, _by1,
    _bx2, _by2,
    true
);

draw_set_font(fnt_cinzel_medium);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(color_text);

draw_text(
    back_x,
    back_y,
    "BACK"
);

// ========================================
// NAVIGATION INSTRUCTIONS
// ========================================

draw_set_font(fnt_garamond_small);
draw_set_halign(fa_right);
draw_set_valign(fa_middle);
draw_set_color(color_muted);

draw_text(
    grid_x + grid_width,
    back_y - 12,
    "[W A S D / ARROWS] Navigate"
);

draw_text(
    grid_x + grid_width,
    back_y + 16,
    "[ENTER / CLICK] Select    [ESC] Back"
);

// ========================================
// FADE OVERLAY
// ========================================

var _fade = max(
    fade_in_alpha,
    transition_alpha
);

if (_fade > 0)
{
    draw_set_alpha(_fade);
    draw_set_color(c_black);

    draw_rectangle(
        0, 0,
        gui_width,
        gui_height,
        false
    );
}

// ========================================
// RESTORE DRAW STATE
// ========================================

draw_set_alpha(1);
draw_set_color(c_white);
draw_set_font(-1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
