
// =====================================
// COLLECTIONS - STEP
// =====================================

if (click_delay > 0) {
    click_delay--;
}

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

var _click = click_delay <= 0
    && mouse_check_button_pressed(mb_left);

// =====================================
// TUTUP DETAIL ITEM
// =====================================

if (selected_item != -1) {

    if (keyboard_check_pressed(vk_escape)
        || mouse_check_button_pressed(mb_right)
        || _click) {

        selected_item = -1;
    }

    exit;
}

// =====================================
// HOVER SLOT ITEM
// =====================================

hover_slot = -1;

for (var i = 0; i < array_length(slot_rects); i++) {

    var _r = slot_rects[i];

    if (_mx >= _r[0]
        && _mx <= _r[0] + _r[2]
        && _my >= _r[1]
        && _my <= _r[1] + _r[3]) {

        hover_slot = i;
        break;
    }
}

// =====================================
// NAVIGASI HALAMAN
// =====================================

// Panah kiri
var _prev = (
    _mx >= 750 && _mx <= 850
    && _my >= 765 && _my <= 845
);

// Panah kanan
var _next = (
    _mx >= 1090 && _mx <= 1190
    && _my >= 765 && _my <= 845
);

if (_click) {

    if (_prev) {

        page = max(0, page - 1);
        exit;
    }

    if (_next) {

        page = min(total_pages - 1, page + 1);
        exit;
    }

    // =====================================
    // PILIH ITEM
    // =====================================

    if (hover_slot != -1) {

        var _item_id =
            page * items_per_page + hover_slot;

        if (_item_id < array_length(items)) {

            if (items[_item_id].unlocked) {
                selected_item = _item_id;
            }
        }
    }
}

// =====================================
// KEMBALI KE MAIN MENU
// =====================================

if (keyboard_check_pressed(vk_escape)
    || mouse_check_button_pressed(mb_right)) {

    room_goto(Main_Menu);
}
