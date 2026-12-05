var _gw = display_get_gui_width();
var _gh = display_get_gui_height();
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

var _have = [global.block_kubus, global.block_lingkaran, global.block_segitiga];
var _slot_y = _gh / 2 - 60;
var _tray_y = _gh - 260;

// Latar gelap
draw_set_alpha(gui_alpha * 0.85);
draw_set_color(c_black);
draw_rectangle(0, 0, _gw, _gh, false);

draw_set_alpha(gui_alpha);
draw_set_color(c_white);
draw_set_font(font_interaksi);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(_gw / 2, 120, "Gembok Mainan Balok");

// ===== Slot (kotak di atas) =====
for (var i = 0; i < 3; i++) {
    var _sx = _gw / 2 + (i - 1) * gap;

    // Kotak slot, menyala kuning saat balok diseret di atasnya
    var _over = (drag != -1) && point_in_rectangle(_mx, _my,
        _sx - slot_box / 2, _slot_y - slot_box / 2, _sx + slot_box / 2, _slot_y + slot_box / 2);

    draw_set_color(_over ? c_yellow : c_gray);
    draw_rectangle(_sx - slot_box / 2, _slot_y - slot_box / 2,
                   _sx + slot_box / 2, _slot_y + slot_box / 2, true);
    draw_set_color(c_white);

    if (global.lock_inserted[i]) {
        // Sudah terpasang: terang
        draw_block(sprites[i], _sx, _slot_y, slot_size, c_white, gui_alpha);
        draw_text(_sx, _slot_y + slot_box / 2 + 40, "Terpasang");
    }
    else {
        // Belum terpasang: sprite digelapkan sebagai petunjuk
        draw_block(sprites[i], _sx, _slot_y, slot_size, c_dkgray, gui_alpha * 0.6);
        draw_text(_sx, _slot_y + slot_box / 2 + 40, _have[i] ? "Seret balok ke sini" : "???");
    }
}

// ===== Baris bawah: balok yang sudah ditemukan =====
draw_set_color(c_gray);
draw_text(_gw / 2, _tray_y - tray_size / 2 - 40, "Balok yang kamu miliki");
draw_set_color(c_white);

for (var i = 0; i < 3; i++) {
    if (_have[i] && !global.lock_inserted[i] && drag != i) {
        var _tx = _gw / 2 + (i - 1) * gap;
        var _hov = point_in_rectangle(_mx, _my, _tx - tray_size / 2, _tray_y - tray_size / 2,
                                                _tx + tray_size / 2, _tray_y + tray_size / 2);

        draw_block(sprites[i], _tx, _tray_y, tray_size * (_hov ? 1.1 : 1), c_white, gui_alpha);
    }
}

// Balok yang sedang diseret (digambar paling atas)
if (drag != -1) {
    draw_block(sprites[drag], _mx + drag_ox, _my + drag_oy, tray_size * 1.15, c_white, gui_alpha);
}

if (msg_timer > 0) draw_text(_gw / 2, _gh - 120, msg);
draw_text(_gw / 2, _gh - 60, "[SERET] Masukkan balok ke kotak   [E / KLIK KANAN] Tutup");

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);