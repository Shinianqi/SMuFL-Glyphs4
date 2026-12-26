#!/bin/bash
# Build release/pkg/*.pkg and release/manual/*.
#
#   ./install/build-release.sh
#
# Requires macOS pkgbuild/productbuild and the generated data.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/plugin/build.sh"
start_build release/pkg/SMuFL-{Glyphs,Metadata}{,-Uninstall}.pkg \
            "release/manual/SMuFL Glyphs" "release/manual/SMuFL Metadata"
PKG="$stage/release/pkg"
MAN="$stage/release/manual"

DATA_ID="com.shinianqi.smuflglyphs"
PLUGIN_ID="com.shinianqi.smuflmetadata"

if [ ! -f "$ROOT/data/generated/Groups-SMuFL.plist" ]; then
  echo "missing generated data - run: python3 tools/build_all.py" >&2
  exit 1
fi

mkdir -p "$PKG" "$MAN/SMuFL Glyphs" "$MAN/SMuFL Metadata"

# ---------------------------------------------------------------- manual data
bash "$ROOT/install/prepare-glyphs.sh" "$MAN/SMuFL Glyphs"
cp "$ROOT/install/templates/manual-glyphs/"README*.md "$MAN/SMuFL Glyphs/"

# -------------------------------------------------------------- manual plugin
build_plugin
cp -R "$stage/$BUNDLE" "$MAN/SMuFL Metadata/"
cp "$ROOT/plugin/smufl-config.example.json" "$MAN/SMuFL Metadata/"
cp "$ROOT/plugin/install_pyobjc.command" "$MAN/SMuFL Metadata/"
cp "$ROOT/install/templates/manual-metadata/"README*.md "$MAN/SMuFL Metadata/"

# Both actions ship the worker as an Installer resource. macOS handles cleanup,
# and only the console user touches Application Support (see postinstall.sh).
build_component() {
  local kind="$1" id="$2" label="$3" action scripts package_id
  for action in install uninstall; do
    scripts="$WORK/$kind-$action"
    mkdir -p "$scripts/files"
    cp "$ROOT/install/postinstall.sh" "$scripts/postinstall"
    chmod +x "$scripts/postinstall"
    cp "$ROOT/install/apply.sh" "$scripts/"
    echo "$action $kind" > "$scripts/mode"
    if [[ "$kind" == glyphs ]]; then
      bash "$ROOT/install/prepare-glyphs.sh" "$scripts/files" "$action"
    elif [[ "$action" == install ]]; then
      mkdir "$scripts/files/Plugins"
      cp -R "$MAN/SMuFL Metadata/SMuFL Metadata.glyphsPlugin" "$scripts/files/Plugins/"
    else
      cp "$ROOT/LICENSE" "$ROOT/NOTICE" "$scripts/files/"
    fi
    package_id="$id"
    if [[ "$action" == uninstall ]]; then package_id="$id.uninstall"; fi
    pkgbuild --nopayload --identifier "$package_id" --version "$VERSION" \
             --scripts "$scripts" "$WORK/$kind-$action.pkg" >/dev/null
  done
  productbuild --package "$WORK/$kind-install.pkg" "$PKG/$label.pkg" >/dev/null

  mkdir "$WORK/$kind-res"
  cat > "$WORK/$kind-res/conclusion.html" <<'HTML'
<html><head><meta charset="utf-8"></head><body>
<h2>卸载完成</h2>
<p>请完全退出 Glyphs（⌘Q）后重新打开。</p>
<p>移出的文件保存在 ~/Library/Application Support/SMuFL for Glyphs/Backups/。</p>
</body></html>
HTML
  cat > "$WORK/$kind.xml" <<XML
<?xml version="1.0" encoding="utf-8"?>
<installer-gui-script minSpecVersion="2">
    <title>卸载 $label</title>
    <organization>com.shinianqi</organization>
    <domains enable_localSystem="true" enable_currentUserHome="false" enable_anywhere="false"/>
    <options customize="never" require-scripts="true"/>
    <conclusion file="conclusion.html" mime-type="text/html"/>
    <choices-outline><line choice="default"/></choices-outline>
    <choice id="default" title="卸载 $label" visible="false">
        <pkg-ref id="$id.uninstall"/>
    </choice>
    <pkg-ref id="$id.uninstall" version="$VERSION">$kind-uninstall.pkg</pkg-ref>
</installer-gui-script>
XML
  productbuild --distribution "$WORK/$kind.xml" --resources "$WORK/$kind-res" \
               --package-path "$WORK" "$PKG/$label-Uninstall.pkg" >/dev/null
}

build_component glyphs "$DATA_ID" SMuFL-Glyphs
build_component metadata "$PLUGIN_ID" SMuFL-Metadata
publish_build
