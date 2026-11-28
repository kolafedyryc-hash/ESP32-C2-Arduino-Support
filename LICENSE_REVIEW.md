# Preliminary license review

The local license-evidence archive was inspected. It contains 89 candidate license, copyright and notice files plus a library inventory (96 static archives), dependency lock and source revision record. The dependency lock is byte-identical to the lock in the original local SDK.

## Source revisions

- Library builder: 5a3e8902334ef9d028194901ba863d704fdeafb4
- ESP-IDF: b774170ff46c393eeb5e495ea37936038d3f4f4f
- Arduino-ESP32: 94afccf35fb1e401facddbcf9e13bcf7c76a31d8

## Observed license documents

| Component | Observed license |
| --- | --- |
| ESP-IDF | Apache-2.0 |
| Arduino-ESP32 | LGPL-2.1 text |
| ESP Wi-Fi, PHY, coexistence | Apache-2.0 |
| NimBLE | Apache-2.0 and NOTICE |
| FreeRTOS | MIT |
| LittleFS wrapper and upstream | MIT and BSD-3-Clause |
| libsodium | ISC (additional individual source notices may apply) |
| lwIP | BSD |
| esp-modbus, esp_modem, mdns | Apache-2.0 |
| Helix MP3 wrapper | Apache-2.0 |
| Bundled Helix MP3 decoder | RealNetworks RPSL 1.0 / RCSL |

This is an inventory of documents, not a definitive component-level license conclusion. In particular, the Helix decoder is not covered solely by the wrapper's Apache license. Its RPSL includes source availability, notice and object-code distribution conditions. The original archive includes the compiled Helix library and headers.

## Next steps

Investigate a separate IoT-oriented build without Helix MP3; do not delete the library from an existing SDK because generated linker flags and dependency metadata may still require it. Preserve the original tested SDK. Inspect the pinned manifests and CMake references before changing dependencies.

Alternatively, keep this repository as source/build instructions plus an installer that uses the user's locally built SDK, without hosting third-party SDK binaries. This avoids distributing the SDK itself.

A binary release remains blocked pending a component-to-file license mapping (including radio libraries, toolchain runtime and generated bootloader), source/notice obligations, removal of host-specific paths and clean-host tests. The raw evidence archive is not published.
