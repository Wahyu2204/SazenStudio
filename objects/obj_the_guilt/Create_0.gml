// Belum waktunya muncul, atau sudah dikalahkan
if (!global.cutscene_arc5_guilt_done || global.guilt_defeated) {
    instance_destroy();
    exit;
}

facing_direction = "left";     // menghadap Baskara (ubah sesuai posisi)
sprite_index = (facing_direction == "left") ? the_guilt_idle_left : the_guilt_idle_right;
image_speed = 0.5;

// Efek muncul perlahan
image_alpha = 0;
fade_in_speed = 0.02;

hp_guilt = 10;                 // sementara, ganti sesuai desainmu
is_dead = false;

// ===== Phase 1: Fireball =====
// "wait" = belum mulai, "rise" = naik ke udara, "float" = melayang
state = "wait";

ground_y = y;
float_height = 220;             // setinggi apa dia melayang (px)
rise_speed = 0.03;              // makin besar makin cepat naik
float_t = 0;                    // waktu untuk gerak naik-turun

shield_alpha = 0;
shield_radius = 150;            // ukuran shield (px)
shield_t = 0;                   // waktu untuk denyut shield

if (!variable_global_exists("guilt_fight_started")) global.guilt_fight_started = false;
global.guilt_shield_active = false;   // dibaca kode serangan pemain nanti

phase = 1;   // 1 = Fireball, 2 = Ground Spike, dst

// ===== Serangan Fireball Rain =====
attack_timer = room_speed * 2;   // jeda sebelum serangan pertama

// Tiap anggota: [offset_x dari Baskara, delay frame]
patterns = [
    // Single: tepat di Baskara
    [ [0, 0] ],
    // Double: satu di Baskara, satu di sisi lain
    [ [0, 0], [-260, 25] ],
    [ [0, 0], [260, 25] ],
    // Triple: menyebar dengan jeda kecil
    [ [-300, 0], [0, 20], [300, 40] ],
    // Sapuan kiri ke kanan
    [ [-360, 0], [-120, 20], [120, 40], [360, 60] ],
    // Sapuan kanan ke kiri
    [ [360, 0], [120, 20], [-120, 40], [-360, 60] ]
];

// ===== Fase Kelelahan =====
float_duration = room_speed * 20;   // lama melayang sebelum kelelahan
float_timer = float_duration;
descend_speed = 0.05;

hits_needed = 5;
hits_taken = 0;
hurt_timer = 0;
can_be_hit = false;                 // true hanya saat kneeling

// Dipanggil Baskara saat memukul
take_hit = function() {
    if (!can_be_hit) return;
    can_be_hit = false;             // tidak bisa kena dobel selama animasi hurt
    hits_taken++;
    state = "hurt";
    hurt_timer = 36;
    image_index = 0;
};

kneel_duration = room_speed * 6;   // lama kneeling kalau tidak dipukul
kneel_timer = 0;

// ===== Phase 3: Combination =====
// Fireball + spike berdekatan. Format: [offset_x, delay, tipe] (0 = fireball, 1 = spike)
patterns_combo = [
    // Spike di Baskara, lalu fireball jatuh di kanan dan kiri jalur kabur
    [ [0,0,1], [200,70,0], [-200,70,0] ],

    // Spike di dua sisi, fireball menutup tengah setelah pemain bergerak
    [ [-150,0,1], [150,0,1], [0,75,0] ],

    // Spike lalu fireball beruntun (menjaga pemain terus bergerak)
    [ [0,0,1], [220,65,0], [-220,90,0], [0,115,0] ],

    // Spike sapuan kiri ke kanan, fireball menyusul dari belakang
    [ [-300,0,1], [-100,20,1], [100,40,1], [-300,85,0], [100,105,0] ],

    // Spike kiri dan kanan, fireball menutup dua jalur kabur
    [ [-260,0,1], [260,0,1], [-260,80,0], [260,80,0], [0,100,0] ]
];

phase3_float_duration = room_speed * 30;
final_stage = false;     // true setelah 5 hit terakhir
final_timer = 0;

death_done = false;
death_wait = 0;