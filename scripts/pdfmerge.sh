#!/usr/bin/env bash
# Usage: pdfmerge.sh output.pdf input1.pdf input2.pdf [...]
set -euo pipefail
(( $# >= 3 )) || { echo "Usage: $0 output.pdf input1.pdf input2.pdf [...]" >&2; exit 1; }
out="$1"; shift
for f in "$@"; do [[ -f "$f" ]] || { echo "Not found: $f" >&2; exit 1; }; done
pdftk "$@" cat output "$out"
echo "Wrote $out"
