# Samsung Bluetooth Ultimate (One UI 5.0 – 8.5+)

`` `Version: v1.0` • `One UI: 5.0 – 8.5+` • `Root: Magisk | KernelSU | APatch` ``
[![One UI](https://shields.io)](#)
[![Root](https://shields.io)](#)

**[EN] English** | **[RU] [Русская версия ниже](#-ru-русская-версия)**

---

## [EN] English

A universal Magisk / KernelSU / APatch module for rooted **Samsung Galaxy** devices (Knox `0x1`). It automatically patches the native Bluetooth library on the fly during installation, unlocks hidden audio features, and includes a built-in **WebUI X** control panel (with automatic EN/RU language detection).

### ✨ Features
* **On-the-Fly `libbluetooth_jni.so` Patcher (One UI 5.0 – 8.5+):** Automatically locates and patches the native Bluetooth library (inside `/apex/com.android.bt/`, `/apex/com.android.btservices/`, or `/system/lib64/`) to prevent paired devices from being wiped after reboot due to tripped Knox.
* **LE Audio & Auracast Enabler:** Unlocks the LC3 codec and Auracast broadcast/receiver profiles on Galaxy A-series and older flagship devices where Samsung disables them in software.
* **Expanded Concurrent Connections:** Adjust max simultaneous audio devices (A2DP) from **2 to 5** and lift background BLE connection limits (up to 16).
* **Audio & Call Enhancements:**
  * **SBC HD** — higher bitrate for older headsets and car head units.
  * **Super Wideband (SWB)** — clearer voice quality over Bluetooth microphones during calls.
  * **Bypass Safe Volume Limit** — disables the forced 50% volume drop after reboot.
* **Smart Background Services:**
  * Preserves Bluetooth ON/OFF state across reboots.
  * Remembers individual media volume levels per headset MAC address.
* **Bilingual WebUI X Dashboard:** Dark One UI-styled settings panel with real-time device/patch status badges and an instant `RU / EN` language switcher.

### 📲 Installation & Usage
1. Download `Samsung_Bluetooth_Ultimate_v1.0.zip` from the **Releases** page.
2. Flash the ZIP in **Magisk**, **KernelSU**, or **APatch** and reboot your device.
3. Open **WebUI X** (tap the WebUI icon on the module card in KernelSU/APatch, or use **KsuWebUI** / **MMRL** in Magisk) to customize your settings.

---

## [RU] Русская версия

Универсальный модуль для **Magisk / KernelSU / APatch** для смартфонов **Samsung Galaxy** с разблокированным загрузчиком (Knox `0x1`). Автоматически патчит системную библиотеку Bluetooth «на лету» во время установки, разблокирует скрытые аудиофункции и добавляет графическое меню настроек **WebUI X** (с автоопределением русского и английского языков).

### ✨ Возможности
* **Автоматический патчер `libbluetooth_jni.so` (One UI 5.0 – 8.5+):** сам находит родную библиотеку Bluetooth (в `/apex/com.android.bt/`, `/apex/com.android.btservices/` или `/system/lib64/`) и пропатчивает её прямо на устройстве, исправляя сброс сопряжённых устройств после перезагрузки.
* **Поддержка LE Audio и Auracast:** включает кодек LC3 и функции вещания/приёма звука Auracast на моделях Galaxy A-серии и старших флагманах, где Samsung отключает их программно.
* **Расширение лимита подключений:** позволяет регулировать максимальное количество одновременных аудиоустройств (A2DP) от **2 до 5** и снимает ограничения на фоновые BLE-соединения (до 16).
* **Улучшение звука и звонков:**
  * **SBC HD** — повышенный битрейт для старых наушников и автомобильных магнитол.
  * **Super Wideband (SWB)** — улучшенная передача голоса через микрофон гарнитуры при звонках.
  * **Снятие лимита громкости** — отключает принудительный сброс громкости до 50% после перезагрузки.
* **Умные фоновые службы:**
  * Сохраняет статус Bluetooth (Вкл/Выкл) до перезагрузки, чтобы система не включала его самовольно.
  * Запоминает индивидуальный уровень громкости для каждых наушников по MAC-адресу.
* **Двуязычный интерфейс WebUI X:** тёмное меню в стиле One UI с индикатором статуса патча и кнопкой мгновенного переключения языка `RU / EN`.

### 📲 Установка и настройка
1. Скачайте актуальный архив `Samsung_Bluetooth_Ultimate_v1.0.zip` из раздела **Releases**.
2. Установите модуль через **Magisk**, **KernelSU** или **APatch** и перезагрузите смартфон.
3. Откройте панель настроек **WebUI X** (нажмите на значок WebUI на карточке модуля в KernelSU/APatch или откройте через **KsuWebUI** / **MMRL** в Magisk).

---

### ⚠️ Compatibility / Совместимость
* Tested on **Samsung Galaxy A35 (SM-A356E)** and compatible with all Samsung Galaxy devices running **One UI 5.0 – 8.5+** (Android 13–16+).
* If a compatible signature is not found on the device, the installer safely aborts without modifying any system files.

---
**Author:** [ZVKLVDNXY](https://github.com)

---

### 🔍 Supported Use Cases & Keywords / Поисковые запросы и решаемые проблемы

* **Samsung Bluetooth Library Patcher alternative** — automatic on-the-fly hex patching for **One UI 5.0, 5.1, 6.0, 6.1, 7.0, 8.0, 8.5+** (Android 13, 14, 15, 16+).
* **Fix Samsung Galaxy Bluetooth pairing lost after reboot** — resolves `libbluetooth_jni.so` keystore reset issue caused by unlocked bootloader / tripped Knox (`0x1`).
* **Enable LE Audio, LC3 codec & Auracast** on rooted Samsung Galaxy devices (**Galaxy A35, A55, A36, A56, A54, A34, S21, S22, S23, S24, S25**, Tab S series, Z Fold / Z Flip).
* **Патч Bluetooth Samsung (фикс сброса сопряжений после перезагрузки)** — автоматический патчер библиотеки `libbluetooth_jni.so` для Magisk, KernelSU и APatch с настройкой через WebUI X.
