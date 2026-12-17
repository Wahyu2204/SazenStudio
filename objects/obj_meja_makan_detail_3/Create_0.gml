if (!variable_global_exists("piring_diletakkan")) global.piring_diletakkan = false;
if (!variable_global_exists("makanan_habis")) global.makanan_habis = false;
if (!variable_global_exists("dialog_makan_3_done")) global.dialog_makan_3_done = false;
if (!variable_global_exists("has_gear_2")) global.has_gear_2 = false;
if (!variable_global_exists("has_kunci_pintu_3")) global.has_kunci_pintu_3 = false;
if (!variable_global_exists("note_nada_dilihat")) global.note_nada_dilihat = false;

depth = -100;
global.game_paused = true;
gui_alpha = 0;
zoom = 0.8;
closing = false;
click_delay = 3;
meja_size = 0.75;
msg = ""; msg_timer = 0;

// Posisi tiap benda di meja: fx, fy = tengah (fraksi gambar meja), w = lebar relatif
var _L = meja_layout();
plate = _L.plate;
food  = _L.food;
note  = _L.note;
gear  = _L.gear;
kunci = _L.kunci;

// Hitung kotak benda di layar
get_box = function(_o, _spr, _ix, _iy, _cw, _ch) {
    var _sw = sprite_get_width(_spr);
    var _sh = sprite_get_height(_spr);
    var _s = (_cw * _o.w) / max(_sw, _sh);
    var _cx = _ix + _cw * _o.fx;
    var _cy = _iy + _ch * _o.fy;
    return { s: _s, cx: _cx, cy: _cy,
             dx: _cx - (_sw / 2 - sprite_get_xoffset(_spr)) * _s,
             dy: _cy - (_sh / 2 - sprite_get_yoffset(_spr)) * _s,
             x1: _cx - _sw * _s / 2, y1: _cy - _sh * _s / 2,
             x2: _cx + _sw * _s / 2, y2: _cy + _sh * _s / 2 };
};

auto_delay = 20;   // jeda singkat setelah halaman terbuka, baru dialog jalan