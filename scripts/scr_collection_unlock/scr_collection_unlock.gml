
function collection_unlock(_item_id) {

    // Total 20 slot
    if (_item_id < 0 || _item_id >= 20) {
        return;
    }

    // Simpan bahwa item pernah diperoleh
    ini_open("save.ini");

    ini_write_real(
        "Collections",
        "item_" + string(_item_id),
        1
    );

    ini_close();

    show_debug_message(
        "Collection unlocked: " + string(_item_id)
    );
}
