#!/usr/bin/env bash
# Usage: pdfsplit.sh x-y [input.pdf]
set -euo pipefail
range="${1:?Usage: $0 x-y [input.pdf]}"
[[ "$range" =~ ^[0-9]+-[0-9]+$ ]] || { echo "Range must be x-y" >&2; exit 1; }
in="${2:-$HOME/Downloads/A2022.pdf}"
out="$HOME/Downloads/output-${range}.pdf"
pdftk "$in" cat "$range" output "$out"
echo "Wrote $out"
