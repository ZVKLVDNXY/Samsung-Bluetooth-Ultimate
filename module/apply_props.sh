#!/system/bin/sh
MODDIR=${0%/*}
CONF="$MODDIR/settings.conf"
[ -f "$CONF" ] && . "$CONF"

RESETPROP="resetprop"
[ -x /data/adb/magisk/magisk ] && RESETPROP="/data/adb/magisk/magisk resetprop"
[ -x /data/adb/ksu/bin/resetprop ] && RESETPROP="/data/adb/ksu/bin/resetprop"
[ -x /data/adb/ap/bin/resetprop ] && RESETPROP="/data/adb/ap/bin/resetprop"

if [ "${le_audio:-1}" = "1" ]; then
  $RESETPROP persist.device_config.aconfig_flags.bluetooth.le_audio_enabled_by_default true
  $RESETPROP persist.bluetooth.leaudio.enabled true
  $RESETPROP persist.vendor.btstack.enable.lpa true
  $RESETPROP bluetooth.profile.bap.unicast.client.enabled true
  $RESETPROP bluetooth.profile.bap.broadcast.assist.enabled true
  $RESETPROP bluetooth.profile.bap.broadcast.source.enabled true
  $RESETPROP bluetooth.profile.csip.set_coordinator.enabled true
else
  $RESETPROP persist.device_config.aconfig_flags.bluetooth.le_audio_enabled_by_default false
  $RESETPROP persist.bluetooth.leaudio.enabled false
fi

MAX_CONN="${max_a2dp:-5}"
$RESETPROP persist.bluetooth.maxconnectedaudiodevices "$MAX_CONN"
$RESETPROP persist.vendor.bt.max_a2dp_conn "$MAX_CONN"
$RESETPROP bluetooth.core.le.max_number_of_concurrent_connections 16

[ "${sbc_hd:-1}" = "1" ] && $RESETPROP persist.bluetooth.sbc_hd_enabled 1 || $RESETPROP persist.bluetooth.sbc_hd_enabled 0

if [ "${swb_mic:-1}" = "1" ]; then
  $RESETPROP bluetooth.hfp.swb.supported true
  $RESETPROP persist.bluetooth.enable_swb true
else
  $RESETPROP bluetooth.hfp.swb.supported false
  $RESETPROP persist.bluetooth.enable_swb false
fi

[ "${bypass_vol:-1}" = "1" ] && $RESETPROP audio.safemedia.bypass true || $RESETPROP audio.safemedia.bypass false
