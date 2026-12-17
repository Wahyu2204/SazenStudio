// ========================================
// GET CHARACTER PORTRAIT
// ========================================

function scr_dialogue_portrait(_character, _emotion) {

    switch (string_lower(_character)) {

        // BASKARA
        case "baskara":

            switch (string_lower(_emotion)) {

                case "angry":
                    return spr_portrait_baskara_angry;

                case "happy":
                    return spr_portrait_baskara_happy;

                case "sad":
                    return spr_portrait_baskara_sad;

                default:
                    return spr_portrait_baskara_normal;
            }

        // NADA
        case "nada":

            switch (string_lower(_emotion)) {

                case "so_happy":
                    return spr_portrait_nada_so_happy;

                case "so_so_happy":
                    return spr_portrait_nada_so_so_happy;

                default:
                    return spr_portrait_nada_happy;
            }
    }

    return -1;
}


// ========================================
// LOAD DIALOGUE LINE
// ========================================

function scr_dialogue_load_line() {

    var _line = dialogue_lines[dialogue_index];

    // Reset Choice State
    choice_active = false;
    choice_options = [];
    choice_index = 0;

    // Check Dialogue Choice
    if (variable_struct_exists(_line, "choices")) {

        choice_active = true;
        choice_options = _line.choices;

        current_name = "Baskara";
        current_text = "";
		current_portrait = scr_dialogue_portrait(
		    "Baskara",
		    "sad"
		);

        visible_characters = 0;
        text_finished = true;
        input_delay = 0.15;

        return;
    }

    current_name = _line.character;
    current_text = _line.text;


	// ========================================
	// CHARACTER PORTRAIT
	// ========================================

	var _emotion = "normal";

	if (variable_struct_exists(_line, "emotion")) {

	    _emotion = _line.emotion;
	}

	current_portrait = scr_dialogue_portrait(
	    current_name,
	    _emotion
	);

	// Portrait Safety
	if (current_portrait != -1) {

	    if (!sprite_exists(current_portrait)) {

	        current_portrait = -1;
	    }
	}

    // Reset Typewriter
    visible_characters = 0;
    text_finished = false;
    input_delay = 0.15;
}


// ========================================
// START DIALOGUE
// ========================================

// ========================================
// START DIALOGUE
// ========================================

function scr_dialogue_start(_lines) {

    // Check Dialogue Controller
    if (!instance_exists(obj_dialogue_controller)) {

        show_debug_message(
            "ERROR: Dialogue Controller not found!"
        );

        return false;
    }

    // Validate Dialogue Data
    if (!is_array(_lines)) {
        return false;
    }

    if (array_length(_lines) == 0) {
        return false;
    }

    // Prevent Duplicate Dialogue
    if (global.dialogue_active) {
        return false;
    }

    // Initialize Dialogue
    with (obj_dialogue_controller) {

        dialogue_lines = _lines;
        dialogue_index = 0;

        dialogue_completed = false;

        global.dialogue_active = true;

        scr_dialogue_load_line();

        show_debug_message(
            "SUCCESS: Dialogue Started!"
        );
    }

    return true;
}

// ========================================
// END DIALOGUE
// ========================================

// ========================================
// END DIALOGUE
// ========================================

function scr_dialogue_end() {

    if (!global.dialogue_active) {
        return false;
    }

    global.dialogue_active = false;

    with (obj_dialogue_controller) {

        dialogue_completed = true;

        // Reset Dialogue Data
        dialogue_lines = [];
        dialogue_index = 0;

        current_name = "";
        current_text = "";
        current_portrait = -1;

        // Reset Typewriter
        visible_characters = 0;
        text_finished = false;
        input_delay = 0;

        // Reset Dialogue Choice
        choice_active = false;
        choice_options = [];
        choice_index = 0;
    }

    show_debug_message(
        "SUCCESS: Dialogue Completed!"
    );

    return true;
}
