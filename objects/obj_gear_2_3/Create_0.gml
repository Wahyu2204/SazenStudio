if (!variable_global_exists("has_gear_2")) global.has_gear_2 = false;
if (!variable_global_exists("dialog_note_3_done")) global.dialog_note_3_done = false;

if (global.has_gear_2) { instance_destroy(); exit; }

picked = false;
popup_timer = 0;