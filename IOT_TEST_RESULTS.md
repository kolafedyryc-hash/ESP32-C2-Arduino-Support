# ESP32-C2 Arduino IoT Edition — v1.0.2 TEST

## Hardware validation, 28–29 November 2026

User-reported results from a real ESP8684H rev 1.0 board with a 26 MHz crystal and 4 MB embedded flash, Arduino-ESP32 3.3.12, ESP-IDF 5.5.5, Windows 10 LTSC 2019.

- SDK rebuilt without the chmorgan/esp-libhelix-mp3 dependency.
- No Helix entries found by filename or in dependencies.lock after rebuilding.
- JKBMS Classic web-panel sketch compiled successfully.
- Sketch size: 890,888 bytes of 1,310,720 bytes available.
- Global variables: 33,952 bytes. Arduino's reported RAM ceiling is not the actual runtime free heap of ESP32-C2.
- esptool wrote 891,008 bytes (549,521 compressed) at 0x00010000 in 50.9 seconds; hash verification succeeded.
- User confirmed the web panel works after flashing, indicating successful Wi-Fi and HTTP operation.

## Remaining validation

BLE on the new SDK, concurrent Wi-Fi/BLE activity, reconnect behavior, runtime heap and extended stability are not yet separately verified. The original SDK had previously passed Wi-Fi and BLE scanning tests. Clean-machine installer validation and redistribution/license review remain outstanding. No SDK binaries are published by this commit.
