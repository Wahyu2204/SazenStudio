
var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();

// =====================================
// BACKGROUND FULLSCREEN
// =====================================

draw_set_alpha(1);
draw_set_color(c_white);

draw_sprite_stretched(
    bg_main_menu,
    0,
    0,
    0,
    gui_w,
    gui_h
);

// =====================================
// SPRITE MAIN MENU
// =====================================

var spr = sprite_normal;

// Jika tombol sedang hover
if (hover_button >= 0 &&
    hover_button < array_length(sprite_hover)) {

    var hover_spr = sprite_hover[hover_button];

    if (
        hover_spr != -1 &&
        sprite_exists(hover_spr)
    ) {

        spr = hover_spr;
    }
}

// =====================================
// GAMBAR MENU FULLSCREEN
// =====================================

draw_sprite_stretched(
    spr,
    0,
    0,
    0,
    gui_w,
    gui_h
);

// =====================================
// DEBUG AREA TOMBOL
// =====================================

if (debug) {

    var mx = device_mouse_x_to_gui(0) / gui_w;
    var my = device_mouse_y_to_gui(0) / gui_h;

    draw_set_color(c_lime);

    draw_text(
        20,
        20,
        "Mouse: " +
        string_format(mx, 1, 3) +
        ", " +
        string_format(my, 1, 3)
    );

    draw_text(
        20,
        45,
        "Hover: " + string(hover_button)
    );

    draw_set_color(c_red);

    for (var i = 0; i < array_length(buttons); i++) {

        var b = buttons[i];

        draw_rectangle(
            b[0] * gui_w,
            b[1] * gui_h,
            b[2] * gui_w,
            b[3] * gui_h,
            true
        );
    }
}

// =====================================
// RESET DRAW
// =====================================

draw_set_color(c_white);
draw_set_alpha(1);
