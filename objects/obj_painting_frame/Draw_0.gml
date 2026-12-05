// Outline mengikuti bentuk sprite saat kursor di atas bingkai
if (!instance_exists(obj_puzzle_ui) && position_meeting(mouse_x, mouse_y, id)) {
    draw_self_outline(c_yellow, 3);
}
draw_self();