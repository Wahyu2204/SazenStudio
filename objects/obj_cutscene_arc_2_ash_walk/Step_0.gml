// Buka video setelah jeda
if (!video_opened) {
    open_delay--;
    if (open_delay <= 0) {
        video_open("Cutscene_ARC_2_The_Ash_Walk.mp4");
        video_enable_loop(false);
        video_opened = true;
    }
    exit;
}

cutscene_timer++;

blink_timer++;
if (blink_timer >= room_speed * 0.5) {
    blink_timer = 0;
    show_skip_text = !show_skip_text;
}

var status = video_get_status();

var key_skip =
    keyboard_check_pressed(vk_space)
    || keyboard_check_pressed(vk_enter)
    || keyboard_check_pressed(vk_escape);

if (cutscene_timer >= skip_delay && key_skip) {
    video_close();
	global.ash_walk_cs_done = true;
	global.game_paused = false;
	room_goto(ARC_2);
	}
else if (cutscene_timer > room_speed && status == video_status_closed) {
    video_close();
	global.ash_walk_cs_done = true;
	global.game_paused = false;
	room_goto(ARC_2);
}