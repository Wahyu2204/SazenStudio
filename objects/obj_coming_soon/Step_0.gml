timer++;

if (timer >= total_time) {
    audio_stop_all();
    room_goto(Main_Menu);
}