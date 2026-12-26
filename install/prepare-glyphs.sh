#!/bin/bash
# Build the same file list for the manual bundle, the packages and install.sh.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
dest="${1:?missing staging directory}"
mkdir -p "$dest/Info/Icons" "$dest/SMuFL Licenses"
cp "$root"/icons/*Template.svg "$dest/Info/Icons/"
cp "$root/LICENSE" "$root/NOTICE" "$root/data/third-party/bravura/LICENSE-OFL-1.1.txt" "$dest/SMuFL Licenses/"
if [[ "${2:-}" != uninstall ]]; then
  mkdir -p "$dest/Filters"
  cp "$root/data/generated/GlyphData-SMuFL.xml" "$root/data/generated/Groups-SMuFL.plist" "$dest/Info/"
  cp "$root/templates/CustomFilterSMuFL.plist" "$dest/Filters/"
fi
