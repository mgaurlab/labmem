#!/usr/bin/env bash
# Installs or updates labmem and labmem-clean.
set -euo pipefail

REPO="${REPO:-mgaurlab/labmem}"
BINDIR="${BINDIR:-/usr/local/bin}"

tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
src=$(cd "$(dirname "${BASH_SOURCE[0]:-.}")" && pwd)

for f in labmem labmem-clean; do
    if [[ -n ${BASH_SOURCE[0]:-} && -f $src/$f ]]; then
        cp "$src/$f" "$tmp/$f"                 # run from a clone
    else
        curl -fsSL "https://raw.githubusercontent.com/$REPO/main/$f" -o "$tmp/$f"
    fi
done

SUDO=""; [[ -w $BINDIR ]] || SUDO="sudo"

if ! /usr/bin/env python3 -c 'import rich' 2>/dev/null; then
    if command -v apt-get >/dev/null; then
        sudo apt-get install -y python3-rich
    else
        echo "Please install the Python 'rich' package." >&2
    fi
fi

$SUDO install -m 755 "$tmp/labmem" "$tmp/labmem-clean" "$BINDIR/"
echo "Installed labmem and labmem-clean in $BINDIR"
