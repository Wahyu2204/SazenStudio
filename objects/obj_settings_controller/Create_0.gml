// ========================================
// PREVENT DUPLICATE CONTROLLER
// ========================================

if (instance_number(obj_settings_controller) > 1)
{
    instance_destroy();
    exit;
}

// ========================================
// INITIALIZE GLOBAL SETTINGS
// ========================================

scr_settings_load();
scr_settings_apply();