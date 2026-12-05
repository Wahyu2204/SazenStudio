function weapon_owned(_w) {
    if (_w == 1) return global.has_wood_weapon;
    if (_w == 2) return global.has_linggis;
    if (_w == 3) return global.has_kapak;
    return false;
}

function weapon_stats(_w) {
    switch (_w) {
        case 2:  return { dmg: 0.75, spd: 1.5, range: 262 };  // linggis
        case 3:  return { dmg: 2,    spd: 1,   range: 75 };   // kapak
        default: return { dmg: 1,    spd: 1,   range: 150 };  // kayu
    }
}

// _kind: "idle", "atk1", "atk2"
function weapon_sprite(_w, _kind, _left) {
    if (_kind == "idle") {
        switch (_w) {
            case 1: return _left ? idle_baskara_weapon_left : idle_baskara_weapon_right;
            case 2: return _left ? idle_baskara_linggis_left : idle_baskara_linggis_right;
            case 3: return _left ? idle_baskara_kapak_left : idle_baskara_kapak_right;
            default: return _left ? idle_baskara_left : idle_baskara_right;
        }
    }
    var _a1 = (_kind == "atk1");
    switch (_w) {
        case 2: return _a1 ? (_left ? attack_linggis_left : attack_linggis_right)
                           : (_left ? attack_2_linggis_left : attack_2_linggis_right);
        case 3: return _a1 ? (_left ? attack_kapak_left : attack_kapak_right)
                           : (_left ? attack_2_kapak_left : attack_2_kapak_right);
        default: return _a1 ? (_left ? attack_baskara_left : attack_baskara_right)
                            : (_left ? attack_2_baskara_left : attack_2_baskara_right);
    }
}

// Apakah sprite ini menghadap kiri
function spr_is_left(_s) {
    return (_s == walk_baskara_left || _s == run_baskara_left || _s == idle_baskara_left
        || _s == hurt_baskara_left || _s == attack_baskara_left || _s == attack_2_baskara_left
        || _s == idle_baskara_weapon_left || _s == idle_baskara_linggis_left
        || _s == idle_baskara_kapak_left || _s == attack_linggis_left
        || _s == attack_2_linggis_left || _s == attack_kapak_left || _s == attack_2_kapak_left);
}