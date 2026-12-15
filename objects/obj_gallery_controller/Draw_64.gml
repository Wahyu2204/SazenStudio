// ========================================
// FULLSCREEN ARTWORK PREVIEW
// ========================================
if (gallery_page == 4) {
    draw_set_alpha(1);
    draw_set_color(c_black);
    draw_rectangle(0, 0, gui_width, gui_height, false);

    if (preview_is_valid()) {
        draw_set_font(fnt_garamond_small);
        var _hint = "ESC: Back";
        var _hint_h = string_height(_hint);
        var _sw = sprite_get_width(preview_sprite);
        var _sh = sprite_get_height(preview_sprite);
        var _available_h = gui_height - 2 * preview_margin - preview_hint_gap - _hint_h;
        var _fit = min((gui_width - 2 * preview_margin) / _sw, _available_h / _sh);
        var _progress = clamp(memory_view_alpha, 0, 1);
        var _ease = 1 - power(1 - _progress, 3);
        var _scale = _fit * lerp(0.92, 1, _ease);
        var _w = _sw * _scale;
        var _h = _sh * _scale;
        var _x = (gui_width - _w) / 2;
        var _y = (gui_height - (_h + preview_hint_gap + _hint_h)) / 2;

        draw_set_color(c_white);
        draw_sprite_ext(preview_sprite, 0,
            _x + sprite_get_xoffset(preview_sprite) * _scale,
            _y + sprite_get_yoffset(preview_sprite) * _scale,
            _scale, _scale, 0, c_white, _progress);

        draw_set_halign(fa_center);
        draw_set_valign(fa_top);
        draw_set_alpha(_progress);
        draw_set_color(color_text);
        draw_text(gui_width / 2, _y + _h + preview_hint_gap, _hint);
    }

    var _preview_fade = max(fade_in_alpha, transition_alpha);
    if (_preview_fade > 0) {
        draw_set_alpha(_preview_fade);
        draw_set_color(c_black);
        draw_rectangle(0, 0, gui_width, gui_height, false);
    }
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    exit;
}



// ========================================
// RESET DRAW STATE
// ========================================

draw_set_alpha(1);
draw_set_color(c_white);

draw_set_halign(fa_center);
draw_set_valign(fa_middle);


// ========================================
// BACKGROUND
// ========================================

draw_sprite_stretched(
    spr_gallery_background,
    0,
    0,
    0,
    gui_width,
    gui_height
);

draw_set_color(c_black);
draw_set_alpha(0.55);

draw_rectangle(
    0,
    0,
    gui_width,
    gui_height,
    false
);

draw_set_alpha(1);


// ========================================
// PAGE TITLE
// ========================================

var _title = gallery_title;
var _subtitle = gallery_subtitle;

switch (gallery_page) {

    case 1:
        _title = "CHARACTER ARTWORK";
        _subtitle = category_descriptions[0];
        break;

    case 2:
        _title = "MEMORY ARTWORK";
        _subtitle = category_descriptions[1];
        break;

    case 3:
        _title = "SPECIAL ARTWORK";
        _subtitle = category_descriptions[2];
        break;

}

draw_set_font(fnt_cinzel_large);
draw_set_color(color_text);

draw_text(
    title_x,
    title_y,
    _title
);


// Subtitle

draw_set_font(fnt_garamond_small);
draw_set_color(color_muted);

draw_text(
    title_x,
    title_y + 65,
    _subtitle
);


// Title Divider

draw_set_color(color_border);

draw_line(
    180,
    195,
    gui_width - 180,
    195
);


// ========================================
// GALLERY PAGE RENDERER
// ========================================

