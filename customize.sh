#!/system/bin/sh
SKIPUNZIP=0

ui_print "***********************************************"
ui_print "  Dolby Atmos DAX3 Pro for FiiO JM21           "
ui_print "  Target: Snapdragon 680 / Android 13          "
ui_print "***********************************************"

ui_print "- Setting file & SELinux permissions..."
set_perm_recursive "$MODPATH" 0 0 0755 0644

if [ -d "$MODPATH/system/vendor/bin/hw" ]; then
  set_perm_recursive "$MODPATH/system/vendor/bin/hw" 0 2000 0755 0755 u:object_r:hal_audio_default_exec:s0
fi

if [ -d "$MODPATH/system/vendor/lib/soundfx" ]; then
  set_perm_recursive "$MODPATH/system/vendor/lib/soundfx" 0 0 0755 0644 u:object_r:same_process_hal_file:s0
fi

if [ -d "$MODPATH/system/vendor/lib64/soundfx" ]; then
  set_perm_recursive "$MODPATH/system/vendor/lib64/soundfx" 0 0 0755 0644 u:object_r:same_process_hal_file:s0
fi

if [ -d "$MODPATH/system/vendor/lib" ]; then
  set_perm "$MODPATH/system/vendor/lib/vendor.dolby.hardware.dms@2.0.so" 0 0 0644 u:object_r:same_process_hal_file:s0 2>/dev/null
fi

if [ -d "$MODPATH/system/vendor/lib64" ]; then
  set_perm "$MODPATH/system/vendor/lib64/vendor.dolby.hardware.dms@2.0.so" 0 0 0644 u:object_r:same_process_hal_file:s0 2>/dev/null
  set_perm "$MODPATH/system/vendor/lib64/libdlbdsservice.so" 0 0 0644 u:object_r:same_process_hal_file:s0 2>/dev/null
fi

ui_print "- Installation complete. Reboot to activate Dolby Atmos."
