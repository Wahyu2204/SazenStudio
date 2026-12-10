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

/// Sprite Ash. _state: "idle","walk","run","hurt","death"
function ash_sprite(_arc, _state, _left) {
    if (_arc == 4) {
        if (_state == "idle") return _left ? idle_the_ash_4_left : idle_the_ash_4_right;
        if (_state == "walk") return _left ? walk_the_ash_4_left : walk_the_ash_4_right;
        if (_state == "run")  return _left ? run_the_ash_4_left  : run_the_ash_4_right;
		if (_state == "hurt") return _left ? hurt_the_ash_4_left  : hurt_the_ash_4_right;
		if (_state == "death") return _left ? death_the_ash_4_left  : death_the_ash_4_right;
    }
    switch (_state) {
        case "idle":  return _left ? idle_the_ash_left : idle_the_ash_right;
        case "walk":  return _left ? walk_the_ash_left : walk_the_ash_right;
        case "run":   return _left ? run_the_ash_left : run_the_ash_right;
        case "hurt":  return _left ? hurt_the_ash_left : hurt_the_ash_right;
        case "death": return _left ? death_the_ash_left : death_the_ash_right;
    }
    return the_ash_normal;
}