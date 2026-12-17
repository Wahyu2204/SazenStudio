// Urutan: 0 bingkai,1 buku,2 jam_pasir,3 jangka,4 obeng,5 ornamen,6 palu,7 pinset,8 tang,
//         9 bola_armillary,10 botol,11 kain,12 kotak_peralatan,13 sketsa
function pz_init() {
    if (variable_global_exists("pz_ver") && global.pz_ver == 3) return;
    global.pz_ver = 3;

    global.pz_spr = [spr_bingkai, spr_buku, spr_jam_pasir, spr_jangka, spr_obeng, spr_ornamen,
                     spr_palu, spr_pinset, spr_tang, spr_bola_armillary, spr_botol, spr_kain,
                     spr_kotak_peralatan, spr_sketsa];
    global.pz_x  = array_create(14, 0.5);
    global.pz_y  = array_create(14, 0.5);
    global.pz_a  = array_create(14, 0);
    global.pz_on = array_create(14, false);

    for (var i = 0; i < 9; i++) {          // 9 barang awal ada di meja
        global.pz_on[i] = true;
        global.pz_x[i] = 0.08 + i * 0.1;
        global.pz_y[i] = (i mod 2 == 0) ? 0.75 : 0.3;
        global.pz_a[i] = i * 40;
    }

    if (!variable_global_exists("pz_solved")) global.pz_solved = false;
    if (!variable_global_exists("kode_laci")) global.kode_laci = "4173";
}

// Target tiap angka: [id barang, x, y, sudut]. Stel sampai pas.
function pz_groups() {
    return [
        [ [0,0.12,0.30,0],  [1,0.12,0.55,90], [2,0.12,0.80,0]  ],
        [ [3,0.38,0.30,45], [4,0.38,0.55,0],  [5,0.38,0.80,90] ],
        [ [6,0.62,0.30,0],  [7,0.62,0.55,135],[8,0.62,0.80,0]  ],
        [ [9,0.88,0.30,0],  [10,0.88,0.55,0], [11,0.88,0.80,60]]
    ];
}

function pz_item_ok(_t) {
    var _i = _t[0];
    return global.pz_on[_i]
        && abs(global.pz_x[_i] - _t[1]) < 0.04
        && abs(global.pz_y[_i] - _t[2]) < 0.12
        && abs(angle_difference(global.pz_a[_i], _t[3])) < 20;
}

#macro PZ_Y0 0.10
#macro PZ_YH 0.10

#macro DEV_MODE false   // ubah ke false saat game dirilis

// Posisi dan ukuran meja di layar. cy = titik tengah vertikal (0..1), zoom = 1 normal
function pz_table(_cy, _zoom) {
    var _gw = display_get_gui_width();
    var _gh = display_get_gui_height();
    var _sp = spr_meja_kerja_detail;
    var _w = sprite_get_width(_sp);
    var _h = sprite_get_height(_sp);
    var _ms = variable_global_exists("pz_meja") ? global.pz_meja : 0.6;
    var _fit = min(_gw * _ms / _w, _gh * _ms / _h) * _zoom;
    return { s: _fit, w: _w * _fit, h: _h * _fit,
             x: _gw / 2 - _w * _fit / 2, y: _gh * _cy - _h * _fit / 2 };
}

// Titik tengah barang i di atas meja (layar)
function pz_item_pos(_t, _i) {
    return { x: _t.x + global.pz_x[_i] * _t.w,
             y: _t.y + _t.h * (PZ_Y0 + global.pz_y[_i] * PZ_YH) };
}

// Skala barang i di meja
function pz_item_scale(_t, _i) {
    var _sp = global.pz_spr[_i];
    return (_t.w * 0.09) / max(sprite_get_width(_sp), sprite_get_height(_sp));
}

// Gambar sprite terpusat di (_x,_y), origin apa pun, sudah memperhitungkan rotasi
function pz_draw_c(_sp, _x, _y, _s, _a, _col, _alpha) {
    var _ox = (sprite_get_width(_sp) / 2 - sprite_get_xoffset(_sp)) * _s;
    var _oy = (sprite_get_height(_sp) / 2 - sprite_get_yoffset(_sp)) * _s;
    var _d = point_distance(0, 0, _ox, _oy);
    var _dir = point_direction(0, 0, _ox, _oy) + _a;
    draw_sprite_ext(_sp, 0, _x - lengthdir_x(_d, _dir), _y - lengthdir_y(_d, _dir),
                    _s, _s, _a, _col, _alpha);
}

// Outline kuning yang ikut rotasi dan skala barang
function pz_draw_outline(_sp, _x, _y, _s, _a, _col, _alpha, _w) {
    for (var k = 0; k < 8; k++) {
        pz_draw_c(_sp, _x + lengthdir_x(_w, k * 45), _y + lengthdir_y(_w, k * 45),
                  _s, _a, _col, _alpha);
    }
}