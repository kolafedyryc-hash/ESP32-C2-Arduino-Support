# Release checklist

The current repository is documentation and examples only. Do not upload the original full SDK archive as a public release yet.

## Reviewed local archive

- ESP32-C2 / ESP8684H rev 1.0, 26 MHz, Arduino-ESP32 3.3.12, IDF 5.5.5
- 4 MB flash, QIO 60 MHz, NimBLE
- 96 entries in the SDK lib directory
- ZIP integrity checked
- Host-specific build paths remain in text flags, generated scripts and binary libraries / ELF metadata.
- Third-party license texts and notices are not bundled.
- Installer v1.0.1 fixes matching of specs arguments quoted as a whole. The regex was checked against the actual ld_flags file and representative inputs; the corrected Windows installer has not yet been executed on a clean host.

## Dependency provenance

See [SDK_DEPENDENCIES.md](SDK_DEPENDENCIES.md) for exact registry versions recorded in the local SDK dependencies.lock.

Relevant upstream license references:
- https://github.com/espressif/arduino-esp32/blob/3.3.12/LICENSE.md
- https://github.com/espressif/esp-idf/blob/b774170ff4/LICENSE
- https://docs.espressif.com/projects/esp-idf/en/stable/esp32c2/COPYRIGHT.html
- https://github.com/espressif/esp32-wifi-lib
- https://github.com/espressif/esp-coex-lib

These references are not a complete distribution notice and are not clearance for all bundled files. The Helix decoder and all transitive dependencies need their own license review, not merely the wrapper component's license.

## Before publishing a binary release

- [ ] Collect original license and notice files from the exact build sources, registry components and toolchain inputs.
- [ ] Check corresponding-source and other redistribution obligations component by component.
- [ ] Rebuild with neutral build paths or supported compiler prefix mapping; inspect resulting archives, ELF and generated text for host-specific paths. Do not blindly replace bytes inside compiled files.
- [ ] Verify the SDK and installer on a fresh Windows Arduino-ESP32 3.3.12 installation.
- [ ] Test compile/upload, UART, Wi-Fi STA, BLE and WebServer.
- [ ] Publish SHA-256 and compatibility notes for the final tested archive.
- [ ] Only then create the public binary release.

Use [tools/collect-license-evidence.sh](tools/collect-license-evidence.sh) on the original Linux build host to collect candidate license files for review. Review the resulting archive privately before sharing it.
