
// ========================================
// MAIN MENU CONTROLLER - DRAW GUI
// ========================================

draw_set_alpha(1);
draw_set_color(c_white);


// ========================================
// GAME TITLE
// ========================================

var _scale =
    title_width / sprite_get_width(spr_menu_title);

draw_sprite_ext(
    spr_menu_title,
    0,
    title_x,
    title_y,
    _scale,
    _scale,
    0,
    c_white,
    1
);

// ========================================
// SMOOTH MENU INDICATOR
// ========================================

var _glow =
    0.25 + sin(glow_time * 2) * 0.07;

// RED BACKGROUND

draw_set_alpha(_glow);
draw_set_color(make_color_rgb(120, 15, 15));

draw_rectangle(
    menu_x - 20,
    indicator_y - menu_height / 2,
    menu_x + menu_width,
    indicator_y + menu_height / 2,
    false
);

// RED INDICATOR LINE

draw_set_alpha(1);
draw_set_color(color_hover);

draw_rectangle(
    menu_x - 20,
    indicator_y - menu_height / 2,
    menu_x - 16,
    indicator_y + menu_height / 2,
    false
);

// ========================================
// MENU TEXT
// ========================================

draw_set_font(fnt_cinzel_medium);
draw_set_halign(fa_left);
draw_set_valign(fa_middle);

for (var i = 0; i < array_length(menu_items); i++)
{
    var _x = menu_x + text_offset[i];
    var _y = menu_y + i * menu_spacing;

    draw_set_color(
        i == menu_selected
        ? color_selected
        : color_idle
    );

    draw_text(
        _x,
        _y,
        menu_items[i]
    );
}

// ========================================
// RESET DRAW STATE
// ========================================

draw_set_alpha(1);
draw_set_color(c_white);
draw_set_font(-1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
