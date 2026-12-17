// ========================================
 // SETTINGS & GUI
 // ========================================

settings_init();

gui_width = 1920;
gui_height = 1080;

display_set_gui_size(gui_width, gui_height);


// ========================================
// GALLERY PAGE STATE
// ========================================

// 0 = Category Selection
// 1 = Character Artwork
// 2 = Memory Artwork
// 3 = Special Artwork
// 4 = Artwork Preview

gallery_page = 0;
previous_page = 0;


// ========================================
// GALLERY TITLE
// ========================================

title_x = gui_width / 2;
title_y = 100;

gallery_title = "GALLERY";
gallery_subtitle = "Fragments of memories and forgotten moments.";


// ========================================
// CATEGORY DATA
// ========================================

category_names = [
    "CHARACTER ARTWORK",
    "MEMORY ARTWORK",
    "SPECIAL ARTWORK"
];

category_descriptions = [
    "Discover the souls behind the story.",
    "Revisit fragments of the past.",
    "Uncover hidden memories."
];

category_sprites = [
    spr_gallery_cover_character,
    spr_gallery_cover_memory,
    spr_gallery_cover_special
];

category_count = array_length(category_names);


// ========================================
// CATEGORY CARD LAYOUT
// ========================================

card_width = 480;
card_height = 600;
card_spacing = 40;

card_total_width =
    (category_count * card_width)
    + ((category_count - 1) * card_spacing);

card_start_x =
    (gui_width - card_total_width) / 2;

card_start_y = 240;

category_cards = array_create(category_count);

for (var i = 0; i < category_count; i++) {

    var _x = card_start_x
        + i * (card_width + card_spacing);

    category_cards[i] = {
        x1 : _x,
        y1 : card_start_y,
        x2 : _x + card_width,
        y2 : card_start_y + card_height
    };
}


// ========================================
// ARTWORK COUNTS
// ========================================

character_count = 4;
memory_count = 10;
special_count = 7;

character_selected = 0;
memory_selected = 0;
special_selected = 0;

preview_sprite = -1;


// ========================================
// CHARACTER ARTWORK DATA
// ========================================

character_names = [
    "Baskara",
    "Nada",
    "The Ash",
    "The Guilt"
];

character_sprites = [
    spr_gallery_baskara,
    spr_gallery_nada,
    spr_gallery_ash,
    spr_gallery_guilt
];

character_keys = [
    "baskara",
    "nada",
    "ash",
    "guilt"
];

character_unlocked = array_create(
    character_count,
    false
);


// ========================================
// MIGRATE EXISTING NADA UNLOCK
// ========================================

if (arc_is_unlocked(2)) {

    ini_open("save.ini");

    if (ini_read_real(
        "CharacterArtwork",
        "nada",
        0
    ) != 1) {

        ini_write_real(
            "CharacterArtwork",
            "nada",
            1
        );
    }

    ini_close();
}


// ========================================
// LOAD CHARACTER UNLOCK DATA
// ========================================

ini_open("save.ini");

for (var i = 0; i < character_count; i++) {

    character_unlocked[i] = (
        ini_read_real(
            "CharacterArtwork",
            character_keys[i],
            0
        ) == 1
    );
}

ini_close();


// ========================================
// HIGHEST REACHED ARC
// ========================================

gallery_highest_arc = 0;

for (var i = 1; i <= 5; i++) {

    if (arc_is_unlocked(i)) {

        gallery_highest_arc = i;
    }
}


// ========================================
// CHARACTER LORE DATA
// ========================================

character_lore = array_create(
    character_count
);

for (var i = 0; i < character_count; i++) {

    character_lore[i] = [];

    if (character_unlocked[i]) {

        character_lore[i] =
            scr_gallery_character_lore(
                i,
                gallery_highest_arc
            );
    }
}


// ========================================
// CHARACTER PAGE LAYOUT
// ========================================

character_image_x = 180;
character_image_y = 240;

character_image_width = 620;
character_image_height = 560;

character_lore_x = 880;
character_lore_y = 240;

character_lore_width = 860;
character_lore_height = 560;


// ========================================
// CHARACTER NAVIGATION
// ========================================

character_nav_y = 865;

character_nav_width = 320;
character_nav_height = 65;

character_nav_spacing = 30;

character_nav_total_width =
    character_count * character_nav_width
    + (character_count - 1)
    * character_nav_spacing;

character_nav_start_x =
    (gui_width - character_nav_total_width) / 2;

character_cards = array_create(character_count);

for (var i = 0; i < character_count; i++) {

    var _x = character_nav_start_x
        + i * (
            character_nav_width
            + character_nav_spacing
        );

    character_cards[i] = {

        x1 : _x,

        y1 : character_nav_y
            - character_nav_height / 2,

        x2 : _x + character_nav_width,

        y2 : character_nav_y
            + character_nav_height / 2
    };
}

