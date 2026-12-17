// id: 0 nasi, 1 telur, 2 bawang, 3 tomat, 4 sayur hijau, 5 bumbu (toples)
function bahan_nama(_i) {
    var _n = ["Nasi", "Telur", "Bawang", "Tomat", "Sayur Hijau", "Bumbu"];
    return _n[_i];
}

// Kotak tiap bahan di gambar: [x1, y1, x2, y2]
function bahan_box(_i) {
    var _b = [
        [0.10, 0.10, 0.42, 0.50],   // nasi (karung kiri atas)
        [0.40, 0.25, 0.63, 0.50],   // telur (keranjang)
        [0.09, 0.50, 0.34, 0.73],   // bawang
        [0.61, 0.22, 0.80, 0.50],   // tomat
        [0.72, 0.02, 0.95, 0.50],   // sayur hijau
        [0.35, 0.52, 0.68, 0.73]    // toples bumbu
    ];
    return _b[_i];
}

// Urutan benar: bawang, telur, nasi, bumbu
function masak_urutan() { return [2, 1, 0, 5]; }

function masak_urutan_teks() {
    return "Cara membuat: tumis bawang, masukkan telur,\nlalu nasi, terakhir taburkan bumbu.";
}

// Posisi kotak bahan ke-_k dari _n bahan (baris tengah layar)
function bahan_slot(_k, _n, _cy) {
    var _gw = display_get_gui_width();
    var _sz = 130;
    return { x: _gw / 2 + (_k - (_n - 1) / 2) * (_sz + 30), y: _cy, sz: _sz };
}