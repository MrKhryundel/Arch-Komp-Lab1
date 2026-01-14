#!/usr/bin/env bash
set -euo pipefail

[[ $# -eq 2 ]] || { echo "Usage: $(basename "$0") <num1> <num2>" >&2; exit 1; }
[[ $1 =~ ^-?[0-9]+$ && $2 =~ ^-?[0-9]+$ ]] || { echo "Error: integers only." >&2; exit 1; }

me="$0"
command -v realpath >/dev/null 2>&1 && me="$(realpath "$0")"

if (( $1 > $2 )); then
  echo "The first parameter ($1) is greater than the second ($2)."
  echo "Aliases:"
  alias
else
  sz="$(stat -c%s "$me" 2>/dev/null || stat -f%z "$me")"
  echo "The first parameter ($1) is not greater than the second ($2)."
  echo "Script file size: ${sz} bytes"
fi