character_hovered = -1;

character_highlight = array_create(
    character_count,
    0
);


// ========================================
// LORE SCROLL SYSTEM
// ========================================

lore_scroll = 0;
lore_scroll_target = 0;
lore_scroll_max = 0;

lore_scroll_speed = 65;
lore_scroll_smooth = 12;

lore_line_spacing = 32;
lore_paragraph_spacing = 24;

character_fade = 1;
character_fade_speed = 8;



// ========================================
// NAVIGATION STATE
// ========================================

category_selected = 0;
category_hovered = -1;

previous_selected = -1;

mouse_last_x = -1;
mouse_last_y = -1;

input_delay = 0.2;


// ========================================
// CARD ANIMATION
// ========================================

card_highlight = array_create(category_count, 0);
card_scale = array_create(category_count, 1);

card_scale_max = 1.035;

animation_speed = 12;
glow_time = 0;


// ========================================
// BACK BUTTON
// ========================================

back_x = 250;
back_y = 970;

back_width = 260;
back_height = 60;

back_hovered = false;


// ========================================
// COLOR PALETTE
// ========================================

color_panel = make_color_rgb(25, 20, 20);

color_card = make_color_rgb(35, 28, 28);

color_border = make_color_rgb(80, 45, 45);

color_selected = make_color_rgb(170, 65, 65);

color_text = make_color_rgb(230, 220, 205);

color_muted = make_color_rgb(150, 140, 130);

color_locked = make_color_rgb(95, 85, 85);

color_accent = make_color_rgb(180, 45, 45);


// ========================================
// AUDIO CONFIGURATION
// ========================================

hover_volume = 0.15;
click_volume = 0.30;
back_volume = 0.25;
whoosh_volume = 0.25;

hover_audio_id = -1;
click_audio_id = -1;
back_audio_id = -1;
whoosh_audio_id = -1;


// ========================================
// FADE IN
// ========================================

fade_in_alpha = 1;
fade_in_duration = 0.35;


// ========================================
// PAGE TRANSITION
// ========================================

transition_active = false;
transition_alpha = 0;
transition_duration = 0.25;

transition_target = -1;
transition_phase = 0;


// ========================================
// START PAGE TRANSITION
// ========================================

start_page_transition = function(_page) {

    if (transition_active) {
        return;
    }

    transition_target = _page;
    transition_alpha = 0;
    transition_phase = 0;
    transition_active = true;
};


// ========================================
// MESSAGE SYSTEM
// ========================================

msg = "";
msg_timer = 0;
msg_duration = 2.5;


// ========================================
// MEMORY ARTWORK DATA
// ========================================

memory_sprites = [
    spr_memory_01,
    spr_memory_02,
    spr_memory_03,
    spr_memory_04,
    spr_memory_05,
    spr_memory_06,
    spr_memory_07,
    spr_memory_08,
    spr_memory_09,
    spr_memory_10,
    spr_memory_11,
    spr_memory_12
];

memory_unlock_arc = [
    1, 1, 1,
    2, 2,
    3,
    4, 4,
    5, 5,
    6, 6
];
memory_count = array_length(memory_sprites);

memory_unlocked = array_create(
    memory_count,
    false
);


// ========================================
// LOAD MEMORY UNLOCK DATA
// ========================================

ini_open("save.ini");

for (var i = 0; i < memory_count; i++) {

    var _arc = memory_unlock_arc[i];

    memory_unlocked[i] = (
        ini_read_real(
            "MemoryArtwork",
            "arc" + string(_arc),
            0
        ) == 1
    );
}

ini_close();


// ========================================
// MEMORY GRID LAYOUT
// ========================================

memory_columns = 6;

memory_rows = ceil(
    memory_count / memory_columns
);

memory_width = 260;
memory_height = 220;

memory_spacing_x = 30;
memory_spacing_y = 40;

memory_total_width =
    memory_columns * memory_width
    + (memory_columns - 1)
    * memory_spacing_x;

memory_total_height =
    memory_rows * memory_height
    + (memory_rows - 1)
    * memory_spacing_y;

memory_start_x =
    (gui_width - memory_total_width) / 2;

memory_start_y = 300;


// ========================================
// MEMORY CARD HITBOXES
// ========================================

memory_cards = array_create(memory_count);

for (var i = 0; i < memory_count; i++) {

    var _column = i mod memory_columns;
    var _row = i div memory_columns;

    var _x = memory_start_x
        + _column * (
            memory_width
            + memory_spacing_x
        );

    var _y = memory_start_y
        + _row * (
            memory_height
            + memory_spacing_y
        );

    memory_cards[i] = {

        x1 : _x,
        y1 : _y,

        x2 : _x + memory_width,
        y2 : _y + memory_height
    };
}


