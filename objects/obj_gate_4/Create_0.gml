gate_open = global.gate4_open;

// Area interaksi
interaction_range = 200;   // jarak kiri/kanan dari tengah teralis

ind_ox = 0;      // geser tulisan kiri/kanan dari tengah teralis
ind_oy = -200;   // geser tulisan atas/bawah dari titik gambar teralis

// Posisi dan skala sprite teralis (sesuaikan dengan background)
gate_offset_x = 22;
gate_offset_y = -222;
gate_scale_x = 1.34;
gate_scale_y = 1.34;

// Khusus sprite teralis TERBUKA
open_offset_x = 8;
open_offset_y = -222;
open_scale_x = 1.55;
open_scale_y = 1.45;

msg = "";
msg_timer = 0;

progress = global.gate4_progress;   // 0 sampai 100
break_rate = 3;                     // % per detik saat E ditahan
decay_delay = room_speed * 3;       // jeda sebelum progres turun
decay_interval = room_speed * 3;    // tiap 3 detik turun 1%
decay_amount = 1;
idle_timer = 0;
decay_timer = 0;
is_breaking = false;

// ===== QTE =====
qte_active = false;
qte_lock = false;                 // true saat QTE berputar dan Baskara diam
qte_timer = 0;
qte_next = room_speed * 6;
qte_stage = 0;                    // 0 detik, 1 menit, 2 jam
qte_angles = [0, 0, 0];           // sudut tiap jarum
qte_target = [0, 0, 0];           // sudut tengah area target tiap jarum
qte_speed = [3, 2, 1];            // derajat per frame
qte_tol = 12;                     // toleransi (derajat)
qte_line_offset = 0;      // selisih sudut garis putih dari titik tengah busur
qte_scale = 0.5;                  // ukuran jam
qte_target_scale = 1.5;           // skala area target dari tengah. Naikkan sampai di atas angka romawi
qte_needle_scale = 1;             // panjang jarum relatif ke jam
qte_needles = [spr_jarum_detik_qte, spr_jarum_menit_qte, spr_jarum_jam_qte];
fail_lock = 0;
qte_flash = 0;
qte_flash_timer = 0;
qte_target_scale = 1.3;      // ukuran busur
qte_target_radius = 150;   // jarak busur dari pusat jam (px di layar), naikkan sampai di atas angka romawi
qte_limit = room_speed * 8;    // batas waktu QTE (ubah angka 8)
qte_time_left = 0;
qte_paused = false;
qte_ready = 0;
relocate_positions = [];

qte_start = function() {
    qte_active = true;
    qte_stage = 0;
	qte_time_left = qte_limit;
    for (var i = 0; i < 3; i++) {
        qte_target[i] = irandom(359);
        qte_angles[i] = (qte_target[i] + irandom_range(120, 240)) mod 360;
    }
};

// ===== Global Teleport Timer =====
var _start_x = x;   // posisi instance yang kamu taruh di Room Editor (ujung kanan room)

slot_x = [300, room_width / 2, _start_x];   // kiri, tengah, kanan (kanan = posisi awal gate)
tp_interval = room_speed * 25;
tp_warn = room_speed * 2;
tp_warned = false;
shake_x = 0;

fail_tp_timer = 0;                    // hitung mundur sebelum pindah setelah gagal
fail_tp_delay = room_speed * 1;       // lama getar (1 detik)

fail_cd = 0;                        // cooldown teleport akibat gagal QTE
fail_cd_time = room_speed * 8;

if (global.gate4_open) {
    global.tp_stop = true;
    global.gate4_slot = 0;
}
if (global.gate4_slot < 0) global.gate4_slot = 2;   // mulai di ujung kanan
x = slot_x[global.gate4_slot];

final_anim = false;
final_timer = 0;
final_duration = room_speed * 2;   // lama animasi pembobolan terakhir

// debug
//global.ash4_spawn_stop = true;   // DEBUG
//global.dialog_baskara_terkejut_4_done = true;   // lewati dialog
//global.dialog_gate_4_done = true;
//global.has_linggis = true;