
display_set_gui_size(1920, 1000);

click_delay = 5;

// =====================================
// SPRITE HALAMAN
// =====================================

// Ganti dengan nama sprite Collections sebenarnya
collection_page = collections_menu;

// =====================================
// PENGATURAN HALAMAN
// =====================================

page = 0;
total_pages = 2;
items_per_page = 10;

hover_slot = -1;
selected_item = -1;

// =====================================
// DAFTAR ITEM
// =====================================

items = array_create(20);

for (var i = 0; i < 20; i++) {

    items[i] = {
        name: "UNKNOWN",
        description: "Item belum diketahui.",
        spr: -1,
        unlocked: false
    };
}

// =====================================
// ITEM ARC 1
// =====================================

// Slot 0 - Balok Kayu
items[0].name = "BALOK KAYU";
items[0].description =
    "Balok kayu yang ditemukan Baskara setelah "
    + "pertemuannya dengan The Ash.";

// Slot 1 - Kunci Pagar
items[1].name = "KUNCI PAGAR";

items[1].description =
    "Kunci yang digunakan Baskara untuk membuka "
    + "pagar menuju area berikutnya.";

items[1].spr = key;

// Jika sprite item sudah tersedia, isi misalnya:
// items[0].spr = nama_sprite_balok_kayu;
// items[1].spr = nama_sprite_kunci;

// =====================================
// LOAD ITEM YANG SUDAH DIDAPAT
// =====================================

ini_open("save.ini");

for (var i = 0; i < array_length(items); i++) {

    items[i].unlocked =
        ini_read_real(
            "Collections",
            "item_" + string(i),
            0
        ) == 1;
}

ini_close();

// =====================================
// POSISI 10 SLOT
// GUI 1920x1000
// Format [x, y, width, height]
// =====================================

slot_rects = [
    [306, 280, 220, 193],  // Baris 1 kolom 1
    [579, 280, 220, 193],  // Baris 1 kolom 2
    [851, 280, 220, 193],  // Baris 1 kolom 3
    [1124, 280, 220, 193], // Baris 1 kolom 4
    [1396, 280, 220, 193], // Baris 1 kolom 5

    [306, 520, 220, 193],  // Baris 2 kolom 1
    [579, 520, 220, 193],  // Baris 2 kolom 2
    [851, 520, 220, 193],  // Baris 2 kolom 3
    [1124, 520, 220, 193], // Baris 2 kolom 4
    [1396, 520, 220, 193]  // Baris 2 kolom 5
];
