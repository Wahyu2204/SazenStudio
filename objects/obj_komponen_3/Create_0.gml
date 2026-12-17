if (!variable_global_exists("komponen_ambil"))
    global.komponen_ambil = [false, false, false];

if (!variable_instance_exists(id, "idx"))
    idx = 0;

if (idx < 0 || idx > 2) {
    show_debug_message("Index komponen salah: " + string(idx));
    instance_destroy();
    exit;
}

sprs = [
    spr_komponen_kotak_musik_1,
    spr_komponen_kotak_musik_2,
    spr_komponen_kotak_musik_3
];

sprite_index = sprs[idx];

image_xscale = 0.2;
image_yscale = 0.2;