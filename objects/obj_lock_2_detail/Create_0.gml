global.game_paused = true;

state = 0;            // 0 = fade in, 1 = interaksi, 2 = fade out
gui_alpha = 0;
input_delay = 10;     // cegah klik/tombol pembuka ikut terbaca
close_timer = -1;
msg = "";
msg_timer = 0;

drag = -1;            // index balok yang sedang diseret (-1 = tidak ada)
drag_ox = 0;
drag_oy = 0;

slot_box = 220;       // ukuran kotak slot (px)
slot_size = 180;      // ukuran balok di dalam slot
tray_size = 160;      // ukuran balok di baris bawah
gap = 300;            // jarak antar slot

sprites = [spr_balok_kubus, spr_balok_lingkaran, spr_balok_segitiga];

// Gambar sprite terpusat di (cx, cy), muat dalam ukuran "size", origin apa pun
draw_block = function(_spr, _cx, _cy, _size, _col, _a) {
    var _w = sprite_get_width(_spr);
    var _h = sprite_get_height(_spr);
    var _sc = _size / max(_w, _h);
    draw_sprite_ext(_spr, 0,
        _cx - (_w / 2 - sprite_get_xoffset(_spr)) * _sc,
        _cy - (_h / 2 - sprite_get_yoffset(_spr)) * _sc,
        _sc, _sc, 0, _col, _a);
};