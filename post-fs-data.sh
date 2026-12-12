#!/system/bin/sh
MODDIR=${0%/*}
ORIG_XML="/vendor/etc/audio_effects.xml"
MOD_XML="$MODDIR/system/vendor/etc/audio_effects.xml"

mkdir -p "$MODDIR/system/vendor/etc"

if [ -f "$ORIG_XML" ]; then
  cp -f "$ORIG_XML" "$MOD_XML"

  # Remove conflicting Dirac/MusicFX blocks if present
  sed -i '/dirac/d' "$MOD_XML"
  sed -i '/misoundfx/d' "$MOD_XML"

  # Inject Dolby DAX3 library and effect UUID
  if ! grep -q "libswdax.so" "$MOD_XML"; then
    sed -i '/<libraries>/a \        <library name="dap" path="libswdax.so"/>' "$MOD_XML"
    sed -i '/<effects>/a \        <effect name="dap" library="dap" uuid="9d4921da-8225-4f29-aefa-39537a04bcaa"/>' "$MOD_XML"
  fi
fi
