#!/system/bin/sh
MODDIR=${0%/*}
CONF="$MODDIR/settings.conf"
STATE_FILE="$MODDIR/bt_power_state.conf"
VOL_FILE="$MODDIR/bt_device_volumes.conf"

while [ "$(getprop sys.boot_completed)" != "1" ]; do
  sleep 2
done
sleep 3

sh "$MODDIR/apply_props.sh"
[ -f "$CONF" ] && . "$CONF"

# 1. Restore saved Bluetooth ON/OFF state from before reboot
if [ "${keep_bt_state:-1}" = "1" ] && [ -f "$STATE_FILE" ]; then
  SAVED_STATE=$(cat "$STATE_FILE" | tr -d ' \n\r')
  CUR_STATE=$(settings get global bluetooth_on 2>/dev/null | tr -d ' \n\r')
  if [ "$SAVED_STATE" = "0" ] && [ "$CUR_STATE" != "0" ]; then
    svc bluetooth disable >/dev/null 2>&1
    settings put global bluetooth_on 0 >/dev/null 2>&1
  elif [ "$SAVED_STATE" = "1" ] && [ "$CUR_STATE" != "1" ]; then
    svc bluetooth enable >/dev/null 2>&1
    settings put global bluetooth_on 1 >/dev/null 2>&1
  fi
fi

touch "$VOL_FILE"
PREV_MAC=""

# 2. Monitor Bluetooth power state and per-headset volume
while true; do
  [ -f "$CONF" ] && . "$CONF"
  CUR_STATE=$(settings get global bluetooth_on 2>/dev/null | tr -d ' \n\r')

  if [ "${keep_bt_state:-1}" = "1" ]; then
    if [ "$CUR_STATE" = "0" ] || [ "$CUR_STATE" = "1" ]; then
      OLD_STATE=$(cat "$STATE_FILE" 2>/dev/null | tr -d ' \n\r')
      if [ "$CUR_STATE" != "$OLD_STATE" ]; then
        echo "$CUR_STATE" > "$STATE_FILE"
      fi
    fi
  fi

  if [ "${per_dev_vol:-1}" = "1" ] && [ "$CUR_STATE" = "1" ]; then
    ACTIVE_MAC=$(dumpsys bluetooth_manager 2>/dev/null | grep -E "mActiveDevice:|Active device:" | grep -oE '([0-9A-Fa-f]{2}:){5}[0-9A-Fa-f]{2}' | head -n 1)
    if [ -z "$ACTIVE_MAC" ]; then
      ACTIVE_MAC=$(dumpsys audio 2>/dev/null | grep -E "bt_a2dp|ble_headset" | grep -oE '([0-9A-Fa-f]{2}:){5}[0-9A-Fa-f]{2}' | head -n 1)
    fi

    if [ -n "$ACTIVE_MAC" ]; then
      if [ "$ACTIVE_MAC" != "$PREV_MAC" ]; then
        SAVED_VOL=$(grep "^$ACTIVE_MAC=" "$VOL_FILE" | cut -d'=' -f2 | tr -d ' \n\r')
        if [ -n "$SAVED_VOL" ]; then
          sleep 1
          cmd media_session volume --stream 3 --set "$SAVED_VOL" >/dev/null 2>&1 || \
          media volume --stream 3 --set "$SAVED_VOL" >/dev/null 2>&1
        fi
        PREV_MAC="$ACTIVE_MAC"
      else
        CUR_VOL=$(settings get system volume_music_bt_a2dp 2>/dev/null | tr -d ' \n\r')
        case "$CUR_VOL" in
          ''|*[!0-9]*)
            CUR_VOL=$(cmd media_session volume --stream 3 --get 2>/dev/null | grep -oE 'volume is [0-9]+' | awk '{print $3}')
            ;;
        esac
        if [ -n "$CUR_VOL" ]; then
          OLD_VOL=$(grep "^$ACTIVE_MAC=" "$VOL_FILE" | cut -d'=' -f2 | tr -d ' \n\r')
          if [ "$CUR_VOL" != "$OLD_VOL" ]; then
            grep -v "^$ACTIVE_MAC=" "$VOL_FILE" > "${VOL_FILE}.tmp"
            echo "$ACTIVE_MAC=$CUR_VOL" >> "${VOL_FILE}.tmp"
            mv -f "${VOL_FILE}.tmp" "$VOL_FILE"
          fi
        fi
      fi
    else
      PREV_MAC=""
    fi
  else
    PREV_MAC=""
  fi

  sleep 2
done
