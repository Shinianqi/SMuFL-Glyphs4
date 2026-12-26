#!/bin/bash
# Shared, unprivileged installer. Move previous versions outside Glyphs' search
# path. Restore changes in reverse order on failure, including across versions.
set -eo pipefail
action="${1:?}"
component="${2:?}"
files="${3:?}"
die() { echo "$*" >&2; exit 1; }
[[ "$action" == install || "$action" == uninstall ]] || die "Unknown action"
[[ $EUID != 0 && "$HOME" == /* && "$HOME" != / && -d "$HOME" ]] || die "Run as a logged-in user"

support="$HOME/Library/Application Support"
backups="$support/SMuFL for Glyphs/Backups"
legacy="Info/Groups-SMuFL_Basics.plist"
apps=("Glyphs 4")
case "$component" in
  glyphs)
    [[ ! -d "$support/Glyphs 3" ]] || apps+=("Glyphs 3")
    paths=(Info/GlyphData-SMuFL.xml Info/Groups-SMuFL.plist Filters/CustomFilterSMuFL.plist
           "SMuFL Licenses/LICENSE" "SMuFL Licenses/NOTICE" "SMuFL Licenses/LICENSE-OFL-1.1.txt" "$legacy")
    # Expand only the shipped icon list, never the user's Icons directory.
    for icon in "$files"/Info/Icons/*Template.svg; do
      [[ -f "$icon" ]] || die "Missing packaged icons"
      paths+=("Info/Icons/${icon##*/}")
    done
    ;;
  metadata) paths=("Plugins/SMuFL Metadata.glyphsPlugin") ;;
  *) die "Unknown component" ;;
esac

reject_links() {
  local path="$1"
  while [[ "$path" != "$HOME" ]]; do
    [[ ! -L "$path" ]] || die "Refusing to follow symbolic link: $path"
    path="${path%/*}"
  done
}

reject_links "$backups"
mkdir -p "$backups"
backup="$(mktemp -d "$backups/$(date +%Y%m%d-%H%M%S)-XXXXXXXX")"
stage="$backup/.stage"
changes=()
finish() {
  local status=$? i rel
  set +e
  if (( status )); then
    echo "Installation failed. Restoring previous files from $backup" >&2
    for ((i=${#changes[@]}-1; i>=0; i--)); do
      rel="${changes[i]}"
      if [[ -e "$support/$rel" ]]; then
        mv "$support/$rel" "$stage/$rel" || continue
      fi
      if [[ -e "$backup/$rel" ]]; then
        mv "$backup/$rel" "$support/$rel"
      fi
    done
  fi
  rm -rf "$stage"
  rmdir "$backup" 2>/dev/null || echo "Backups: $backup"
  exit "$status"
}
trap finish EXIT

for app in "${apps[@]}"; do
  reject_links "$support/$app"
  if [[ "$action" == install && -d "$support/$app" && ! -w "$support/$app" ]]; then
    die "Permission denied: $support/$app. Check this folder's Sharing & Permissions in Finder."
  fi
  for path in "${paths[@]}"; do
    rel="$app/$path"
    dest="$support/$rel"
    src="$files/$path"
    reject_links "$dest"
    if [[ -e "$dest" ]]; then
      if [[ "$component" == metadata ]]; then
        id="$(/usr/libexec/PlistBuddy -c 'Print :CFBundleIdentifier' "$dest/Contents/Info.plist" 2>/dev/null || true)"
        [[ "$id" == com.smuflglyphs4.metadata ]] || die "Unexpected plugin: $dest"
      else
        [[ -f "$dest" ]] || die "Expected a regular file: $dest"
        if [[ "$action" == install && "$path" != "$legacy" ]] && cmp -s "$src" "$dest"; then
          continue
        fi
        if [[ "$action" == uninstall && "$path" == Info/Icons/* ]] && ! cmp -s "$src" "$dest"; then
          echo "Keeping a different icon: $dest"
          continue
        fi
      fi
    elif [[ "$action" == uninstall || "$path" == "$legacy" ]]; then
      continue
    fi

    if [[ "$action" == install && "$path" != "$legacy" ]]; then
      mkdir -p "$stage/${rel%/*}" "${dest%/*}"
      cp -R "$src" "$stage/$rel"
    fi
    if [[ -e "$dest" ]]; then
      mkdir -p "$backup/${rel%/*}"
      mv "$dest" "$backup/$rel"
    fi
    changes+=("$rel")
    if [[ "$action" == install && "$path" != "$legacy" ]]; then
      mv "$stage/$rel" "$dest"
    fi
  done
done