// ========================================
// MEMORY SELECTION
// ========================================

memory_selected = 0;
memory_hovered = -1;
memory_previous_selected = -1;


// ========================================
// MEMORY ANIMATION
// ========================================

memory_highlight = array_create(
    memory_count,
    0
);

memory_scale = array_create(
    memory_count,
    1
);

memory_alpha = array_create(
    memory_count,
    0
);

memory_scale_max = 1.045;

memory_timer = 0;

memory_entrance_duration = 0.35;
memory_entrance_delay = 0.06;


// ========================================
// MEMORY PREVIEW DATA
// ========================================

memory_preview_index = -1;



memory_view_alpha = 0;
memory_view_duration = 0.3;






// ========================================
// SPECIAL ARTWORK DATA
// ========================================

special_names = [
    "Sazen Studio",
    "Aris",
    "Fahmi",
    "Miftah",
    "Nicky",
    "Wahyu",
    "Arya"
];

special_sprites = [
    spr_special_sazen,
    spr_special_aris,
    spr_special_fahmi,
    spr_special_miftah,
    spr_special_nicky,
    spr_special_wahyu,
    spr_special_arya
];

special_keys = [
    "sazen",
    "aris",
    "fahmi",
    "miftah",
    "nicky",
    "wahyu",
    "arya"
];

special_count = array_length(special_sprites);


// ========================================
// LOAD SPECIAL ARTWORK UNLOCK DATA
// ========================================

special_unlocked = array_create(
    special_count,
    false
);

ini_open("save.ini");

for (var i = 0; i < special_count; i++) {

    special_unlocked[i] = (

        ini_read_real(
            "SpecialArtwork",
            special_keys[i],
            0
        ) == 1
    );
}

ini_close();


// ========================================
// SPECIAL GRID LAYOUT
// ========================================

special_columns = 4;

special_rows = ceil(
    special_count / special_columns
);

special_width = 360;
special_height = 250;

special_spacing_x = 35;
special_spacing_y = 35;

special_total_height =
    special_rows * special_height
    + (special_rows - 1)
    * special_spacing_y;

special_start_y = 280;


// ========================================
// SPECIAL CARD HITBOXES
// ========================================

special_cards = array_create(
    special_count
);

for (var i = 0; i < special_count; i++) {

    var _special_column =
        i mod special_columns;

    var _special_row =
        i div special_columns;


    // Calculate Cards In Current Row

    var _special_row_count = min(

        special_columns,

        special_count
        - _special_row * special_columns
    );


    // Calculate Current Row Width

    var _special_row_width =

        _special_row_count * special_width

        + (_special_row_count - 1)
        * special_spacing_x;


    // Center Each Row Independently

    var _special_start_x =
        (gui_width - _special_row_width) / 2;


    // Card Position

    var _special_x =

        _special_start_x

        + _special_column * (
            special_width
            + special_spacing_x
        );

    var _special_y =

        special_start_y

        + _special_row * (
            special_height
            + special_spacing_y
        );


    // Card Hitbox

    special_cards[i] = {

        x1 : _special_x,
        y1 : _special_y,

        x2 : _special_x + special_width,
        y2 : _special_y + special_height
    };
}


// ========================================
// SPECIAL SELECTION
// ========================================

special_selected = 0;

special_hovered = -1;
special_previous_selected = -1;


// ========================================
// SPECIAL ANIMATION
// ========================================

special_highlight = array_create(
    special_count,
    0
);

special_scale = array_create(
    special_count,
    1
);

special_alpha = array_create(
    special_count,
    0
);

special_scale_max = 1.045;

special_timer = 0;

special_entrance_duration = 0.35;
special_entrance_delay = 0.06;


// ========================================
// SPECIAL PREVIEW DATA
// ========================================

special_preview_index = -1;


// Fullscreen preview layout
preview_margin = 16;
preview_hint_gap = 12;



// ========================================
// PREVIEW VALIDATION
// ========================================

preview_is_valid = function() {

    if (!sprite_exists(preview_sprite)) {

        return false;
    }

    switch (previous_page) {

        // Memory Artwork

        case 2:

            if (
                memory_preview_index < 0
                || memory_preview_index >= memory_count
            ) {

                return false;
            }

            return memory_unlocked[memory_preview_index]
                && preview_sprite
                    == memory_sprites[memory_preview_index];


        // Special Artwork

        case 3:

            if (
                special_preview_index < 0
                || special_preview_index >= special_count
            ) {

                return false;
            }

            return special_unlocked[special_preview_index]
                && preview_sprite
                    == special_sprites[special_preview_index];
    }

    return false;
};