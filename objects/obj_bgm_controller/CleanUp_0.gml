
// Prevent cleanup errors from duplicate controller

if (!variable_instance_exists(id, "bgm_handle"))
{
    exit;
}

// Stop managed audio

if (bgm_handle != -1)
    audio_stop_sound(bgm_handle);

if (ambience_id != -1)
    audio_stop_sound(ambience_id);

if (ticking_id != -1)
    audio_stop_sound(ticking_id);

if (whisper_id != -1)
    audio_stop_sound(whisper_id);
