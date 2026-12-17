// Posisi tiap benda di meja (fraksi gambar meja). Atur di SINI saja, dipakai room dan halaman detail
function meja_layout() {
    return {
        plate: { fx: 0.50, fy: 0.20, w: 0.18 },   // piring kosong
        food:  { fx: 0.50, fy: 0.20, w: 0.16 },   // nasi goreng (ukuran makanan, kecilkan w kalau masih besar)
        note:  { fx: 0.73, fy: 0.20, w: 0.12 },
        gear:  { fx: 0.25, fy: 0.20, w: 0.08 },
        kunci: { fx: 0.38, fy: 0.20, w: 0.08 }
    };
}

function meja_draw_item(_o, _spr, _ix, _iy, _cw, _ch) {
    var _sw = sprite_get_width(_spr);
    var _sh = sprite_get_height(_spr);
    var _s = (_cw * _o.w) / max(_sw, _sh);
    var _cx = _ix + _cw * _o.fx;
    var _cy = _iy + _ch * _o.fy;
    draw_sprite_ext(_spr, 0,
        _cx - (_sw / 2 - sprite_get_xoffset(_spr)) * _s,
        _cy - (_sh / 2 - sprite_get_yoffset(_spr)) * _s,
        _s, _s, 0, c_white, 1);
}