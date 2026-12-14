
// ========================================
// SAVE ARC PROGRESSION
// ========================================

function save_arc_progress(_arc)
{
    ini_open("save.ini");

    var _key = "arc_" + string(_arc);
    var _section = "inventory_arc_" + string(_arc);

    // Unlock chapter

    ini_write_real("progress", _key, 1);

	// ARC 6 - Narrative chapter only

if (_arc == 6)
{
    ini_close();
    return;
}

    // Save initial inventory only once

    if (!ini_key_exists(_section, "saved"))
    {
        ini_write_real(
            _section,
            "has_wood_weapon",
            global.has_wood_weapon
        );

        ini_write_real(
            _section,
            "has_linggis",
            global.has_linggis
        );

        ini_write_real(
            _section,
            "has_kapak",
            global.has_kapak
        );

        ini_write_real(
            _section,
            "weapon_current",
            global.weapon_current
        );

        ini_write_real(_section, "saved", 1);
    }

    ini_close();
}


// ========================================
// CHECK ARC UNLOCK
// ========================================

function arc_is_unlocked(_arc)
{
    ini_open("save.ini");

    var _value = ini_read_real(
        "progress",
        "arc_" + string(_arc),
        0
    );

    ini_close();

    return _value == 1;
}


// ========================================
// RESTORE ARC INVENTORY
// ========================================

function load_arc_inventory(_arc)
{
    // Default inventory for legacy save data

    global.has_wood_weapon = (_arc >= 2);
    global.has_linggis = (_arc >= 3);
    global.has_kapak = (_arc == 3);

    global.weapon_current = 0;

    // Read saved chapter inventory

    var _section =
        "inventory_arc_" + string(_arc);

    ini_open("save.ini");

    var _saved = ini_read_real(
        _section,
        "saved",
        0
    );

    if (_saved == 1)
    {
        global.has_wood_weapon = (
            ini_read_real(
                _section,
                "has_wood_weapon",
                0
            ) == 1
        );

        global.has_linggis = (
            ini_read_real(
                _section,
                "has_linggis",
                0
            ) == 1
        );

        global.has_kapak = (
            ini_read_real(
                _section,
                "has_kapak",
                0
            ) == 1
        );

        global.weapon_current = clamp(
            floor(ini_read_real(
                _section,
                "weapon_current",
                0
            )),
            0,
            3
        );
    }

    ini_close();

    // Prevent equipping an unowned weapon

    if (global.weapon_current != 0)
    {
        if (!weapon_owned(global.weapon_current))
        {
            global.weapon_current = 0;
        }
    }

    global.wood_taken = global.has_wood_weapon;
}



// ========================================
// LOAD CHAPTER
// ========================================

function load_arc(_arc)
{
    // Validate chapter availability

    if (_arc < 1 || _arc > 6)
    {
        return false;
    }

    if (!arc_is_unlocked(_arc))
    {
        return false;
    }

    // Determine target room

    var _target_room = noone;

    switch (_arc)
    {
        case 1:
            _target_room = ARC_1_Cutscene;
            break;

        case 2:
            _target_room = ARC_2;
            break;

        case 3:
            _target_room = ARC_3;
            break;

        case 4:
            _target_room = ARC_4;
            break;

        case 5:
            _target_room = ARC_5;
            break;

        case 6:
            _target_room = ARC_6;
            break;
    }

    if (_target_room == noone)
    {
        return false;
    }

    // Reset previous gameplay state

    game_reset_all();

// Restore inventory for combat chapters only

if (_arc >= 1 && _arc <= 5)
{
    load_arc_inventory(_arc);
}

    // Stop previous audio

    audio_stop_all();

    // Enter chapter

    room_goto(_target_room);

    return true;
}



// ========================================
// SAVE TRUE ENDING COMPLETION
// ========================================

function save_true_ending()
{
    ini_open("save.ini");

    // Permanent Completion Status

    ini_write_real(
        "completion",
        "true_ending",
        1
    );

    // Unlock ARC 6 Memory Artwork

    ini_write_real(
        "MemoryArtwork",
        "arc6",
        1
    );

    ini_close();

    show_debug_message(
        "[SAVE] True Ending Completed."
    );

    return true;
}


// ========================================
// CHECK TRUE ENDING COMPLETION
// ========================================

function is_true_ending_completed()
{
    if (!file_exists("save.ini"))
    {
        return false;
    }

    ini_open("save.ini");

    var _completed = ini_read_real(
        "completion",
        "true_ending",
        0
    );

    ini_close();

    return (_completed == 1);
}
