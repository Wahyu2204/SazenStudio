if (wait_for_release) {

    if (!keyboard_check(ord("E"))) {
        wait_for_release = false;
    }

} else if (keyboard_check_pressed(ord("E"))) {

    global.item_popup_active = false;
    instance_destroy();
}