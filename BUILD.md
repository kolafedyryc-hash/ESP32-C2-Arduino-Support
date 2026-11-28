# Build notes

These notes record the configuration used for the working ESP8684H rev 1.0 board. They are not a fully automated or independently reproduced build.

## Sources

- esp32-arduino-lib-builder: branch release/v5.5, commit 5a3e890
- ESP-IDF: commit b774170ff4 (v5.5.5)
- Arduino-ESP32: tag 3.3.12
- RISC-V GCC: 14.2.0, esp-14.2.0_20260121

Follow upstream prerequisites and checkout instructions. Initialize submodules and install the ESP-IDF toolchain for esp32c2. On an AArch64 build host, the builder's host detection required mapping aarch64/arm64 to linux-arm64 in tools/config.sh.

## Configuration

In configs/defconfig.esp32c2 select:
```ini
CONFIG_XTAL_FREQ_26=y
CONFIG_XTAL_FREQ=26
CONFIG_ESP32C2_REV_MIN_1=y
CONFIG_BT_NIMBLE_ENABLED=y
```
Remove CONFIG_ESP32C2_REV2_DEVELOPMENT=y and conflicting crystal or revision choices. Confirm the generated sdkconfig before use.

With the pinned ESP-IDF environment activated and Arduino component present, run from the builder root:
```sh
export IDF_PY_BUILD_JOBS=1
export CMAKE_BUILD_PARALLEL_LEVEL=1
bash ./build.sh -s -t esp32c2 -b idf-libs qio 60m
bash ./build.sh -s -t esp32c2 -b copy-bootloader qio 60m
```

The working SDK was generated in out/tools/esp32-arduino-libs/esp32c2. The original nano.specs was obtained from build/specs/nano.specs and copied to the SDK flags directory. Confirm that bin/bootloader_qio_60m.elf is present.

## Windows integration

Install esp32 by Espressif Systems 3.3.12 using Boards Manager. Close Arduino IDE and back up boards.txt and platform.local.txt (if present). The standard core folder is:

```
%LOCALAPPDATA%\Arduino15\packages\esp32\hardware\esp32\3.3.12
```

Copy your locally built esp32c2 SDK into tools\esp32c2-custom\esp32c2 under that folder. In platform.local.txt add runtime.tools.esp32c2-libs.path pointing to the actual absolute SDK directory (Windows backslashes, not a literal environment variable). Preserve other existing properties.

Comment out esp32c2.hide=true in boards.txt. In the SDK flags/ld_flags replace the original absolute nano.specs path with the path to your copied nano.specs, using forward slashes and preserving the existing argument quoting. Check other flags for invalid host-specific paths.

Restart Arduino IDE. Select ESP32C2 Dev Module, Flash Size 4MB, Flash Mode QIO, Flash Frequency 60MHz, Default 4MB partition and Upload Speed 115200. Back up flash before uploading. The generated bootloader is only intended for this configuration.

## Distribution

This documentation does not grant redistribution rights for upstream binary libraries. Review all applicable upstream and component licenses, notices, and build-path metadata before distributing an SDK. Use the source repositories and their corresponding license files as authoritative sources. 
