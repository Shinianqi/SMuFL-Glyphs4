#!/bin/bash
# macOS smoke test. Build in a disposable checkout and run only the
# unprivileged package worker. Never run Installer or the root postinstall.
set -euo pipefail
[[ "$(uname)" == Darwin && $EUID != 0 ]] || { echo "Run as a macOS user." >&2; exit 1; }
root="$(cd "$(dirname "$0")/.." && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
export HOME="$work/Test User" TMPDIR="$work/"
support="$HOME/Library/Application Support"
g4="$support/Glyphs 4"
g3="$support/Glyphs 3"
backups="$support/SMuFL for Glyphs/Backups"
mkdir -p "$g4/Info/Icons" "$g3/Info" "$work/project"
cp -R "$root"/{LICENSE,NOTICE,VERSION,data,icons,install,plugin,templates} "$work/project/"
cd "$work/project"
./install/build-release.sh
run_worker() {
  local dir="$work/$1" scripts
  pkgutil --expand-full "release/pkg/$1.pkg" "$dir"
  for scripts in "$dir"/*.pkg/Scripts; do
    read -r action component < "$scripts/mode"
    /bin/bash "$scripts/apply.sh" "$action" "$component" "$scripts/files"
  done
}

echo custom > "$g4/Info/Groups-SMuFL.plist"
touch "$g4/Info/Icons/otherTemplate.svg" "$g4/Info/Other.legacy-123"
run_worker SMuFL-Glyphs
grep -q custom "$backups"/*/"Glyphs 4/Info/Groups-SMuFL.plist"
cmp "$g3/Info/Groups-SMuFL.plist" data/generated/Groups-SMuFL.plist
cmp "$g4/SMuFL Licenses/NOTICE" NOTICE
echo changed > "$g4/Info/Icons/staffTemplate.svg"
run_worker SMuFL-Glyphs-Uninstall
[[ ! -e "$g4/Info/Groups-SMuFL.plist" && ! -e "$g3/Info/Groups-SMuFL.plist" ]]
grep -q changed "$g4/Info/Icons/staffTemplate.svg"

run_worker SMuFL-Metadata
plugin="$g4/Plugins/SMuFL Metadata.glyphsPlugin"
[[ -x "$plugin/Contents/MacOS/plugin" && ! -e "$g3/Plugins" ]]
cmp "$plugin/Contents/Resources/LICENSE-OFL-1.1.txt" data/third-party/bravura/LICENSE-OFL-1.1.txt
run_worker SMuFL-Metadata-Uninstall
[[ ! -e "$plugin" ]]

./install/install.sh
./install/install.sh --uninstall
[[ -f "$g4/Info/Icons/otherTemplate.svg" && -f "$g4/Info/Other.legacy-123" ]]
# An unsafe path in Glyphs 3 must also roll back changes made to Glyphs 4.
echo original > "$g4/Info/Groups-SMuFL.plist"
ln -s "$work" "$g3/Info/GlyphData-SMuFL.xml"
if ./install/install.sh 2>"$work/errors"; then exit 1; fi
grep -q 'symbolic link' "$work/errors"
grep -q original "$g4/Info/Groups-SMuFL.plist"
[[ ! -e "$g4/Info/GlyphData-SMuFL.xml" ]]
echo "Installer smoke test passed."

# Keep the previous build intact even if the last release target is unsafe.
cp -R build "$work/old-build"
cp -R release "$work/old-release"
echo 9.9.9 > VERSION
bundle="build/SMuFL Metadata.glyphsPlugin"
last="release/manual/SMuFL Metadata"
mv "$last" "$work/manual"
ln -s "$work/manual" "$last"
if ./install/build-release.sh 2>"$work/errors"; then exit 1; fi
grep -q 'Refusing linked output' "$work/errors"
unlink "$last"
mv "$work/manual" "$last"

# Fail only the publication rename, leaving rollback renames available.
mkdir "$work/bin"
cat > "$work/bin/mv" <<'SH'
#!/bin/bash
if [[ "$1" == */staged/* && "$2" == */"$FAIL_TARGET" ]]; then
  echo "Simulated rename failure" >&2
  exit 1
fi
if [[ -n "${FAIL_RESTORE:-}" && "$1" == */previous/* ]]; then exit 1; fi
exec /bin/mv "$@"
SH
chmod +x "$work/bin/mv"
for target in "$bundle" "$last"; do
  script=./plugin/build.sh
  if [[ "$target" == "$last" ]]; then script=./install/build-release.sh; fi
  if PATH="$work/bin:$PATH" FAIL_TARGET="$target" "$script" 2>"$work/errors"; then exit 1; fi
  grep -q 'Simulated rename failure' "$work/errors"
  diff -r "$work/old-build" build
  diff -r "$work/old-release" release
done
# A failed rollback must leave a recoverable copy and report where it is.
if PATH="$work/bin:$PATH" FAIL_TARGET="$bundle" FAIL_RESTORE=1 ./plugin/build.sh 2>"$work/errors"; then exit 1; fi
grep -q 'Recovery files:' "$work/errors"
diff -r "$work/old-build" .smufl-build.*/previous/build
echo "Build rollback tests passed."
