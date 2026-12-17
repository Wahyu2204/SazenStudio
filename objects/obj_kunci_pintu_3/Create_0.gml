if (!variable_global_exists("has_kunci_pintu_3")) global.has_kunci_pintu_3 = false;
if (!variable_global_exists("dialog_note_3_done")) global.dialog_note_3_done = false;

if (global.has_kunci_pintu_3) { instance_destroy(); exit; }

picked = false;
popup_timer = 0;