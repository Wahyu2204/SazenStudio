if (!variable_global_exists("bohlam_diambil")) global.bohlam_diambil = false;

depth = -100;
global.game_paused = true;

gui_alpha = 0;
zoom = 0.8;
closing = false;
click_delay = 3;
lemari_size = 0.8;       // porsi layar untuk gambar lemari

msg = "";
msg_timer = 0;

// fx = tengah horizontal, fy = garis rak tempat barang berdiri (0 sampai 1 dari gambar lemari)
// w = lebar barang relatif ke lebar lemari
pz_init();

items = [
    { spr: spr_botol,           id: 10, fx: 0.35, fy: 0.29, w: 0.13 },
    { spr: spr_bola_armillary,  id: 9,  fx: 0.66, fy: 0.29, w: 0.20 },
    { spr: spr_kotak_peralatan, id: 12, fx: 0.38, fy: 0.46, w: 0.22 },
    { spr: spr_bohlam,          id: -1, fx: 0.68, fy: 0.46, w: 0.10 },
    { spr: spr_sketsa,          id: 13, fx: 0.36, fy: 0.64, w: 0.22 },
    { spr: spr_kain,            id: 11, fx: 0.66, fy: 0.64, w: 0.22 }
];
bohlam_i = 3;

// Hitung posisi dan kotak sebuah barang
get_pos = function(_i, _ix, _iy, _cw, _ch) {
    var _it = items[_i];
    var _sp = _it.spr;
    var _sw = sprite_get_width(_sp);
    var _sh = sprite_get_height(_sp);
    var _s = (_cw * _it.w) / _sw;
    var _bx = _ix + _cw * _it.fx;
    var _by = _iy + _ch * _it.fy;
    return {
        s: _s,
        dx: _bx - (_sw / 2 - sprite_get_xoffset(_sp)) * _s,
        dy: _by - (_sh - sprite_get_yoffset(_sp)) * _s,
        x1: _bx - _sw * _s / 2, y1: _by - _sh * _s,
        x2: _bx + _sw * _s / 2, y2: _by
    };
};

is_visible = function(_i) {
    var _id = items[_i].id;
    return (_id == -1) ? !global.bohlam_diambil : !global.pz_on[_id];
};