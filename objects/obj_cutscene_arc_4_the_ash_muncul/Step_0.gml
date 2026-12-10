// Hitung waktu cutscene
cutscene_timer++;

// Hitung kedipan tulisan
blink_timer++;

if (blink_timer >= room_speed * 0.5) {
    blink_timer = 0;
    show_skip_text = !show_skip_text;
}

// Cek status video
var status = video_get_status();

// Tombol skip
var key_skip =
    keyboard_check_pressed(vk_space)
    || keyboard_check_pressed(vk_enter)
    || keyboard_check_pressed(vk_escape);

// Skip hanya bisa dilakukan setelah 5 detik
if (cutscene_timer >= skip_delay && key_skip) {

    video_close();
	global.cutscene_arc4_ash_done = true;
	global.game_paused = false;
    room_goto(ARC_4);

} 
// Jika video selesai secara normal
else if (cutscene_timer > room_speed && status == video_status_closed) {

    video_close();
	global.cutscene_arc4_ash_done = true;
	global.game_paused = false;
    room_goto(ARC_4);
}

global.ash_cutscene_done = true;
global.ash_cs_return = true;