/// Mengembalikan HP maksimum The Ash berdasarkan arc dan tipe
function ash_get_max_hp(_arc, _type) {
    if (_arc == 1 || _arc == 2) {
        if (_type == "idle") return 4;
        if (_type == "walk") return 3;
    }
    else if (_arc == 4) {
        if (_type == "idle") return 6;
        if (_type == "walk") return 4;
        if (_type == "run")  return 3;
    }
    return 4; // default pengaman
}

/// Mengembalikan damage (jumlah hit) ke Baskara berdasarkan tipe
function ash_get_damage(_type) {
    if (_type == "idle") return 1;
    if (_type == "walk") return 2;
    if (_type == "run")  return 3;
    return 1;
}