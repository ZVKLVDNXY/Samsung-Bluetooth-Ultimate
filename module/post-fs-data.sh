#!/system/bin/sh
MODDIR=${0%/*}
LIB="$MODDIR/system/lib64/libbluetooth_jni.so"

for TARGET in /apex/com.android.bt/lib64/libbluetooth_jni.so /apex/com.android.btservices/lib64/libbluetooth_jni.so; do
  if [ -f "$TARGET" ]; then
    chcon u:object_r:system_lib_file:s0 "$LIB" 2>/dev/null
    mount --bind "$LIB" "$TARGET"
  fi
done
sh "$MODDIR/apply_props.sh"
