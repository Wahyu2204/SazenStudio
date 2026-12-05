display_set_gui_size(1920, 1000);

// Terapkan pengaturan yang tersimpan (volume, layar) sejak awal game
settings_init();
settings_apply_audio();

// Daftar tahap, dijalankan berurutan. time = detik (total, termasuk fade)
stages = [
    { type: "black", time: 1.0 },
    { type: "logo",  spr: spr_sazen,     time: 3 },
    { type: "logo",  spr: spr_developer, time: 5 },
    { type: "logo",  spr: spr_art,       time: 8 },
    { type: "logo",  spr: spr_writen,    time: 3 },
    { type: "video", file: "Cutscene_Misterius.mp4", time: 0, enabled: true },
    { type: "title", time: 4 }
];

stage = 0;
timer = 0;
fade_time = 0.8;          // detik untuk fade in dan fade out

video_started = false;
title_sprite = asset_get_index("loading_screen");   // -1 kalau belum ada

// Pindah ke tahap berikutnya
next_stage = function() {
    stage++;
    timer = 0;
    video_started = false;
};