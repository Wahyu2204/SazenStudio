function gear_dimiliki(_i) {
    return global.gear_ambil[_i] || DEV_MODE;
}

function gear_semua_terpasang() {
    return global.gear_terpasang[0] && global.gear_terpasang[1] && global.gear_terpasang[2];
}