switch (gallery_page) {

    // ====================================
    // CATEGORY SELECTION
    // ====================================

    case 0:

        // Draw category sprites directly, without additional cards.
        for (var i = 0; i < category_count; i++) {
            var _card = category_cards[i];
            var _spr = category_sprites[i];
            if (!sprite_exists(_spr)) continue;

            var _cx = (_card.x1 + _card.x2) / 2;
            var _cy = (_card.y1 + _card.y2) / 2;
            var _sw = sprite_get_width(_spr);
            var _sh = sprite_get_height(_spr);
            var _fit = min(card_width / _sw, card_height / _sh)
                * card_scale[i];

            draw_set_alpha(1);
            draw_set_color(c_white);
            draw_sprite_ext(
                _spr, 0,
                _cx + (sprite_get_xoffset(_spr) - _sw / 2) * _fit,
                _cy + (sprite_get_yoffset(_spr) - _sh / 2) * _fit,
                _fit, _fit, 0, c_white,
                lerp(0.78, 1, card_highlight[i])
            );
        }

        break;




    // ====================================
    // CHARACTER ARTWORK
    // ====================================

    case 1:

        var _ch_index = character_selected;
        var _ch_unlocked = character_unlocked[_ch_index];

        var _ch_spr = _ch_unlocked
            ? character_sprites[_ch_index]
            : spr_gallery_unknown;


        // ================================
        // CHARACTER ARTWORK
        // ================================

        if (sprite_exists(_ch_spr)) {

            var _ch_padding = 0;

            var _ch_area_w =
                character_image_width - _ch_padding * 2;

            var _ch_area_h =
                character_image_height - _ch_padding * 2;

            var _ch_sw =
                sprite_get_width(_ch_spr);

            var _ch_sh =
                sprite_get_height(_ch_spr);

            var _ch_fit = min(
                _ch_area_w / _ch_sw,
                _ch_area_h / _ch_sh
            );

            var _ch_draw_x =
                character_image_x
                + (
                    character_image_width
                    - _ch_sw * _ch_fit
                ) / 2
                + sprite_get_xoffset(_ch_spr)
                * _ch_fit;

            var _ch_draw_y =
                character_image_y
                + (
                    character_image_height
                    - _ch_sh * _ch_fit
                ) / 2
                + sprite_get_yoffset(_ch_spr)
                * _ch_fit;

            draw_sprite_ext(
                _ch_spr,
                0,
                _ch_draw_x,
                _ch_draw_y,
                _ch_fit,
                _ch_fit,
                0,
                c_white,
                character_fade
            );
        }


        // ================================
        // LORE PANEL
        // ================================

        draw_set_alpha(1);
        draw_set_color(color_panel);

        draw_rectangle(
            character_lore_x,
            character_lore_y,
            character_lore_x + character_lore_width,
            character_lore_y + character_lore_height,
            false
        );

        draw_set_color(color_border);

        draw_rectangle(
            character_lore_x,
            character_lore_y,
            character_lore_x + character_lore_width,
            character_lore_y + character_lore_height,
            true
        );


        // ================================
        // CHARACTER NAME
        // ================================

        draw_set_halign(fa_left);
        draw_set_valign(fa_top);

        draw_set_font(fnt_cinzel_large);
        draw_set_color(color_text);
        draw_set_alpha(character_fade);

        draw_text(
            character_lore_x + 35,
            character_lore_y + 25,
            _ch_unlocked
                ? string_upper(character_names[_ch_index])
                : "UNKNOWN"
        );

        draw_set_alpha(1);


        // ================================
        // LORE DIVIDER
        // ================================

        draw_set_color(color_border);

        draw_line(
            character_lore_x + 35,
            character_lore_y + 100,
            character_lore_x + character_lore_width - 35,
            character_lore_y + 100
        );


        // ================================
        // LORE CONTENT AREA
        // ================================

        var _text_x = character_lore_x + 35;
        var _text_y = character_lore_y + 125;

        var _text_w = character_lore_width - 90;
        var _text_h = character_lore_height - 155;


        // ================================
        // UNLOCKED CHARACTER LORE
        // ================================

        if (_ch_unlocked) {

            var _lore = character_lore[_ch_index];

            draw_set_font(fnt_garamond_small);


            // Calculate Total Lore Height

            var _total_height = 0;

            for (var j = 0; j < array_length(_lore); j++) {

                _total_height += string_height_ext(
                    _lore[j],
                    lore_line_spacing,
                    _text_w
                );

                if (j < array_length(_lore) - 1) {

                    _total_height += lore_paragraph_spacing;
                }
            }

            lore_scroll_max = max(
                0,
                _total_height - _text_h
            );

            lore_scroll = clamp(
                lore_scroll,
                0,
                lore_scroll_max
            );


            // ============================
            // CLIPPED LORE SURFACE
            // ============================

            var _surface = surface_create(
                _text_w,
                _text_h
            );

            if (surface_exists(_surface)) {

                surface_set_target(_surface);

                draw_clear_alpha(c_black, 0);

                draw_set_halign(fa_left);
                draw_set_valign(fa_top);

                draw_set_font(fnt_garamond_small);
                draw_set_color(color_text);
                draw_set_alpha(1);

                var _offset_y = -lore_scroll;

                for (
                    var j = 0;
                    j < array_length(_lore);
                    j++
                ) {

                    var _paragraph = _lore[j];

                    var _paragraph_h = string_height_ext(
                        _paragraph,
                        lore_line_spacing,
                        _text_w
                    );

                    if (
                        _offset_y + _paragraph_h > 0
                        && _offset_y < _text_h
                    ) {

                        draw_text_ext(
                            0,
                            _offset_y,
                            _paragraph,
                            lore_line_spacing,
                            _text_w
                        );
                    }

                    _offset_y +=
                        _paragraph_h
                        + lore_paragraph_spacing;
                }

                surface_reset_target();

                draw_set_alpha(1);
                draw_set_color(c_white);

                draw_surface_ext(
                    _surface,
                    _text_x,
                    _text_y,
                    1,
                    1,
                    0,
                    c_white,
                    character_fade
                );

                surface_free(_surface);
            }


            // ============================
            // SCROLLBAR
            // ============================

            if (lore_scroll_max > 0) {

                var _bar_x =
                    character_lore_x
                    + character_lore_width - 25;

                var _bar_y = _text_y;
                var _bar_h = _text_h;
                var _bar_w = 6;

                draw_set_alpha(1);
                draw_set_color(color_border);

                draw_rectangle(
                    _bar_x,
                    _bar_y,
                    _bar_x + _bar_w,
                    _bar_y + _bar_h,
                    false
                );

                var _thumb_h = clamp(
                    _bar_h * (_text_h / _total_height),
                    35,
                    _bar_h
                );

                var _thumb_y =
                    _bar_y
                    + (lore_scroll / lore_scroll_max)
                    * (_bar_h - _thumb_h);

                draw_set_color(color_selected);

                draw_rectangle(
                    _bar_x,
                    _thumb_y,
                    _bar_x + _bar_w,
                    _thumb_y + _thumb_h,
                    false
                );
            }


            // ============================
            // EMPTY LORE FALLBACK
            // ============================

            if (array_length(_lore) == 0) {

                draw_set_halign(fa_center);
                draw_set_valign(fa_middle);

                draw_set_font(fnt_garamond_italic);
                draw_set_color(color_muted);

                draw_text(
                    character_lore_x
                        + character_lore_width / 2,

                    _text_y + _text_h / 2,

                    "No memories have been revealed yet."
                );
            }
        }


        // ================================
        // LOCKED CHARACTER
        // ================================

        else {

            lore_scroll_max = 0;

            var _lock_x =
                character_lore_x
                + character_lore_width / 2;

            var _lock_y =
                _text_y + _text_h / 2 - 50;


            // Lock Shackle

            draw_set_alpha(character_fade);
            draw_set_color(color_locked);

            draw_circle(
                _lock_x,
                _lock_y - 15,
                22,
                true
            );


            // Lock Body

            draw_rectangle(
                _lock_x - 30,
                _lock_y - 5,
                _lock_x + 30,
                _lock_y + 40,
                false
            );


            // Locked Text

            draw_set_halign(fa_center);
            draw_set_valign(fa_middle);

            draw_set_font(fnt_cinzel_medium);
            draw_set_color(color_text);

            draw_text(
                _lock_x,
                _lock_y + 85,
                "CHARACTER LOCKED"
            );

            draw_set_font(fnt_garamond_italic);
            draw_set_color(color_muted);

            draw_text(
                _lock_x,
                _lock_y + 130,
                "Continue your journey to uncover this memory."
            );
        }


        // ================================
        // CHARACTER NAVIGATION BUTTONS
        // ================================

        draw_set_alpha(1);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);

        for (var i = 0; i < character_count; i++) {

            var _ch_card = character_cards[i];

            var _ch_highlight =
                character_highlight[i];

            var _ch_cx =
                (_ch_card.x1 + _ch_card.x2) / 2;

            var _ch_cy =
                (_ch_card.y1 + _ch_card.y2) / 2;


            // Button Background

            draw_set_color(
                merge_color(
                    color_card,
                    make_color_rgb(85, 30, 30),
                    _ch_highlight
                )
            );

            draw_rectangle(
                _ch_card.x1,
                _ch_card.y1,
                _ch_card.x2,
                _ch_card.y2,
                false
            );


            // Button Border

            draw_set_color(
                merge_color(
                    color_border,
                    color_selected,
                    _ch_highlight
                )
            );

            draw_rectangle(
                _ch_card.x1,
                _ch_card.y1,
                _ch_card.x2,
                _ch_card.y2,
                true
            );


            // Button Label

            draw_set_font(fnt_cinzel_small);

            draw_set_color(
                character_unlocked[i]
                    ? color_text
                    : color_locked
            );

            draw_text(
                _ch_cx,
                _ch_cy,
                character_unlocked[i]
                    ? string_upper(character_names[i])
                    : "???"
            );


            // Selected Accent

            if (i == character_selected) {

                draw_set_color(color_accent);

                draw_rectangle(
                    _ch_card.x1,
                    _ch_card.y1,
                    _ch_card.x2,
                    _ch_card.y1 + 3,
                    false
                );
            }
        }

        draw_set_alpha(1);
        draw_set_color(c_white);

        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);

        break;


    // ====================================
    // MEMORY ARTWORK
    // ====================================

    case 2:

        // ================================
        // UNLOCKED MEMORY COUNTER
        // ================================

        var _mem_unlocked_count = 0;

        for (var i = 0; i < memory_count; i++) {

            if (memory_unlocked[i]) {

                _mem_unlocked_count++;
            }
        }

        draw_set_alpha(1);

        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);

        draw_set_font(fnt_garamond_large);
        draw_set_color(color_text);

        draw_text(
            gui_width / 2,
            245,
            string(_mem_unlocked_count)
            + " / "
            + string(memory_count)
            + " Memories Unlocked"
        );


        // ================================
        // MEMORY CARD RENDERER
        // ================================

        for (var i = 0; i < memory_count; i++) {

            var _mem_simple_card = memory_cards[i];
            var _mem_simple_alpha = memory_alpha[i];
            var _mem_simple_scale = memory_scale[i];
            var _mem_simple_highlight = memory_highlight[i];

            if (_mem_simple_alpha <= 0) continue;

            var _mem_simple_cx = (_mem_simple_card.x1 + _mem_simple_card.x2) / 2;
            var _mem_simple_cy = (_mem_simple_card.y1 + _mem_simple_card.y2) / 2;
            var _mem_simple_w = memory_width * _mem_simple_scale;
            var _mem_simple_h = memory_height * _mem_simple_scale;

            // Unlocked: original artwork, no extra frame.
            if (memory_unlocked[i] && sprite_exists(memory_sprites[i])) {
                var _mem_simple_spr = memory_sprites[i];
                var _mem_simple_sw = sprite_get_width(_mem_simple_spr);
                var _mem_simple_sh = sprite_get_height(_mem_simple_spr);
                var _mem_simple_fit = min(_mem_simple_w / _mem_simple_sw, _mem_simple_h / _mem_simple_sh);

                draw_set_alpha(1);
                draw_sprite_ext(
                    _mem_simple_spr, 0,
                    _mem_simple_cx + (sprite_get_xoffset(_mem_simple_spr) - _mem_simple_sw / 2) * _mem_simple_fit,
                    _mem_simple_cy + (sprite_get_yoffset(_mem_simple_spr) - _mem_simple_sh / 2) * _mem_simple_fit,
                    _mem_simple_fit, _mem_simple_fit, 0, c_white,
                    _mem_simple_alpha * lerp(0.78, 1, _mem_simple_highlight)
                );
            }
            else {
                // Locked: plain dark gray slot, no sprite or label.
                var _mem_simple_locked_h = min(_mem_simple_h, _mem_simple_w * 9 / 16);
                draw_set_alpha(_mem_simple_alpha);
                draw_set_color(merge_color(
                    make_color_rgb(35, 35, 35),
                    make_color_rgb(65, 65, 65),
                    _mem_simple_highlight
                ));
                draw_rectangle(
                    _mem_simple_cx - _mem_simple_w / 2,
                    _mem_simple_cy - _mem_simple_locked_h / 2,
                    _mem_simple_cx + _mem_simple_w / 2,
                    _mem_simple_cy + _mem_simple_locked_h / 2,
                    false
                );
            }
        }


        // ================================
        // RESTORE DRAW STATE
        // ================================

        draw_set_alpha(1);
        draw_set_color(c_white);

        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);

        break;


    // ====================================
    // SPECIAL ARTWORK
    // ====================================

    case 3:

        // ================================
        // UNLOCKED SPECIAL COUNTER
        // ================================

        var _sp_unlocked_count = 0;

        for (var i = 0; i < special_count; i++) {

            if (special_unlocked[i]) {

                _sp_unlocked_count++;
            }
        }

        draw_set_alpha(1);

        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);

        draw_set_font(fnt_garamond_large);
        draw_set_color(color_text);

        draw_text(
            gui_width / 2,
            235,
            string(_sp_unlocked_count)
            + " / "
            + string(special_count)
            + " Special Artworks Unlocked"
        );


        // ================================
        // SPECIAL CARD RENDERER
        // ================================

        for (var i = 0; i < special_count; i++) {

            var _sp_simple_card = special_cards[i];
            var _sp_simple_alpha = special_alpha[i];
            var _sp_simple_scale = special_scale[i];
            var _sp_simple_highlight = special_highlight[i];

            if (_sp_simple_alpha <= 0) continue;

            var _sp_simple_cx = (_sp_simple_card.x1 + _sp_simple_card.x2) / 2;
            var _sp_simple_cy = (_sp_simple_card.y1 + _sp_simple_card.y2) / 2;
            var _sp_simple_w = special_width * _sp_simple_scale;
            var _sp_simple_h = special_height * _sp_simple_scale;

            // Unlocked: original artwork, no extra frame.
            if (special_unlocked[i] && sprite_exists(special_sprites[i])) {
                var _sp_simple_spr = special_sprites[i];
                var _sp_simple_sw = sprite_get_width(_sp_simple_spr);
                var _sp_simple_sh = sprite_get_height(_sp_simple_spr);
                var _sp_simple_fit = min(_sp_simple_w / _sp_simple_sw, _sp_simple_h / _sp_simple_sh);

                draw_set_alpha(1);
                draw_sprite_ext(
                    _sp_simple_spr, 0,
                    _sp_simple_cx + (sprite_get_xoffset(_sp_simple_spr) - _sp_simple_sw / 2) * _sp_simple_fit,
                    _sp_simple_cy + (sprite_get_yoffset(_sp_simple_spr) - _sp_simple_sh / 2) * _sp_simple_fit,
                    _sp_simple_fit, _sp_simple_fit, 0, c_white,
                    _sp_simple_alpha * lerp(0.78, 1, _sp_simple_highlight)
                );
            }
            else {
                // Locked: plain dark gray slot, no sprite or label.
                var _sp_simple_locked_h = min(_sp_simple_h, _sp_simple_w * 9 / 16);
                draw_set_alpha(_sp_simple_alpha);
                draw_set_color(merge_color(
                    make_color_rgb(35, 35, 35),
                    make_color_rgb(65, 65, 65),
                    _sp_simple_highlight
                ));
                draw_rectangle(
                    _sp_simple_cx - _sp_simple_w / 2,
                    _sp_simple_cy - _sp_simple_locked_h / 2,
                    _sp_simple_cx + _sp_simple_w / 2,
                    _sp_simple_cy + _sp_simple_locked_h / 2,
                    false
                );
            }
        }


        // ================================
        // RESTORE DRAW STATE
        // ================================

        draw_set_alpha(1);
        draw_set_color(c_white);

        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);

        break;



}

