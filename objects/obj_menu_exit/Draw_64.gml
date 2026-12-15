
// ========================================
// DARK BACKGROUND OVERLAY
// ========================================

draw_set_alpha(popup_alpha * 0.75);
draw_set_color(c_black);

draw_rectangle(
    0,
    0,
    1920,
    1080,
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
    _left,
    _top,
    _right,
    _bottom,
    false
);


// ========================================
// POPUP BORDER
// ========================================

draw_set_color(color_border);

draw_rectangle(
    _left,
    _top,
    _right,
    _bottom,
    true
);


// ========================================
// TEXT ALIGNMENT
// ========================================

draw_set_halign(fa_center);
draw_set_valign(fa_middle);


// ========================================
// POPUP TITLE
// ========================================

draw_set_font(fnt_cinzel_large);
draw_set_color(color_text);

draw_text(
    popup_x,
    popup_y - 110,
    "EXIT GAME"
);


// ========================================
// DIVIDER
// ========================================

draw_set_color(color_border);

draw_line(
    popup_x - 250,
    popup_y - 70,
    popup_x + 250,
    popup_y - 70
);


// ========================================
// CONFIRMATION MESSAGE
// ========================================

draw_set_font(fnt_garamond_medium);
draw_set_color(color_text);

draw_text(
    popup_x,
    popup_y - 20,
    "Are you sure you want to exit the game?"
);


// ========================================
// YES & NO BUTTONS
// ========================================

draw_set_font(fnt_cinzel_medium);

for (var i = 0; i < 2; i++)
{
    var _bx = (i == 0) ? yes_x : no_x;
    var _label = (i == 0) ? "YES" : "NO";

    var _x1 = _bx - button_width / 2;
    var _x2 = _bx + button_width / 2;

    var _y1 = button_y - button_height / 2;
    var _y2 = button_y + button_height / 2;


    // BUTTON BACKGROUND

    if (exit_selected == i)
    {
        draw_set_color(color_selected);
    }
    else
    {
        draw_set_color(color_idle);
    }

    draw_rectangle(
        _x1,
        _y1,
        _x2,
        _y2,
        false
    );


    // BUTTON BORDER

    draw_set_color(color_border);

    draw_rectangle(
        _x1,
        _y1,
        _x2,
        _y2,
        true
    );


    // BUTTON TEXT

    draw_set_color(color_text);

    draw_text(
        _bx,
        button_y,
        _label
    );
}


// ========================================
// RESET DRAW SETTINGS
// ========================================

draw_set_alpha(1);
draw_set_color(c_white);
draw_set_font(-1);

draw_set_halign(fa_left);
draw_set_valign(fa_top);
