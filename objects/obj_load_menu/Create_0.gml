display_set_gui_size(1920, 1000);

hover = -1;
msg = "";
msg_timer = 0;
click_delay = 5;   // cegah klik dari main menu ikut terbaca

// Koordinat RASIO dari gambar: [x1, y1, x2, y2]
var _x1 = 0.328, _x2 = 0.699;
buttons = [
    [_x1, 0.271, _x2, 0.367],  // ARC 1
    [_x1, 0.386, _x2, 0.482],  // ARC 2
    [_x1, 0.502, _x2, 0.597],  // ARC 3
    [_x1, 0.618, _x2, 0.713],  // ARC 4
    [_x1, 0.734, _x2, 0.829]   // ARC 5
];

unlocked = [];
for (var i = 0; i < 5; i++) unlocked[i] = arc_is_unlocked(i + 1);
// for (var i = 0; i < 5; i++) unlocked[i] = true;   // HAPUS setelah tes

sprite_normal = load_normal;
sprite_hover = [
    load_arc_1_hover,
	load_arc_2_hover,
	load_arc_3_hover,
	load_arc_4_hover,
	load_arc_5_hover
];

debug = false;