// ========================================
// MESSAGE DISPLAY
// ========================================

draw_set_alpha(1);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

if (msg_timer > 0) {

    draw_set_font(fnt_garamond_large);
    draw_set_color(color_text);

    draw_set_alpha(
        min(1, msg_timer * 3)
    );

    draw_text(
        gui_width / 2,
        895,
        msg
    );

    draw_set_alpha(1);
}


// ========================================
// FOOTER DIVIDER
// ========================================

draw_set_color(color_border);

draw_line(
    120,
    925,
    gui_width - 120,
    925
);


// ========================================
// BACK BUTTON
// ========================================

var _bx1 = back_x - back_width / 2;
var _by1 = back_y - back_height / 2;

var _bx2 = back_x + back_width / 2;
var _by2 = back_y + back_height / 2;

draw_set_color(
    back_hovered
        ? color_selected
        : color_card
);

draw_rectangle(
    _bx1,
    _by1,
    _bx2,
    _by2,
    false
);

draw_set_color(
    back_hovered
        ? color_accent
        : color_border
);

draw_rectangle(
    _bx1,
    _by1,
    _bx2,
    _by2,
    true
);

draw_set_font(fnt_cinzel_small);
draw_set_color(color_text);

draw_text(
    back_x,
    back_y,
    "BACK"
);







