if (click_delay > 0) click_delay--;
fade = min(fade + 0.08, 1);

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

hover_img  = point_in_rectangle(_mx, _my, img_x, img_y, img_x + img_w, img_y + img_h);
hover_prev = point_in_rectangle(_mx, _my, nav_prev_x - nav_size / 2, nav_y - nav_size / 2, nav_prev_x + nav_size / 2, nav_y + nav_size / 2);
hover_next = point_in_rectangle(_mx, _my, nav_next_x - nav_size / 2, nav_y - nav_size / 2, nav_next_x + nav_size / 2, nav_y + nav_size / 2);

var _move = (keyboard_check_pressed(vk_right) || keyboard_check_pressed(ord("D")))
          - (keyboard_check_pressed(vk_left)  || keyboard_check_pressed(ord("A")));

if (click_delay <= 0 && mouse_check_button_pressed(mb_left)) {

    if (hover_prev) _move = -1;
    else if (hover_next) _move = 1;
    else if (hover_img) {
        // Buka halaman detail kalau terbuka
        if (unlocked[index] && memory_sprites[index] != -1) {
            global.memory_artwork_selected = index;
            room_goto(Memory_Artwork_Detail_Menu);
        }
    }
}

if (_move != 0) {
    index = (index + _move + 5) mod 5;   // berputar Arc 1 sampai 5
    fade = 0;
}

// Kembali ke Gallery
if (mouse_check_button_pressed(mb_right) || keyboard_check_pressed(vk_escape)) {
    room_goto(Gallery_Menu);
}