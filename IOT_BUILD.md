# ESP32-C2 IoT Edition v1.0.3

Historical build instructions for v1.0.3. For the newer ready-built SDK and installer, see [v1.0.5 Rev5](https://github.com/kolafedyryc-hash/esp32-c2-arduino-iot-edition/releases/tag/v1.0.5-rev5). The instructions below apply to v1.0.3, not Rev5.

This source/build recipe targets ESP8684H rev 1.0, 26 MHz crystal, 4 MB flash, Arduino-ESP32 3.3.12 and ESP-IDF 5.5.5. See [BUILD.md](BUILD.md) for the pinned checkout and configuration. The owner successfully compiled and uploaded JKBMS Classic using the private cleaned v1.0.3 SDK. The installer is not a self-contained SDK.

## Build your own SDK

Follow BUILD.md on a dedicated local checkout. Before building, remove the three-line dependency block named chmorgan/esp-libhelix-mp3 from components/arduino/idf_component.yml (version 1.0.3, require: public). This removes optional Helix MP3 decoding; it is not a general-purpose full-feature SDK.

Activate the pinned IDF environment and build with:
```sh
export IDF_PY_BUILD_JOBS=1
export CMAKE_BUILD_PARALLEL_LEVEL=1
set -o pipefail
bash ./build.sh -s -f -t esp32c2 -b idf-libs qio 60m
bash ./build.sh -s -t esp32c2 -b copy-bootloader qio 60m
sdk=out/tools/esp32-arduino-libs/esp32c2
cp build/specs/nano.specs "$sdk/flags/"
test -s "$sdk/bin/bootloader_qio_60m.elf"
test -s "$sdk/flags/nano.specs"
if grep -qi helix "$sdk/dependencies.lock"; then
  echo "Unexpected Helix dependency"; exit 1
fi
tar -czf "$HOME/ESP32-C2_Arduino-3.3.12_IoT_26MHz.tar.gz" -C out/tools/esp32-arduino-libs esp32c2
```
Check sdkconfig for 26 MHz, revision 1.0 minimum and NimBLE. Do not overwrite a working SDK without a backup. Build inputs and their licenses come from upstream; do not redistribute local build artifacts without reviewing their applicable terms.

## Windows installer-only distribution

The installer-only archive contains Start.cmd, Installer.ps1 and README.txt, not binary libraries, nano.specs or a bootloader. Select your own compatible SDK archive in the installer GUI after installing Arduino-ESP32 3.3.12 and closing Arduino IDE. Retain your backups. The scripts were used successfully with the owner's private test bundle; installer-only packaging has not been independently executed on a fresh Windows host.

Suggested asset: ESP32-C2_Arduino_IoT_v1.0.3_Installer_ONLY.zip
SHA-256: a3a166b2c61f58890b2edb3951402e6d05eb3f9ae43b1f488ac06b10b8ecd701

No public SDK binary is included in this repository. See [IOT_RELEASE_AUDIT.md](IOT_RELEASE_AUDIT.md). The exact ESP32-C2 Bluetooth binary submodule revision 6a5c0b8bfca1a2e984e89431b8ebf9b521dad5ea is recorded in the local license evidence; its collected NOTICE identifies NimBLE and Espressif modifications, but is not itself an explicit binary redistribution grant. Exact terms for that revision and provenance of nano.specs remain to be confirmed. This is not legal clearance.
