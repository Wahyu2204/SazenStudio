// =====================================
// HUD HIT COUNT BASKARA
// =====================================

var bar_x = 20;
var bar_y = 20;

draw_set_color(c_white);
draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

// =====================================
// RESET DRAW
// =====================================

draw_set_alpha(1);
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

// =====================================
// 4. QUEST ITEM INDICATOR
// =====================================

var slot_size = 42;
var slot_gap = 8;

var slot_x = bar_x;
var slot_y = bar_y;

var icon_size = 34;

// -------------------------------------
// FUNGSI GAMBAR SLOT
// -------------------------------------

// SLOT KUNCI DAN BALOK KAYU
for (var i = 0; i < 2; i++) {

    var current_x = slot_x + (i * (slot_size + slot_gap));

    // Background kotak rounded
    draw_set_color(make_color_rgb(35, 30, 25));
    draw_set_alpha(0.9);

    draw_roundrect(
        current_x,
        slot_y,
        current_x + slot_size,
        slot_y + slot_size,
        false
    );

    // Border luar - lapisan pertama
    draw_set_color(make_color_rgb(220, 170, 95));
    draw_set_alpha(1);

    draw_roundrect(
        current_x,
        slot_y,
        current_x + slot_size,
        slot_y + slot_size,
        true
    );

    // Border lebih tebal - lapisan kedua
    draw_roundrect(
        current_x + 1,
        slot_y + 1,
        current_x + slot_size - 1,
        slot_y + slot_size - 1,
        true
    );

    // Border bagian dalam
    draw_roundrect(
        current_x + 2,
        slot_y + 2,
        current_x + slot_size - 2,
        slot_y + slot_size - 2,
        true
    );
}

// -------------------------------------
// IKON KUNCI
// -------------------------------------

var key_scale = icon_size / max(
    sprite_get_width(key),
    sprite_get_height(key)
);

var key_x = slot_x + slot_size / 2 - 8;
var key_y = slot_y + slot_size / 2 - 17;

// Koreksi posisi berdasarkan origin sprite
key_x += sprite_get_xoffset(key) * key_scale;
key_y += sprite_get_yoffset(key) * key_scale;

draw_sprite_ext(
    key,
    0,
    key_x,
    key_y,
    key_scale,
    key_scale,
    0,
    c_white,
    global.has_key ? 1 : 0.25
);

// -------------------------------------
// IKON BALOK KAYU
// -------------------------------------

var wood_x = slot_x + slot_size + slot_gap + slot_size / 2 - 17;
var wood_y = slot_y + slot_size / 2 - 15;

var wood_scale = icon_size / max(
    sprite_get_width(balok_kayu),
    sprite_get_height(balok_kayu)
);

// Koreksi posisi berdasarkan origin sprite
wood_x += sprite_get_xoffset(balok_kayu) * wood_scale;
wood_y += sprite_get_yoffset(balok_kayu) * wood_scale;

draw_sprite_ext(
    balok_kayu,
    0,
    wood_x,
    wood_y,
    wood_scale,
    wood_scale,
    0,
    c_white,
    global.has_wood_weapon ? 1 : 0.25
);

// RESET DRAW
draw_set_alpha(1);
draw_set_color(c_white);

// =====================================
// EFEK MERAH TEPI LAYAR (VIGNETTE HALUS)
// =====================================

var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();

var hit_ratio = global.hit_count / global.max_hit_count;

if (hit_ratio > 0) {

    var cx = gui_w * 0.5;
    var cy = gui_h * 0.5;

    // Radius dalam (area bening). Makin banyak hit, makin menyempit
    var inner_r = lerp(0.95, 0.5, hit_ratio);
    var outer_r = 1.6;   // sengaja melewati sudut layar

    // Intensitas merah di bagian luar
    var edge_alpha = lerp(0.15, 0.95, hit_ratio);

    // Denyut halus saat sudah kritis (hit 60% ke atas)
    if (hit_ratio >= 0.6) {
        edge_alpha *= 1 + 0.12 * sin(current_time * 0.005);
    }
    edge_alpha = clamp(edge_alpha, 0, 1);

    var red = make_color_rgb(190, 0, 0);
    var segments = 72;

    draw_primitive_begin(pr_trianglestrip);

	    for (var i = 0; i <= segments; i++) {

		    var a = (i / segments) * 2 * pi;
		    var dx = cos(a) * gui_w * 0.5;
		    var dy = sin(a) * gui_h * 0.5;

		    // Titik dalam: transparan
		    draw_vertex_color(cx + dx * inner_r, cy + dy * inner_r, red, 0);

		    // Titik luar: dijepit supaya tidak keluar dari area game
		    var ox = clamp(cx + dx * outer_r, 0, gui_w);
		    var oy = clamp(cy + dy * outer_r, 0, gui_h);
		    draw_vertex_color(ox, oy, red, edge_alpha);
	}

    draw_primitive_end();
}

// Reset
draw_set_alpha(1);
draw_set_color(c_white);

// =====================================
// FADE TO BLACK
// =====================================

if (fade_alpha > 0) {

    draw_set_alpha(fade_alpha);
    draw_set_color(c_black);

    draw_rectangle(
        0,
        0,
        display_get_gui_width(),
        display_get_gui_height(),
        false
    );

    draw_set_alpha(1);
    draw_set_color(c_white);
}