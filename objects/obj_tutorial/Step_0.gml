var move_key = keyboard_check(ord("A")) || keyboard_check(ord("D"))
            || keyboard_check(vk_left) || keyboard_check(vk_right);
var run_key  = move_key && keyboard_check(vk_shift);
var can_play = !global.game_paused && !global.item_popup_active
            && !instance_exists(obj_pause_menu);

switch (stage) {

    // Tunggu dialog start selesai
    case 0:
        if (variable_global_exists("dialog_arc1_done") && global.dialog_arc1_done && can_play) {
            stage = 1; timer = 0; held = 0;
        }
        break;

    // Tutorial JALAN
    case 1:
        tut_title = "Lari";
        tut_keys  = ["A", "D", "<-", "->"];
        tut_hint  = "Kiri: A / Panah Kiri     Kanan: D / Panah Kanan";
        target_alpha = 1;
        timer++;
        if (move_key && can_play) held++;

        // Selesai setelah jalan ± 1 detik, atau timeout 15 detik
        if (held >= room_speed || timer >= room_speed * 15) {
            global.tut_walk_done = true;
            target_alpha = 0;
            stage = 2; timer = 0; held = 0;
        }
        break;

    // Jeda sebelum tutorial lari
    case 2:
        timer++;
        if (timer >= run_delay && can_play) {
            stage = 3; timer = 0; held = 0;
        }
        break;

    // Tunggu Baskara dapat senjata
    case 3:
        if (global.has_wood_weapon && can_play) {
            stage = 5; timer = 0;
        }
        break;

    // Tutorial ATTACK
    case 4:
        tut_title = "MENYERANG";
        tut_keys  = ["SPACE"];
        tut_hint  = "Tekan SPACE untuk menyerang";
        target_alpha = 1;
        timer++;
        if (keyboard_check_pressed(vk_space) && can_play) held++;

        if (held >= 2 || timer >= room_speed * 20) {
            global.tut_attack_done = true;
            target_alpha = 0;
            stage = 6;
        }
        break;
}

alpha = lerp(alpha, target_alpha, 0.1);
if (abs(alpha - target_alpha) < 0.01) alpha = target_alpha;