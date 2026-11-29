#!/system/bin/sh
MODDIR=${0%/*}
echo "Применение настроек Samsung Bluetooth Ultimate..."
sh "$MODDIR/apply_props.sh"
echo "Перезапуск службы Bluetooth..."
svc bluetooth disable
sleep 2
svc bluetooth enable
echo "Готово! Для настроек откройте WebUI X."
