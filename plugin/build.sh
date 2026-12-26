#!/bin/bash
# Build the plugin alone, or stage it alongside all release files when sourced
# by install/build-release.sh. All staged paths mirror the final project tree.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VERSION="$(cat "$ROOT/VERSION")"
BUNDLE="build/SMuFL Metadata.glyphsPlugin"

check_targets() {
  local rel path
  for rel in "${outputs[@]}"; do
    path="$ROOT/$rel"
    while [[ "$path" != "$ROOT" ]]; do
      if [[ -L "$path" ]]; then echo "Refusing linked output: $path" >&2; exit 1; fi
      if [[ -e "$path" ]]; then
        case "$path" in
          "$ROOT/release/pkg/"*.pkg) [[ -f "$path" ]] || { echo "Expected package file: $path" >&2; exit 1; } ;;
          *) [[ -d "$path" ]] || { echo "Expected directory: $path" >&2; exit 1; } ;;
        esac
      fi
      path="${path%/*}"
    done
  done
}

start_build() {
  outputs=("$BUNDLE" "$@")
  check_targets
  WORK="$(mktemp -d "$ROOT/.smufl-build.XXXXXXXX")"
  stage="$WORK/staged"
  count=0
  trap finish_build EXIT
}

publish_build() {
  local rel
  check_targets
  for rel in "${outputs[@]}"; do
    mkdir -p "$ROOT/${rel%/*}" "$WORK/previous/${rel%/*}"
    count=$((count+1))
    if [[ -e "$ROOT/$rel" ]]; then mv "$ROOT/$rel" "$WORK/previous/$rel"; fi
    mv "$stage/$rel" "$ROOT/$rel"
  done
  printf 'built %s\n' "${outputs[@]}"
}

finish_build() {
  local status=$? i rel keep=0
  if (( status != 0 )); then
    for ((i=count-1; i>=0; i--)); do
      rel="${outputs[i]}"
      # A missing staged item has already moved into place.
      if [[ ! -e "$stage/$rel" ]]; then
        mv "$ROOT/$rel" "$stage/$rel" || { keep=1; continue; }
      fi
      if [[ -e "$WORK/previous/$rel" ]]; then
        mv "$WORK/previous/$rel" "$ROOT/$rel" || keep=1
      fi
    done
  fi
  if (( keep )); then
    echo "Could not restore all outputs. Recovery files: $WORK" >&2
  else
    rm -rf "$WORK"
  fi
  exit "$status"
}

build_plugin() {
  local out="$stage/$BUNDLE" res="$stage/$BUNDLE/Contents/Resources"
  if [[ ! -f "$ROOT/data/generated/smufl_glyphnames.json" ]]; then
    echo "missing generated data - run: python3 tools/build_all.py" >&2
    exit 1
  fi
  mkdir -p "$out"
  cp -R "$ROOT/plugin/bundle/Contents" "$out/Contents"
  cp "$ROOT/plugin/smufl_metadata_exporter.py" "$res/"
  cp "$ROOT/data/generated/smufl_glyphnames.json" "$res/"
  cp "$ROOT/plugin/smufl_optional_reference.json" "$res/"
  cp "$ROOT/plugin/smufl_sets_template.json" "$res/"
  cp "$ROOT/LICENSE" "$ROOT/NOTICE" "$ROOT/data/third-party/bravura/LICENSE-OFL-1.1.txt" "$res/"
  /usr/libexec/PlistBuddy -c "Set :CFBundleShortVersionString $VERSION" "$out/Contents/Info.plist" >/dev/null
  xattr -cr "$out" 2>/dev/null || true
  find "$out" -name '._*' -delete
}

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  start_build
  build_plugin
  publish_build
fi
