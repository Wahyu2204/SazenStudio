
// ========================================
// SPECIAL ARTWORK UNLOCK
// ========================================

function gallery_unlock_special(_key) {

    _key = string_lower(string(_key));

    // ====================================
    // VALID SPECIAL ARTWORK KEYS
    // ====================================

    var _valid_keys = [
        "sazen",
        "aris",
        "fahmi",
        "miftah",
        "nicky",
        "wahyu",
        "arya"
    ];

    var _valid = false;

    for (var i = 0; i < array_length(_valid_keys); i++) {

        if (_valid_keys[i] == _key) {

            _valid = true;

            break;
        }
    }


    // ====================================
    // VALIDATION
    // ====================================

    if (!_valid) {

        show_debug_message(
            "[GALLERY] Invalid special key: " + _key
        );

        return false;
    }


    // ====================================
    // CHECK EXISTING UNLOCK
    // ====================================

    ini_open("save.ini");

    var _already_unlocked = (

        ini_read_real(
            "SpecialArtwork",
            _key,
            0
        ) == 1
    );

    if (_already_unlocked) {

        ini_close();

        return false;
    }


    // ====================================
    // SAVE PERMANENT UNLOCK
    // ====================================

    ini_write_real(
        "SpecialArtwork",
        _key,
        1
    );

    ini_close();


    // ====================================
    // DEBUG MESSAGE
    // ====================================

    show_debug_message(
        "[GALLERY] Special Artwork Unlocked: " + _key
    );

    return true;
}


// ========================================
// CHECK SPECIAL ARTWORK UNLOCK
// ========================================

function gallery_is_special_unlocked(_key) {

    _key = string_lower(string(_key));

    ini_open("save.ini");

    var _unlocked = (

        ini_read_real(
            "SpecialArtwork",
            _key,
            0
        ) == 1
    );

    ini_close();

    return _unlocked;
}
