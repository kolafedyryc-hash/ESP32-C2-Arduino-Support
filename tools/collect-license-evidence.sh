#!/usr/bin/env bash
set -euo pipefail
# Run from the original esp32-arduino-lib-builder checkout.
root=$(pwd -P)
if [[ ! -d "$root/esp-idf" || ! -d "$root/components/arduino" || ! -f "$root/build.sh" ]]; then
  echo 'Run from the original library-builder checkout.' >&2; exit 1
fi
umask 077
stage=$(mktemp -d)
trap 'rm -rf -- "$stage"' EXIT
mkdir -p "$stage/notices"
{
  for part in . esp-idf components/arduino; do
    printf '\n[%s]\n' "$part"
    git -C "$root/$part" rev-parse HEAD
    git -C "$root/$part" submodule status --recursive || true
  done
} > "$stage/source-commits.txt"
cd "$root"
find . -type d \( -name .git -o -name out \) -prune -o -type f \( -iname 'license*' -o -iname 'copying*' -o -iname 'notice*' -o -iname 'copyright*' -o -iname 'rpsl*' -o -iname 'rcsl*' \) -print0 |
  while IFS= read -r -d '' f; do
    cp --parents -- "$f" "$stage/notices/"
  done
sdk=out/tools/esp32-arduino-libs/esp32c2
if [[ -f "$sdk/dependencies.lock" ]]; then cp "$sdk/dependencies.lock" "$stage/"; fi
if [[ -d "$sdk/lib" ]]; then find "$sdk/lib" -maxdepth 1 -type f -printf '%f\n' | sort > "$stage/library-names.txt"; fi
output=$(mktemp "$HOME/ESP32-C2-license-evidence-XXXXXXXX.tar.gz")
tar -czf "$output" -C "$stage" .
printf '\nArchive: %s\n' "$output"
printf 'Review the archive privately before sharing. This is evidence, not license clearance.\n'
