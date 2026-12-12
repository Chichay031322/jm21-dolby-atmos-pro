#!/system/bin/sh
MODDIR=${0%/*}

until [ "$(getprop sys.boot_completed)" = "1" ]; do
  sleep 2
done

# Launch Dolby DMS 2.0 HIDL service for UI <-> DSP communication
DMS_BIN="/vendor/bin/hw/vendor.dolby.hardware.dms@2.0-service"
if [ -x "$DMS_BIN" ] && ! pgrep -f "vendor.dolby.hardware.dms@2.0-service" > /dev/null; then
  "$DMS_BIN" &
  sleep 1
fi

# Restart audioserver so it binds to the newly started DMS service
killall audioserver
