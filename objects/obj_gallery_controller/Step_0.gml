// ========================================
// DELTA TIME
// ========================================

var _dt = min(delta_time / 1000000, 0.05);

glow_time += _dt;

if (gallery_page == 4) {
    memory_view_alpha = min(1, memory_view_alpha + _dt / memory_view_duration);
}


// ========================================
// FADE IN
// ========================================

fade_in_alpha = max(
    0,
    fade_in_alpha - (_dt / fade_in_duration)
);


// ========================================
// MESSAGE TIMER
// ========================================

msg_timer = max(0, msg_timer - _dt);


// ========================================
// PAGE TRANSITION
// ========================================

if (transition_active) {

    // Fade Out

    if (transition_phase == 0) {

        transition_alpha = min(
            1,
            transition_alpha
            + (_dt / transition_duration)
        );

        if (transition_alpha >= 1) {

            // Return to Main Menu

            if (transition_target == -1) {

                room_goto(Main_Menu);
                exit;
            }


            // Change Gallery Page

            previous_page = gallery_page;
            gallery_page = transition_target;


            // ========================================
            // RESET MEMORY ENTRANCE
            // ========================================

            if (gallery_page == 2 && previous_page == 0) {

                memory_timer = 0;

                memory_hovered = -1;
                memory_previous_selected = -1;

                memory_alpha = array_create(
                    memory_count,
                    0
                );

                memory_scale = array_create(
                    memory_count,
                    1
                );

                memory_highlight = array_create(
                    memory_count,
                    0
                );
            }


            // ========================================
            // RESET SPECIAL ENTRANCE
            // ========================================

            if (gallery_page == 3 && previous_page == 0) {

                special_timer = 0;

                special_hovered = -1;
                special_previous_selected = -1;

                special_alpha = array_create(
                    special_count,
                    0
                );

                special_scale = array_create(
                    special_count,
                    1
                );

                special_highlight = array_create(
                    special_count,
                    0
                );
            }


			// ========================================
			// RESET ARTWORK PREVIEW STATE
			// ========================================

			if (gallery_page == 4) {







			    memory_view_alpha = 0;


			}


            // Reset Transition State

            transition_phase = 1;

            category_hovered = -1;
            back_hovered = false;

            mouse_last_x = -1;
            mouse_last_y = -1;

            previous_selected = -1;
        }
    }


    // Fade In

    else {

        transition_alpha = max(
            0,
            transition_alpha
            - (_dt / transition_duration)
        );

        if (transition_alpha <= 0) {

            transition_active = false;
            transition_target = -1;
            transition_phase = 0;

            input_delay = 0.15;
        }
    }

    exit;
}


// ========================================
// INPUT DELAY
// ========================================

if (input_delay > 0) {

    input_delay = max(
        0,
        input_delay - _dt
    );

    exit;
}


// ========================================
// MOUSE INPUT
// ========================================

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

var _mouse_moved =
    (_mx != mouse_last_x)
    || (_my != mouse_last_y);

var _mouse_click =
    mouse_check_button_pressed(mb_left);

mouse_last_x = _mx;
mouse_last_y = _my;


// ========================================
// KEYBOARD INPUT
// ========================================

var _left =
    keyboard_check_pressed(vk_left)
    || keyboard_check_pressed(ord("A"));

var _right =
    keyboard_check_pressed(vk_right)
    || keyboard_check_pressed(ord("D"));

var _confirm =
    keyboard_check_pressed(vk_enter);

var _cancel =
    keyboard_check_pressed(vk_escape);


// ========================================
// BACK BUTTON HOVER
// ========================================

back_hovered = gallery_page != 4 && point_in_rectangle(

    _mx,
    _my,

    back_x - back_width / 2,
    back_y - back_height / 2,

    back_x + back_width / 2,
    back_y + back_height / 2
);


// ========================================
// BACK BUTTON INPUT
// ========================================

if (_cancel || (_mouse_click && back_hovered)) {

    if (audio_is_playing(back_audio_id)) {

        audio_stop_sound(back_audio_id);
    }

    back_audio_id = audio_play_sound(
        snd_menu_back,
        10,
        false
    );

    audio_sound_gain(
        back_audio_id,
        back_volume,
        0
    );

    switch (gallery_page) {

        case 0:
            start_page_transition(-1);
            break;

        case 1:
        case 2:
        case 3:
            start_page_transition(0);
            break;

        case 4:
            start_page_transition(previous_page);
            break;
    }

    exit;
}


// ========================================
// GALLERY PAGE HANDLER
// ========================================

