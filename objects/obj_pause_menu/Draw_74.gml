
// ========================================
// PAUSE MENU - DRAW GUI BEGIN
// ECHOES OF THE TICKING MIND
// ========================================


// ========================================
// 1. LIFECYCLE PROTECTION
// ========================================

if (pause_released) exit;


// ========================================
// 2. CAPTURE AND FREEZE GAMEPLAY
// ========================================

if (!pause_frozen) {

    // ------------------------------------
    // 2.1 Capture gameplay snapshot
    // ------------------------------------

    if (surface_exists(application_surface)) {

        pause_snapshot_width =
            surface_get_width(application_surface);

        pause_snapshot_height =
            surface_get_height(application_surface);

        pause_surface = surface_create(
            pause_snapshot_width,
            pause_snapshot_height
        );

        if (surface_exists(pause_surface)) {

            surface_copy(
                pause_surface,
                0,
                0,
                application_surface
            );

            // --------------------------------
            // Create snapshot backup buffer
            // --------------------------------

            var _buffer_size =
                pause_snapshot_width *
                pause_snapshot_height * 4;

            pause_buffer = buffer_create(
                _buffer_size,
                buffer_fixed,
                1
            );

            if (buffer_exists(pause_buffer)) {

                buffer_get_surface(
                    pause_buffer,
                    pause_surface,
                    0
                );
            }
        }
    }


    // ------------------------------------
    // 2.2 Stop player movement audio
    // ------------------------------------

    with (obj_player) {

        if (variable_instance_exists(
            id,
            "walk_sfx_id"
        )) {

            if (walk_sfx_id != noone) {

                if (audio_is_playing(walk_sfx_id)) {

                    audio_stop_sound(walk_sfx_id);
                }
            }

            walk_sfx_id = noone;
        }
    }


    // ------------------------------------
    // 2.3 Register active gameplay instances
    // ------------------------------------

    var _count = instance_number(all);

    for (var i = 0; i < _count; i++) {

        var _inst = instance_find(all, i);

        if (_inst == noone || _inst == id) {

            continue;
        }

        var _obj = _inst.object_index;

        // Keep interface and controllers active

        if (_obj == obj_bgm_controller
            || _obj == obj_brightness_controller
            || _obj == obj_menu_settings
            || _obj == obj_pause_confirm
            || _obj == obj_pause_menu) {

            continue;
        }

        array_push(
            paused_instances,
            _inst
        );
    }


    // ------------------------------------
    // 2.4 Freeze registered instances
    // ------------------------------------

    for (
        var i = 0;
        i < array_length(paused_instances);
        i++
    ) {

        instance_deactivate_object(
            paused_instances[i]
        );
    }

    pause_frozen = true;
}


// ========================================
// 3. SNAPSHOT RECOVERY
// ========================================

if (!surface_exists(pause_surface)) {

    if (buffer_exists(pause_buffer)
        && pause_snapshot_width > 0
        && pause_snapshot_height > 0) {

        pause_surface = surface_create(
            pause_snapshot_width,
            pause_snapshot_height
        );

        if (surface_exists(pause_surface)) {

            buffer_set_surface(
                pause_buffer,
                pause_surface,
                0
            );
        }
    }
}


// ========================================
// 4. DRAW FROZEN GAMEPLAY BACKGROUND
// ========================================

var _gui_w = display_get_gui_width();
var _gui_h = display_get_gui_height();

// Black fallback

draw_set_alpha(1);
draw_set_color(c_black);

draw_rectangle(
    0,
    0,
    _gui_w,
    _gui_h,
    false
);

draw_set_color(c_white);


// Draw preserved gameplay snapshot

if (surface_exists(pause_surface)) {

    draw_surface_stretched(
        pause_surface,
        0,
        0,
        _gui_w,
        _gui_h
    );
}


// ========================================
// 5. RESTORE DRAW STATE
// ========================================

draw_set_alpha(1);
draw_set_color(c_white);
