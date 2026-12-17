var _gw = display_get_gui_width();
var _gh = display_get_gui_height();
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

draw_set_alpha(gui_alpha * 0.95);
draw_set_color(c_black);
draw_rectangle(0, 0, _gw, _gh, false);

// Kotak musik (rusak, lalu diperbaiki setelah dipasang)
var _sp = global.kotak_musik_diperbaiki ? spr_kotak_musik_diperbaiki : spr_kotak_musik_rusak;
var _w = sprite_get_width(_sp);
var _h = sprite_get_height(_sp);
var _fit = min(_gw * kotak_size / _w, _gh * kotak_size / _h) * zoom;
var _cx0 = _gw / 2, _cy0 = _gh * 0.4;
draw_sprite_ext(_sp, 0, _cx0 - (_w / 2 - sprite_get_xoffset(_sp)) * _fit,
                _cy0 - (_h / 2 - sprite_get_yoffset(_sp)) * _fit, _fit, _fit, 0, c_white, gui_alpha);

// Penanda slot
if (!global.kotak_musik_diperbaiki) {
    var _sx = _cx0 + (slot_fx - 0.5) * _w * _fit;
    var _sy = _cy0 + (slot_fy - 0.5) * _h * _fit;
    draw_set_alpha(gui_alpha * 0.8);
    draw_set_color(c_yellow);
    draw_circle(_sx, _sy, _w * _fit * slot_r, true);
}

// KOMPONEN INVENTARIS + DRAG

draw_set_alpha(gui_alpha);
draw_set_color(c_white);

for (var i = 0; i < 3; i++) {

    if (!global.komponen_ambil[i]) {
        continue;
    }

    // Saat diseret, jangan gambar di posisi awal
    if (dragging && drag_idx == i) {
        continue;
    }

    var _s = sprs[i];

    var _cs = 120 / max(
        sprite_get_width(_s),
        sprite_get_height(_s)
    );

    var _cx = _gw * (0.3 + i * 0.2);
    var _cy = _gh * 0.78;

    var _dx = _cx
        - (sprite_get_width(_s) / 2 - sprite_get_xoffset(_s)) * _cs;

    var _dy = _cy
        - (sprite_get_height(_s) / 2 - sprite_get_yoffset(_s)) * _cs;

    draw_sprite_ext(
        _s, 0,
        _dx, _dy,
        _cs, _cs,
        0, c_white, gui_alpha
    );
}

// Gambar komponen yang sedang diseret mengikuti mouse
if (dragging && drag_idx >= 0) {

    var _s = sprs[drag_idx];

    var _cs = 120 / max(
        sprite_get_width(_s),
        sprite_get_height(_s)
    );

    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);

    var _dx = _mx
        - (sprite_get_width(_s) / 2 - sprite_get_xoffset(_s)) * _cs;

    var _dy = _my
        - (sprite_get_height(_s) / 2 - sprite_get_yoffset(_s)) * _cs;

    draw_sprite_outline_ext(
        _s, _dx, _dy,
        _cs, _cs,
        c_yellow, 3, gui_alpha
    );

    draw_sprite_ext(
        _s, 0,
        _dx, _dy,
        _cs, _cs,
        0, c_white, gui_alpha
    );
}

draw_set_font(font_interaksi);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
if (!closing) {
    if (msg_timer > 0) draw_text(_gw / 2, _gh * 0.1, msg);
    draw_text(_gw / 2, _gh - 40, "[KLIK] Pilih komponen, lalu klik slot   [KLIK KANAN] Tutup");
}
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);