if (!variable_global_exists("kompor_menyala")) global.kompor_menyala = false;

depth = -100;
global.game_paused = true;

gui_alpha = 0;
closing = false;
click_delay = 3;

// Efek tiap katup terhadap pipa [A, B, C]
M = [ [2, -1, 1],
      [1,  2, -1],
      [-1, 1,  2] ];
base   = [3, 3, 3];
target = [6, 5, 8];
v = global.kompor_menyala ? [2, 1, 2] : [0, 0, 0];   // putaran tiap katup
vmax = 5;

get_p = function() {
    var _r = [base[0], base[1], base[2]];
    for (var j = 0; j < 3; j++)
        for (var k = 0; k < 3; k++) _r[k] += v[j] * M[j][k];
    return _r;
};

msg = global.kompor_menyala ? "Tekanan sudah seimbang." : "Kompor tidak bisa menyala. Tekanan pipa tidak seimbang.";
msg_timer = room_speed * 4;
close_timer = -1;

pipe_size = 0.45;   // tinggi pipa relatif ke layar