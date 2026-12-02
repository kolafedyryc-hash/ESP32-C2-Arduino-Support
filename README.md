# ESP32-C2 Arduino Support (26 MHz)

Unofficial community build notes for ESP32-C2 / ESP8684H with a 26 MHz crystal. This project is not affiliated with or endorsed by Espressif.

Espressif supports ESP32-C2 through Arduino as an ESP-IDF component or by rebuilding static libraries; the regular board-manager installation does not include this custom SDK. See [official library builder documentation](https://docs.espressif.com/projects/arduino-esp32/en/latest/lib_builder.html).

## Tested configuration

| Item | Configuration |
| --- | --- |
| Chip | ESP8684H, revision 1.0 |
| Arduino-ESP32 core | 3.3.12 |
| ESP-IDF | 5.5.5 |
| Compiler | GCC 14.2.0 |
| Crystal | 26 MHz |
| CPU | 120 MHz |
| Embedded flash | 4 MB |
| Bootloader | QIO 60 MHz |
| BLE stack | NimBLE |
| Host | Windows 10 LTSC 2019 (1809) |
| Build host | Linux AArch64 |

Confirmed on the target board: compilation, upload, UART output, Wi-Fi scanning and BLE scanning. Compatibility with other chip revisions, 40 MHz boards and other core versions is not established. The installer has not been independently tested on a clean Windows installation.

## Getting started (manual build option)

For the ready-built Rev5 SDK and Windows installer, see the [current release](https://github.com/kolafedyryc-hash/esp32-c2-arduino-iot-edition/releases/tag/v1.0.5-rev5).

1. Install **esp32 by Espressif Systems 3.3.12** using Arduino IDE's Boards Manager.
2. Build the matching static SDK using the upstream library builder and the configuration described in [BUILD.md](BUILD.md).
3. Follow the Windows integration instructions in that document. Back up the original board configuration and flash before making changes.
4. Select ESP32C2 Dev Module, 4 MB flash, QIO, 60 MHz, Default 4MB partition and 115200 upload speed.
5. Open [examples/HardwareCheck/HardwareCheck.ino](examples/HardwareCheck/HardwareCheck.ino), upload and open Serial Monitor at 115200 baud.

## Download status

**[Current Rev5 SDK and Windows installer](https://github.com/kolafedyryc-hash/esp32-c2-arduino-iot-edition/releases/tag/v1.0.5-rev5)**

The v1.0.3 installer-only pre-release requires a locally built SDK; it is not a standalone board support package. See [IOT_BUILD.md](IOT_BUILD.md) for build and installation instructions. The newer Rev5 binary SDK is published in the separate IoT Edition repository; licensing review remains incomplete.

Upstream projects:
- [Arduino-ESP32](https://github.com/espressif/arduino-esp32)
- [ESP-IDF](https://github.com/espressif/esp-idf)
- [ESP32 Arduino Library Builder](https://github.com/espressif/esp32-arduino-lib-builder)

Upstream and third-party components retain their respective licenses. No new license is asserted over those components.

## Русский

Неофициальная поддержка ESP32-C2 (ESP8684H) для Arduino-ESP32 3.3.12. Проверена плата с кварцем 26 МГц, Flash 4 МБ и ревизией 1.0. Работают компиляция, загрузка, UART, сканирование Wi-Fi и BLE.

**Готовый ESP32-C2 Arduino IoT Edition v1.0.5 Rev5:** [скачать релиз с SDK и установщиком](https://github.com/kolafedyryc-hash/esp32-c2-arduino-iot-edition/releases/tag/v1.0.5-rev5). Архив `rev5-final.zip` содержит подготовленный SDK с бинарными библиотеками и установщик для Windows 10; самостоятельно собирать SDK для этого выпуска не требуется. Проверенная конфигурация: ESP32-C2 / ESP8684H rev. 1.0, кварц 26 МГц, Arduino-ESP32 3.3.12, NimBLE. Инструкции по самостоятельной сборке предыдущего варианта остаются в [BUILD.md](BUILD.md).

## Historical IoT Edition v1.0.3

The cleaned Helix-free SDK passed compilation and upload on the owner's ESP8684H board. See [IoT build and installer-only instructions](IOT_BUILD.md) and [release audit](IOT_RELEASE_AUDIT.md). See [Releases](https://github.com/kolafedyryc-hash/ESP32-C2-Arduino-Support/releases) for the installer-only pre-release; it requires a locally built SDK. For the newer binary SDK, see [Rev5](https://github.com/kolafedyryc-hash/esp32-c2-arduino-iot-edition/releases/tag/v1.0.5-rev5).