// ========================================
// NAVIGATION INSTRUCTIONS
// ========================================

draw_set_alpha(1);

draw_set_halign(fa_right);
draw_set_valign(fa_middle);

draw_set_font(fnt_garamond_small);
draw_set_color(color_muted);

var _navigation_text =
    "A / D or ARROWS: Navigate"
    + "     ENTER / CLICK: Select"
    + "     ESC: Back";

switch (gallery_page) {

    // Character Artwork

    case 1:

        _navigation_text =
            "A / D or ARROWS: Navigate"
            + "     W / S or WHEEL: Scroll"
            + "     ESC: Back";

        break;


    // Memory & Special Artwork

    case 2:
    case 3:

        _navigation_text =
            "WASD or ARROWS: Navigate"
            + "     ENTER / CLICK: View"
            + "     ESC: Back";

        break;


}


// ========================================
// DRAW NAVIGATION INSTRUCTIONS
// ========================================

draw_text(gui_width - 120, 970, _navigation_text);

// ========================================
// FADE OVERLAY
// ========================================

var _fade = max(
    fade_in_alpha,
    transition_alpha
);

if (_fade > 0) {

    draw_set_alpha(_fade);
    draw_set_color(c_black);

    draw_rectangle(
        0,
        0,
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

draw_set_halign(fa_left);
draw_set_valign(fa_top);