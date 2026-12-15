if (click_delay > 0) click_delay--;
if (msg_timer > 0) msg_timer--;

var _t = pz_table(0.74, 1);
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);
var _r = _t.w * 0.045;

if (!closing) {
    gui_alpha = min(gui_alpha + 0.1, 1);

    var _hover = -1;
    for (var i = 0; i < 14; i++) {
        if (!global.pz_on[i]) continue;
        var _p = pz_item_pos(_t, i);
        if (point_distance(_mx, _my, _p.x, _p.y) < _r) _hover = i;
    }

    if (click_delay <= 0 && close_timer < 0) {
        if (drag < 0 && mouse_check_button_pressed(mb_left) && _hover >= 0) {
            drag = _hover;
            var _p0 = pz_item_pos(_t, drag);
            drag_dx = _p0.x - _mx;
            drag_dy = _p0.y - _my;
        }
        if (drag >= 0) {
            if (mouse_check_button(mb_left)) {
                global.pz_x[drag] = clamp((_mx + drag_dx - _t.x) / _t.w, 0.03, 0.97);
                global.pz_y[drag] = clamp((_my + drag_dy - _t.y - _t.h * PZ_Y0) / (_t.h * PZ_YH), 0.02, 0.98);
            } else drag = -1;
        }

        // Putar: roda mouse, atau Q / E
        var _sel = (drag >= 0) ? drag : _hover;
        if (_sel >= 0) {
            global.pz_a[_sel] += (mouse_wheel_up() - mouse_wheel_down()) * 10;
            if (keyboard_check(ord("Q"))) global.pz_a[_sel] += 3;
            if (keyboard_check(ord("E"))) global.pz_a[_sel] -= 3;
        }

        if (drag < 0 && mouse_check_button_pressed(mb_right)) closing = true;
    }

    // Cek tiap angka
    var _g = pz_groups();
    var _all = true;
    for (var d = 0; d < 4; d++) {
        var _n = 0;
        for (var k = 0; k < 3; k++) if (pz_item_ok(_g[d][k])) _n++;
        solved_count[d] = _n;
        if (_n < 3) _all = false;
    }
    if (_all && !global.pz_solved) {
	    global.pz_solved = true;
	    drag = -1;
	    close_timer = room_speed * 5;   // beri waktu pemain melihat angka di bayangan
	}
    if (close_timer > 0) { close_timer--; if (close_timer <= 0) closing = true; }
}
else {
    gui_alpha = max(gui_alpha - 0.1, 0);
    if (gui_alpha <= 0) instance_destroy();
}