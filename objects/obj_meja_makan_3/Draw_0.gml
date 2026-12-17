if (!global.game_paused && position_meeting(mouse_x, mouse_y, id)
    && !position_meeting(mouse_x, mouse_y, obj_kompor_3)) draw_self_outline(c_yellow, 3);
draw_self();

var _L = meja_layout();
var _cw = sprite_width;
var _ch = sprite_height;
var _ix = x - sprite_get_xoffset(sprite_index) * image_xscale;
var _iy = y - sprite_get_yoffset(sprite_index) * image_yscale;

// Piring / makanan
if (global.piring_diletakkan) {
    if (global.makanan_habis) meja_draw_item(_L.plate, spr_piring_kosong, _ix, _iy, _cw, _ch);
    else                      meja_draw_item(_L.food, spr_nasi_goreng, _ix, _iy, _cw, _ch);
}

// Note, gear, kunci
if (global.makanan_habis) {
    meja_draw_item(_L.note, spr_note_nada, _ix, _iy, _cw, _ch);

    if (global.dialog_note_3_done) {
        if (!global.has_gear_2)         meja_draw_item(_L.gear, spr_gear_2, _ix, _iy, _cw, _ch);
        if (!global.has_kunci_pintu_3)  meja_draw_item(_L.kunci, spr_kunci_pintu_3, _ix, _iy, _cw, _ch);
    }
}