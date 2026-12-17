function resep_list() {
    return [
        { nama: "Nasi Goreng Telur",  benar: true  },
        { nama: "Sup Sayur Hijau",    benar: false },
        { nama: "Ikan Bakar",         benar: false },
        { nama: "Bubur Ayam",         benar: false }
    ];
}

// Teks petunjuk: 0 kulkas, 1 buku resep, 2 gambar Nada
function petunjuk_teks(_i) {
    switch (_i) {
        case 0: return "Catatan di kulkas:\n\"Nada tidak mau makan sayuran hijau.\nIkan juga tidak, bau amis.\"";
        case 1: return "Catatan di buku resep:\n\"Nada paling suka masakan hangat dari nasi.\nHarus mengenyangkan.\"";
        default: return "Gambar Nada: sepiring nasi kuning\ndengan telur mata sapi di atasnya.";
    }
}