# IoT SDK release audit

The tested SDK was rebuilt without Helix MP3. Its dependency lock now lists five managed components plus ESP-IDF 5.5.5. The original v1.0.2 test archive remains unchanged.

## Candidate v1.0.3 (private hardware test)

- 95 archives under lib/, plus qio_qspi/libspi_flash.a and two precompiled archives under ld/.
- LLVM objcopy --strip-debug was applied to copies of the 95 main archives, the QIO SPI flash archive and the bootloader ELF. The two ld/ radio archives were left unchanged.
- Compared 1,342 ELF objects: allocated section names, attributes, sizes, alignments and contents matched before and after processing. This is not a substitute for a link and hardware test.
- Removed machine-specific paths from generated linker flags and linker-script comment. PlatformIO script now resolves nano.specs relative to the SDK (PlatformIO itself not tested).
- The original local build-home path was no longer found in the candidate SDK by byte search. An unrelated illustrative path in an upstream header was retained.
- The Windows installer resolves the relative specs placeholder to the installed absolute path.
- Candidate ZIP integrity checked; clean candidate not yet compiled or flashed.
- Clean candidate SDK SHA-256: 3509e4c4d0ab86260f4e1084a47d78400ef6cc5b2964b321ca13cf91223efb8a

## Redistribution evidence

61 collected license/copyright/notice files (excluding Helix files) accompany the private test kit. The collected documents cover ESP-IDF, Arduino-ESP32, managed dependencies and many third-party components. See the exact version [ESP-IDF copyright documentation](https://docs.espressif.com/projects/esp-idf/en/v5.5.5/esp32c2/COPYRIGHT.html) and [Arduino license](https://github.com/espressif/arduino-esp32/blob/3.3.12/LICENSE.md). Upstream PHY and coexistence binary repositories publish Apache-2.0 terms.

Remaining: verify the ESP32-C2 Bluetooth controller terms at the pinned revision, all embedded source notices (e.g. FatFS and allocator), the origin/terms of nano.specs and any LGPL corresponding-source obligations for modified Arduino manifests and distributed objects. Preserve relevant notices and provide exact source and build changes where required. A blanket license claim is not justified by the collected files alone.

The public repository continues to contain documentation and examples only. No binary release has been published. This is an engineering review, not a legal opinion.

## Hardware validation update — 29 November 2026

The board owner reports that the v1.0.3 CLEAN TEST installation, compilation and firmware upload succeeded after rollback of the previous installer state. This confirms the cleaned SDK can build and flash the JKBMS Classic application on the tested ESP8684H rev 1.0 configuration. Separate BLE/coexistence tests and detailed runtime logs for this candidate are not recorded. Redistribution review remains open; no binary release has been published.
