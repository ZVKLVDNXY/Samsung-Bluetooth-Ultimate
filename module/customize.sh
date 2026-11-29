SKIPUNZIP=1

LOCALE=$(getprop persist.sys.locale)
[ -z "$LOCALE" ] && LOCALE=$(getprop ro.product.locale)
IS_RU=0
case "$LOCALE" in ru*|RU*) IS_RU=1 ;; esac

ui_print " "
ui_print "┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓"
ui_print "┃    Samsung Bluetooth Ultimate  v1.0      ┃"
if [ "$IS_RU" -eq 1 ]; then
  ui_print "┃    Патч Knox • LE Audio • WebUI X        ┃"
else
  ui_print "┃    Knox Patch • LE Audio • WebUI X       ┃"
fi
ui_print "┃              by ZVKLVDNXY                ┃"
ui_print "┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛"
ui_print " "

if [ "$IS_RU" -eq 1 ]; then
  ui_print "▶ [1/5] Проверка устройства и среды..."
else
  ui_print "▶ [1/5] Checking device and environment..."
fi

BRAND=$(getprop ro.product.brand | tr '[:upper:]' '[:lower:]')
MODEL=$(getprop ro.product.model)
ui_print "   • $BRAND $MODEL"

MAGISKBOOT=""
for MB in /data/adb/magisk/magiskboot /data/adb/ksu/bin/magiskboot /data/adb/ap/bin/magiskboot $(which magiskboot 2>/dev/null); do
  if [ -x "$MB" ]; then
    MAGISKBOOT="$MB"
    break
  fi
done
[ -z "$MAGISKBOOT" ] && abort "✖ Error: magiskboot not found!"

if [ "$IS_RU" -eq 1 ]; then
  ui_print "▶ [2/5] Поиск библиотеки Bluetooth..."
else
  ui_print "▶ [2/5] Locating Bluetooth library..."
fi

SRC_LIB=""
for P in \
  /apex/com.android.bt/lib64/libbluetooth_jni.so \
  /apex/com.android.btservices/lib64/libbluetooth_jni.so \
  /system/lib64/libbluetooth_jni.so \
  /system/system_ext/lib64/libbluetooth_jni.so; do
  if [ -f "$P" ]; then
    SRC_LIB="$P"
    break
  fi
done
[ -z "$SRC_LIB" ] && abort "✖ Error: libbluetooth_jni.so not found!"
ui_print "   • $SRC_LIB"

mkdir -p "$MODPATH/system/lib64" \
         "$MODPATH/system/apex/com.android.bt/lib64" \
         "$MODPATH/system/apex/com.android.btservices/lib64"

WORK_LIB="$MODPATH/system/lib64/libbluetooth_jni.so"
cp -f "$SRC_LIB" "$WORK_LIB"

if [ "$IS_RU" -eq 1 ]; then
  ui_print "▶ [3/5] Поиск сигнатуры One UI 5.0 – 8.5+..."
else
  ui_print "▶ [3/5] Scanning for One UI 5.0 – 8.5+ signature..."
fi

WINDOWS=$(od -An -tx1 -v "$WORK_LIB" | tr -d ' ' | awk 'NR>1 {print prev $0} {prev=$0}')
PATCHED=0

MATCH=$(echo "$WINDOWS" | grep -oE '[0-9a-f]{4}3948050037[0-9a-f]{2}008052' | head -n 1)
if [ -n "$MATCH" ]; then
  REPL=$(echo "$MATCH" | sed 's/48050037/2a000014/')
  ui_print "   • Matched One UI 7/8/8.5+"
  "$MAGISKBOOT" hexpatch "$WORK_LIB" "$MATCH" "$REPL" >/dev/null 2>&1 && PATCHED=1
fi

if [ "$PATCHED" -eq 0 ]; then
  for PAIR in \
    "88000034e8030032:1f2003d5e8031f2a" \
    "6804003528008052:2a00001428008052" \
    "480500352800805228cb1e39:2a0000142800805228cb1e39" \
    "4805003528008052284b1e39:2a00001428008052284b1e39" \
    "28ab5e394805003528008052:28ab5e392a00001428008052" \
    "280b5d394805003528008052:280b5d392a00001428008052"; do
    ORIG="${PAIR%%:*}"
    NEW="${PAIR##*:}"
    if echo "$WINDOWS" | grep -q "$ORIG"; then
      ui_print "   • Matched One UI 5/6/7"
      "$MAGISKBOOT" hexpatch "$WORK_LIB" "$ORIG" "$NEW" >/dev/null 2>&1 && PATCHED=1 && break
    fi
  done
fi

if [ "$PATCHED" -eq 0 ]; then
  if echo "$WINDOWS" | grep -qE '[0-9a-f]{4}392a000014[0-9a-f]{2}008052'; then
    ui_print "   • Already patched"
    PATCHED=1
  fi
fi

if [ "$PATCHED" -eq 0 ]; then
  rm -rf "$MODPATH"
  if [ "$IS_RU" -eq 1 ]; then
    abort "✖ Подходящая сигнатура не найдена. Установка отменена."
  else
    abort "✖ Compatible signature not found. Installation aborted."
  fi
fi

if [ "$IS_RU" -eq 1 ]; then
  ui_print "▶ [4/5] Установка файлов и интерфейса WebUI X..."
else
  ui_print "▶ [4/5] Installing files and WebUI X interface..."
fi

cp -f "$WORK_LIB" "$MODPATH/system/apex/com.android.bt/lib64/libbluetooth_jni.so"
cp -f "$WORK_LIB" "$MODPATH/system/apex/com.android.btservices/lib64/libbluetooth_jni.so"

OLD_MOD="/data/adb/modules/universal_samsung_bt_fix"
unzip -oq "$ZIPFILE" -x "META-INF/*" "customize.sh" -d "$MODPATH"

if [ "$IS_RU" -eq 1 ]; then
  sed -i 's/^description=.*/description=Патч Bluetooth, LE Audio\/Auracast и аудио-твики с управлением в WebUI X./' "$MODPATH/module.prop"
fi

[ -f "$OLD_MOD/settings.conf" ] && cp -f "$OLD_MOD/settings.conf" "$MODPATH/settings.conf"
[ -f "$OLD_MOD/bt_power_state.conf" ] && cp -f "$OLD_MOD/bt_power_state.conf" "$MODPATH/bt_power_state.conf"
[ -f "$OLD_MOD/bt_device_volumes.conf" ] && cp -f "$OLD_MOD/bt_device_volumes.conf" "$MODPATH/bt_device_volumes.conf"

if [ "$IS_RU" -eq 1 ]; then
  ui_print "▶ [5/5] Настройка прав доступа..."
else
  ui_print "▶ [5/5] Setting permissions..."
fi

set_perm_recursive "$MODPATH" 0 0 0755 0644
set_perm "$MODPATH/post-fs-data.sh" 0 0 0755
set_perm "$MODPATH/service.sh" 0 0 0755
set_perm "$MODPATH/apply_props.sh" 0 0 0755
set_perm "$MODPATH/action.sh" 0 0 0755

ui_print " "
if [ "$IS_RU" -eq 1 ]; then
  ui_print "✔ Установка завершена! Перезагрузите телефон."
else
  ui_print "✔ Installation complete! Please reboot your device."
fi
ui_print " "
