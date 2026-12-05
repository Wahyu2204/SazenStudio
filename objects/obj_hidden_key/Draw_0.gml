// Gambar sprite kunci
draw_sprite(key, 0, x, y);

// Tampilkan petunjuk jika player berada di dekat kunci
var player = instance_nearest(x, y, obj_player);

if (player != noone && point_distance(x, y, player.x, player.y) <= 48) {
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_text(x, y - 25, "[E] Ambil Kunci");
    draw_set_halign(fa_left);
    draw_set_color(c_white);
}