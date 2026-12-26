#!/bin/bash
# Development installer for the classification tables. End users can use the
# matching packages or follow the instructions in manual/SMuFL Glyphs/.
set -euo pipefail
dir="$(cd "$(dirname "$0")" && pwd)"
case "${1:-}" in
  '') action=install ;;
  --uninstall) action=uninstall ;;
  *) echo "usage: $0 [--uninstall]" >&2; exit 2 ;;
esac

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
/bin/bash "$dir/prepare-glyphs.sh" "$work" "$action"
/bin/bash "$dir/apply.sh" "$action" glyphs "$work"
echo "Done. Quit Glyphs completely (Cmd-Q) and reopen it."