switch (gallery_page) {

    // ====================================
    // CATEGORY SELECTION
    // ====================================

    case 0:

        category_hovered = -1;


        // ================================
        // MOUSE HOVER
        // ================================

        for (var i = 0; i < category_count; i++) {

            var _card = category_cards[i];

            if (point_in_rectangle(

                _mx,
                _my,

                _card.x1,
                _card.y1,

                _card.x2,
                _card.y2
            )) {

                category_hovered = i;

                break;
            }
        }


        // ================================
        // MOUSE SELECTION
        // ================================

        if (category_hovered != -1) {

            if (_mouse_moved || _mouse_click) {

                category_selected = category_hovered;
            }
        }


        // ================================
        // KEYBOARD NAVIGATION
        // ================================

        if (_left) {

            category_selected = (
                category_selected
                - 1
                + category_count
            ) mod category_count;
        }

        if (_right) {

            category_selected = (
                category_selected + 1
            ) mod category_count;
        }


        // ================================
        // HOVER SOUND
        // ================================

        if (category_selected != previous_selected) {

            if (previous_selected != -1) {

                if (audio_is_playing(hover_audio_id)) {

                    audio_stop_sound(hover_audio_id);
                }

                hover_audio_id = audio_play_sound(
                    snd_menu_hover,
                    10,
                    false
                );

                audio_sound_gain(
                    hover_audio_id,
                    hover_volume,
                    0
                );
            }

            previous_selected = category_selected;
        }


        // ================================
        // CATEGORY CONFIRMATION
        // ================================

        if (
            _confirm
            || (
                _mouse_click
                && category_hovered != -1
            )
        ) {

            if (audio_is_playing(click_audio_id)) {

                audio_stop_sound(click_audio_id);
            }

            click_audio_id = audio_play_sound(
                snd_menu_click,
                10,
                false
            );

            audio_sound_gain(
                click_audio_id,
                click_volume,
                0
            );


            // Transition Sound

            if (audio_is_playing(whoosh_audio_id)) {

                audio_stop_sound(whoosh_audio_id);
            }

            whoosh_audio_id = audio_play_sound(
                snd_gallery_whoosh,
                10,
                false
            );

            audio_sound_gain(
                whoosh_audio_id,
                whoosh_volume,
                0
            );


            // Open Selected Category

            start_page_transition(
                category_selected + 1
            );

            exit;
        }


        // ================================
        // CARD ANIMATION
        // ================================

        var _anim = 1 - exp(
            -animation_speed * _dt
        );

        for (var i = 0; i < category_count; i++) {

            var _selected =
                (i == category_selected)
                && !back_hovered;

            var _target_highlight =
                _selected ? 1 : 0;

            var _target_scale =
                _selected ? card_scale_max : 1;

            card_highlight[i] = lerp(

                card_highlight[i],
                _target_highlight,
                _anim
            );

            card_scale[i] = lerp(

                card_scale[i],
                _target_scale,
                _anim
            );
        }

        break;


    // ====================================
    // CHARACTER ARTWORK
    // ====================================

    case 1:

        var _old_character = character_selected;

        character_hovered = -1;


        // ================================
        // MOUSE HOVER
        // ================================

        for (var i = 0; i < character_count; i++) {

            var _char_card = character_cards[i];

            if (point_in_rectangle(

                _mx,
                _my,

                _char_card.x1,
                _char_card.y1,

                _char_card.x2,
                _char_card.y2
            )) {

                character_hovered = i;

                break;
            }
        }


        // ================================
        // MOUSE SELECTION
        // ================================

        if (_mouse_click && character_hovered != -1) {

            character_selected = character_hovered;
        }


        // ================================
        // KEYBOARD NAVIGATION
        // ================================

        if (_left) {

            character_selected = (
                character_selected
                - 1
                + character_count
            ) mod character_count;
        }

        if (_right) {

            character_selected = (
                character_selected + 1
            ) mod character_count;
        }


        // ================================
        // CHARACTER CHANGE
        // ================================

        if (character_selected != _old_character) {

            lore_scroll = 0;
            lore_scroll_target = 0;
            lore_scroll_max = 0;

            character_fade = 0;


            // Navigation Sound

            if (audio_is_playing(hover_audio_id)) {

                audio_stop_sound(hover_audio_id);
            }

            hover_audio_id = audio_play_sound(
                snd_menu_hover,
                10,
                false
            );

            audio_sound_gain(
                hover_audio_id,
                hover_volume,
                0
            );
        }


        // ================================
        // LORE SCROLL INPUT
        // ================================

        if (character_unlocked[character_selected]) {

            var _inside_lore = point_in_rectangle(

                _mx,
                _my,

                character_lore_x,
                character_lore_y,

                character_lore_x + character_lore_width,
                character_lore_y + character_lore_height
            );


            // Mouse Wheel

            if (_inside_lore) {

                if (mouse_wheel_up()) {

                    lore_scroll_target -=
                        lore_scroll_speed;
                }

                if (mouse_wheel_down()) {

                    lore_scroll_target +=
                        lore_scroll_speed;
                }
            }


            // Keyboard Scroll

            if (
                keyboard_check(vk_up)
                || keyboard_check(ord("W"))
            ) {

                lore_scroll_target -=
                    lore_scroll_speed * 6 * _dt;
            }

            if (
                keyboard_check(vk_down)
                || keyboard_check(ord("S"))
            ) {

                lore_scroll_target +=
                    lore_scroll_speed * 6 * _dt;
            }
        }

        else {

            lore_scroll_target = 0;
            lore_scroll = 0;
        }


        // ================================
        // SCROLL LIMIT
        // ================================

        lore_scroll_target = clamp(

            lore_scroll_target,

            0,
            lore_scroll_max
        );


        // ================================
        // SMOOTH SCROLL
        // ================================

        lore_scroll = lerp(

            lore_scroll,
            lore_scroll_target,

            1 - exp(-lore_scroll_smooth * _dt)
        );

        lore_scroll = clamp(

            lore_scroll,

            0,
            lore_scroll_max
        );


        // ================================
        // CHARACTER FADE ANIMATION
        // ================================

        character_fade = min(

            1,

            character_fade
            + character_fade_speed * _dt
        );


        // ================================
        // NAVIGATION HIGHLIGHT
        // ================================

        var _char_anim =
            1 - exp(-animation_speed * _dt);

        for (var i = 0; i < character_count; i++) {

            var _target = 0;

            if (i == character_selected) {

                _target = 1;
            }

            else if (i == character_hovered) {

                _target = 0.4;
            }

            character_highlight[i] = lerp(

                character_highlight[i],
                _target,
                _char_anim
            );
        }

        break;


    // ====================================
    // MEMORY ARTWORK
    // ====================================

    case 2:

        // ================================
        // ENTRANCE ANIMATION TIMER
        // ================================

        memory_timer += _dt;

        memory_hovered = -1;


        // ================================
        // MOUSE HOVER
        // ================================

        for (var i = 0; i < memory_count; i++) {

            var _memory_card = memory_cards[i];

            if (point_in_rectangle(

                _mx,
                _my,

                _memory_card.x1,
                _memory_card.y1,

                _memory_card.x2,
                _memory_card.y2
            )) {

                memory_hovered = i;

                break;
            }
        }


        // ================================
        // MOUSE SELECTION
        // ================================

        if (memory_hovered != -1) {

            if (_mouse_moved || _mouse_click) {

                memory_selected = memory_hovered;
            }
        }


        // ================================
        // KEYBOARD INPUT
        // ================================

        var _up =
            keyboard_check_pressed(vk_up)
            || keyboard_check_pressed(ord("W"));

        var _down =
            keyboard_check_pressed(vk_down)
            || keyboard_check_pressed(ord("S"));


        // ================================
        // GRID NAVIGATION
        // ================================

        var _column =
            memory_selected mod memory_columns;

        var _row =
            memory_selected div memory_columns;


        // Move Left

        if (_left) {

            _column = (
                _column - 1 + memory_columns
            ) mod memory_columns;
        }


        // Move Right

        if (_right) {

            _column = (
                _column + 1
            ) mod memory_columns;
        }


        // Move Up

        if (_up) {

            _row = (
                _row - 1 + memory_rows
            ) mod memory_rows;
        }


        // Move Down

        if (_down) {

            _row = (
                _row + 1
            ) mod memory_rows;
        }


        // Update Selected Index

        memory_selected = clamp(

            _row * memory_columns + _column,

            0,
            memory_count - 1
        );


        // ================================
        // NAVIGATION SOUND
        // ================================

        if (memory_selected != memory_previous_selected) {

            if (memory_previous_selected != -1) {

                if (audio_is_playing(hover_audio_id)) {

                    audio_stop_sound(hover_audio_id);
                }

                hover_audio_id = audio_play_sound(
                    snd_menu_hover,
                    10,
                    false
                );

                audio_sound_gain(
                    hover_audio_id,
                    hover_volume,
                    0
                );
            }

            memory_previous_selected = memory_selected;
        }


        // ================================
        // OPEN ARTWORK
        // ================================

        if (
            _confirm
            || (
                _mouse_click
                && memory_hovered != -1
            )
        ) {

            if (
                _mouse_click
                && memory_hovered != -1
            ) {

                memory_selected = memory_hovered;
            }


            // Click Sound

            if (audio_is_playing(click_audio_id)) {

                audio_stop_sound(click_audio_id);
            }

            click_audio_id = audio_play_sound(
                snd_menu_click,
                10,
                false
            );

            audio_sound_gain(
                click_audio_id,
                click_volume,
                0
            );


            // ============================
            // UNLOCKED ARTWORK
            // ============================

            if (memory_unlocked[memory_selected]) {

                memory_preview_index =
                    memory_selected;

                special_preview_index = -1;

                preview_sprite =
                    memory_sprites[memory_selected];

                memory_view_alpha = 0;



                msg = "";
                msg_timer = 0;


                // Transition Sound

                if (audio_is_playing(whoosh_audio_id)) {

                    audio_stop_sound(whoosh_audio_id);
                }

                whoosh_audio_id = audio_play_sound(
                    snd_gallery_whoosh,
                    10,
                    false
                );

                audio_sound_gain(
                    whoosh_audio_id,
                    whoosh_volume,
                    0
                );


                // Open Artwork Preview

                start_page_transition(4);

                exit;
            }


            // ============================
            // LOCKED ARTWORK
            // ============================

            else {

                msg =
                    "This memory has not been unlocked.";

                msg_timer = msg_duration;
            }
        }


        // ================================
        // CARD ANIMATION
        // ================================

        var _memory_anim =
            1 - exp(-animation_speed * _dt);

        for (var i = 0; i < memory_count; i++) {

            // Entrance Animation

            var _delay =
                i * memory_entrance_delay;

            memory_alpha[i] = clamp(

                (memory_timer - _delay)
                    / memory_entrance_duration,

                0,
                1
            );


            // Selected State

            var _memory_selected_state =
                (i == memory_selected)
                && !back_hovered;


            // Highlight Target

            var _memory_target_highlight =
                _memory_selected_state ? 1 : 0;


            // Scale Target

            var _memory_target_scale =
                _memory_selected_state
                ? memory_scale_max : 1;


            // Smooth Highlight

            memory_highlight[i] = lerp(

                memory_highlight[i],
                _memory_target_highlight,
                _memory_anim
            );


            // Smooth Scale

            memory_scale[i] = lerp(

                memory_scale[i],
                _memory_target_scale,
                _memory_anim
            );
        }

        break;


    // ====================================
    // SPECIAL ARTWORK
    // ====================================

    case 3:

        // ================================
        // ENTRANCE ANIMATION TIMER
        // ================================

        special_timer += _dt;

        special_hovered = -1;


        // ================================
        // MOUSE HOVER
        // ================================

        for (var i = 0; i < special_count; i++) {

            var _special_card = special_cards[i];

            if (point_in_rectangle(

                _mx,
                _my,

                _special_card.x1,
                _special_card.y1,

                _special_card.x2,
                _special_card.y2
            )) {

                special_hovered = i;

                break;
            }
        }


        // ================================
        // MOUSE SELECTION
        // ================================

        if (special_hovered != -1) {

            if (_mouse_moved || _mouse_click) {

                special_selected = special_hovered;
            }
        }


        // ================================
        // KEYBOARD INPUT
        // ================================

        var _special_up =
            keyboard_check_pressed(vk_up)
            || keyboard_check_pressed(ord("W"));

        var _special_down =
            keyboard_check_pressed(vk_down)
            || keyboard_check_pressed(ord("S"));


        // ================================
        // GRID NAVIGATION
        // ================================

        var _special_row =
            special_selected div special_columns;

        var _special_column =
            special_selected mod special_columns;

        var _special_row_count = min(

            special_columns,

            special_count
            - _special_row * special_columns
        );


        // Move Left

        if (_left) {

            _special_column = (

                _special_column
                - 1
                + _special_row_count

            ) mod _special_row_count;
        }


        // Move Right

        if (_right) {

            _special_column = (

                _special_column + 1

            ) mod _special_row_count;
        }


        // Update Horizontal Selection

        special_selected =

            _special_row * special_columns
            + _special_column;


        // ================================
        // VERTICAL NAVIGATION
        // ================================

        if (_special_up || _special_down) {

            var _special_current =
                special_cards[special_selected];

            var _special_current_x =

                (_special_current.x1
                + _special_current.x2) / 2;


            // Determine Target Row

            var _special_target_row =
                _special_row;

            if (_special_up) {

                _special_target_row = (

                    _special_row
                    - 1
                    + special_rows

                ) mod special_rows;
            }

            else if (_special_down) {

                _special_target_row = (

                    _special_row + 1

                ) mod special_rows;
            }


            // Find Closest Card

            var _special_best_index =
                special_selected;

            var _special_best_distance =
                gui_width + 1;

            for (var i = 0; i < special_count; i++) {

                if (
                    i div special_columns
                    != _special_target_row
                ) {

                    continue;
                }

                var _special_candidate =
                    special_cards[i];

                var _special_candidate_x =

                    (_special_candidate.x1
                    + _special_candidate.x2) / 2;

                var _special_distance = abs(

                    _special_candidate_x
                    - _special_current_x
                );

                if (
                    _special_distance
                    < _special_best_distance
                ) {

                    _special_best_distance =
                        _special_distance;

                    _special_best_index = i;
                }
            }

            special_selected =
                _special_best_index;
        }


        // ================================
        // NAVIGATION SOUND
        // ================================

        if (
            special_selected
            != special_previous_selected
        ) {

            if (special_previous_selected != -1) {

                if (audio_is_playing(hover_audio_id)) {

                    audio_stop_sound(hover_audio_id);
                }

                hover_audio_id = audio_play_sound(
                    snd_menu_hover,
                    10,
                    false
                );

                audio_sound_gain(
                    hover_audio_id,
                    hover_volume,
                    0
                );
            }

            special_previous_selected =
                special_selected;
        }


        // ================================
        // OPEN SPECIAL ARTWORK
        // ================================

        if (
            _confirm
            || (
                _mouse_click
                && special_hovered != -1
            )
        ) {

            if (
                _mouse_click
                && special_hovered != -1
            ) {

                special_selected =
                    special_hovered;
            }


            // Click Sound

            if (audio_is_playing(click_audio_id)) {

                audio_stop_sound(click_audio_id);
            }

            click_audio_id = audio_play_sound(
                snd_menu_click,
                10,
                false
            );

            audio_sound_gain(
                click_audio_id,
                click_volume,
                0
            );


            // ============================
            // UNLOCKED SPECIAL ARTWORK
            // ============================

            if (special_unlocked[special_selected]) {

                special_preview_index =
                    special_selected;

                memory_preview_index = -1;

                preview_sprite =
                    special_sprites[special_selected];


                // Reset Shared Preview State

                memory_view_alpha = 0;



                msg = "";
                msg_timer = 0;


                // Transition Sound

                if (audio_is_playing(whoosh_audio_id)) {

                    audio_stop_sound(whoosh_audio_id);
                }

                whoosh_audio_id = audio_play_sound(
                    snd_gallery_whoosh,
                    10,
                    false
                );

                audio_sound_gain(
                    whoosh_audio_id,
                    whoosh_volume,
                    0
                );


                // Open Artwork Preview

                start_page_transition(4);

                exit;
            }


            // ============================
            // LOCKED SPECIAL ARTWORK
            // ============================

            else {

                msg =
                    "Discover hidden secrets to unlock this artwork.";

                msg_timer = msg_duration;
            }
        }


        // ================================
        // CARD ANIMATION
        // ================================

        var _special_anim =
            1 - exp(-animation_speed * _dt);

        for (var i = 0; i < special_count; i++) {

            // Entrance Animation

            var _special_delay =
                i * special_entrance_delay;

            special_alpha[i] = clamp(

                (special_timer - _special_delay)
                    / special_entrance_duration,

                0,
                1
            );


            // Selected State

            var _special_selected_state =
                (i == special_selected)
                && !back_hovered;


            // Highlight Target

            var _special_target_highlight =
                _special_selected_state ? 1 : 0;


            // Scale Target

            var _special_target_scale =
                _special_selected_state
                    ? special_scale_max
                    : 1;


            // Smooth Highlight

            special_highlight[i] = lerp(

                special_highlight[i],
                _special_target_highlight,
                _special_anim
            );


            // Smooth Scale

            special_scale[i] = lerp(

                special_scale[i],
                _special_target_scale,
                _special_anim
            );
        }

        break;



// ====================================
// ARTWORK PREVIEW
// ====================================
case 4:
    if (!preview_is_valid()) {
        start_page_transition(previous_page == 3 ? 3 : 2);
        exit;
    }
    break;
}