#!/usr/bin/env bash
set -euo pipefail

prefix="${PREFIX:-$HOME/.local}"
bin_dir="$prefix/bin"
target="$bin_dir/wvesta"
source_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p "$bin_dir"
cp "$source_dir/bin/wvesta" "$target"
chmod 755 "$target"

echo "Installed: $target"
case ":$PATH:" in
  *":$bin_dir:"*) ;;
  *)
    echo "Note: add this to your shell rc if wvesta is not found:"
    echo "  export PATH=\"$bin_dir:\$PATH\""
    ;;
esac

echo
echo "Configure VESTA path on another computer if needed:"
echo "  export WVESTA_EXE='/mnt/c/path/to/VESTA.exe'"
echo "  export WVESTA_USER_STYLE='/mnt/c/Users/<name>/AppData/Roaming/VESTA/style/default.ini'"
echo "  export WVESTA_CACHE_DIR='/mnt/c/Users/<name>/AppData/Local/Temp/wvesta'"
