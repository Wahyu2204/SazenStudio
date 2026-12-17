var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

draw_set_alpha(gui_alpha * 0.92);
draw_set_color(c_black);
draw_rectangle(0, 0, _gw, _gh, false);

var _sp = spr_meja_makan_3;
var _w = sprite_get_width(_sp);
var _h = sprite_get_height(_sp);
var _fit = min(_gw * meja_size / _w, _gh * meja_size / _h) * zoom;
var _ix = _gw / 2 - _w * _fit / 2;
var _iy = _gh / 2 - _h * _fit / 2;
var _cw = _w * _fit, _ch = _h * _fit;

draw_sprite_ext(_sp, 0, _ix + sprite_get_xoffset(_sp) * _fit, _iy + sprite_get_yoffset(_sp) * _fit,
                _fit, _fit, 0, c_white, gui_alpha);

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);
var _free = !closing && !instance_exists(obj_note_detail_3) && !instance_exists(obj_dialog_makan_3)
         && !instance_exists(obj_dialog_note_3);

// Piring: tampil hanya kalau sudah diletakkan, atau sebagai target saat makanan siap
if (global.piring_diletakkan || global.piring_siap) {
    var _pspr = global.makanan_habis ? spr_piring_kosong : spr_nasi_goreng;
    var _pb = get_box(global.makanan_habis ? plate : food, _pspr, _ix, _iy, _cw, _ch);
    var _pa = global.piring_diletakkan ? gui_alpha : gui_alpha * 0.5;
    if (_free && !global.piring_diletakkan && point_in_rectangle(_mx, _my, _pb.x1, _pb.y1, _pb.x2, _pb.y2))
        draw_sprite_outline_ext(_pspr, _pb.dx, _pb.dy, _pb.s, _pb.s, c_yellow, 3, gui_alpha);
    draw_sprite_ext(_pspr, 0, _pb.dx, _pb.dy, _pb.s, _pb.s, 0, c_white, _pa);
}

// Note, gear, kunci (setelah makanan habis)
if (global.makanan_habis) {
    var _nb = get_box(note, spr_note_nada, _ix, _iy, _cw, _ch);
    if (_free && point_in_rectangle(_mx, _my, _nb.x1, _nb.y1, _nb.x2, _nb.y2))
        draw_sprite_outline_ext(spr_note_nada, _nb.dx, _nb.dy, _nb.s, _nb.s, c_yellow, 3, gui_alpha);
    draw_sprite_ext(spr_note_nada, 0, _nb.dx, _nb.dy, _nb.s, _nb.s, 0, c_white, gui_alpha);

    if (global.dialog_note_3_done) {
        if (!global.has_gear_2) {
            var _gb = get_box(gear, spr_gear_2, _ix, _iy, _cw, _ch);
            if (_free && point_in_rectangle(_mx, _my, _gb.x1, _gb.y1, _gb.x2, _gb.y2))
                draw_sprite_outline_ext(spr_gear_2, _gb.dx, _gb.dy, _gb.s, _gb.s, c_yellow, 3, gui_alpha);
            draw_sprite_ext(spr_gear_2, 0, _gb.dx, _gb.dy, _gb.s, _gb.s, 0, c_white, gui_alpha);
        }
        if (!global.has_kunci_pintu_3) {
            var _kb = get_box(kunci, spr_kunci_pintu_3, _ix, _iy, _cw, _ch);
            if (_free && point_in_rectangle(_mx, _my, _kb.x1, _kb.y1, _kb.x2, _kb.y2))
                draw_sprite_outline_ext(spr_kunci_pintu_3, _kb.dx, _kb.dy, _kb.s, _kb.s, c_yellow, 3, gui_alpha);
            draw_sprite_ext(spr_kunci_pintu_3, 0, _kb.dx, _kb.dy, _kb.s, _kb.s, 0, c_white, gui_alpha);
        }
    }
}

draw_set_alpha(gui_alpha);
draw_set_color(c_white);
draw_set_font(font_interaksi);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
if (!closing) {
    if (msg_timer > 0) draw_text(_gw / 2, _gh * 0.12, msg);
    draw_text(_gw / 2, _gh - 40, "[KLIK] Berinteraksi   [KLIK KANAN] Tutup");
}
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);