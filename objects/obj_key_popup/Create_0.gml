global.item_popup_active = true;
wait_for_release = true;

// Pastikan popup digambar di depan obj_puzzle_ui
var puzzle_ui = instance_find(obj_puzzle_ui, 0);

if (puzzle_ui != noone) {
    depth = puzzle_ui.depth - 1;
}