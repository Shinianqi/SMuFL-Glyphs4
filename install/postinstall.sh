#!/bin/bash
# Installer runs as root. Only read package resources here. The logged-in
# user extracts the stream and owns all files created under Application Support.
set -euo pipefail
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
cd "$(dirname "$0")"
read -r action component < mode
user="$(/usr/bin/stat -f%Su /dev/console)"
case "$user" in
  ''|root|loginwindow|_*) echo "Log in to install SMuFL for Glyphs." >&2; exit 1 ;;
esac

# Installer's private scripts directory may not be accessible to that user.
/usr/bin/tar -cf - apply.sh files | /usr/bin/sudo -n -H -u "$user" -- /bin/bash -c '
  set -euo pipefail
  cd /
  work="$(/usr/bin/mktemp -d /private/tmp/smufl.XXXXXXXX)"
  cleanup() { /bin/rm -rf "$work"; }
  trap cleanup EXIT
  /usr/bin/tar -xf - -C "$work"
  /bin/bash "$work/apply.sh" "$1" "$2" "$work/files"
' bash "$action" "$component"
