if (!variable_global_exists("has_gear_1")) global.has_gear_1 = false;
if (!variable_global_exists("has_kunci_pintu_2")) global.has_kunci_pintu_2 = false;
if (!variable_global_exists("has_jam_saku")) global.has_jam_saku = false;
if (!variable_global_exists("has_kaleng")) global.has_kaleng = false;

depth = -200;
gui_alpha = 0;
zoom = 0.8;
closing = false;
click_delay = 3;
laci_size = 0.75;
msg = ""; msg_timer = 0;

// id flag, sprite, posisi (fraksi gambar laci), lebar relatif, pesan
items = [
    { flag: "has_gear_1",        spr: spr_gear_1,        fx: 0.30, fy: 0.40, w: 0.16, txt: "Mendapatkan Gear 1" },
	{ flag: "has_kunci_pintu_2", spr: spr_kunci_pintu_2, fx: 0.55, fy: 0.40, w: 0.14, txt: "Mendapatkan Kunci Pintu 2" },
	{ flag: "has_jam_saku",      spr: spr_jam_saku,      fx: 0.75, fy: 0.32, w: 0.14, txt: "Mendapatkan Jam Saku" },
	{ flag: "has_kaleng",        spr: spr_kaleng,        fx: 0.45, fy: 0.58, w: 0.14, txt: "Mendapatkan Kaleng" }
];

get_pos = function(_i, _ix, _iy, _cw, _ch) {
    var _it = items[_i];
    var _sw = sprite_get_width(_it.spr);
    var _sh = sprite_get_height(_it.spr);
    var _s = (_cw * _it.w) / max(_sw, _sh);
    var _cx = _ix + _cw * _it.fx;
    var _cy = _iy + _ch * _it.fy;
    return { s: _s, cx: _cx, cy: _cy,
             x1: _cx - _sw * _s / 2, y1: _cy - _sh * _s / 2,
             x2: _cx + _sw * _s / 2, y2: _cy + _sh * _s / 2 };
};