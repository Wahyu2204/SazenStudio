// Id simbol: 0 bintang, 1 bulan, 2 bunga, 3 hati
function melodi_nama(_i) {
    var _n = ["Bintang", "Bulan", "Bunga", "Hati"];
    return _n[_i];
}

function melodi_sprite(_i) {
    var _s = [spr_tombol_bintang, spr_tombol_bulan, spr_tombol_bunga, spr_tombol_hati];
    return _s[_i];
}

// Urutan benar: bulan, bintang, hati, bunga (dipakai tahap 4)
function melodi_urutan() { return [1, 0, 3, 2]; }

// Posisi tombol ke-_i di layar (GUI)
function tombol_pos(_i) {
    var _gw = display_get_gui_width();
    var _gh = display_get_gui_height();
    return { x: _gw / 2 + (_i - 1.5) * 170, y: _gh * 0.86, sz: 120 };
}

// Teks petunjuk: 0 gambar dinding, 1 rak boneka, 2 buku Nada
function petunjuk_musik_teks(_i) {
    switch (_i) {
        case 0: return "Gambar Nada di dinding:\nlangit malam. Bulan muncul lebih dulu,\nlalu bintang-bintang menyusul.";
        case 1: return "Boneka di rak berbaris rapi.\nBoneka berhati duduk sebelum boneka berbunga,\nkeduanya di bagian akhir barisan.";
        default: return "Buku kecil Nada:\n\"Lagu kotak musikku dimulai dari langit\ndan selalu selesai dengan bunga.\"";
    }
}