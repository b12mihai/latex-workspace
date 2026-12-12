#!/usr/bin/env bash

set -euo pipefail

# Usage:
#   ./pdfs_to_jpg.sh /path/to/folder
#
# If no folder is given, use current directory.

INPUT_DIR="${1:-.}"
OUTPUT_DIR="$INPUT_DIR/jpg_output"
DPI=300

mkdir -p "$OUTPUT_DIR"

for pdf in "$INPUT_DIR"/*.pdf; do
    # If no PDFs are found, avoid processing literal "*.pdf"
    [ -e "$pdf" ] || {
        echo "No PDF files found in: $INPUT_DIR"
        exit 0
    }

    filename="$(basename "$pdf" .pdf)"

    # Create a separate folder for each PDF
    pdf_output_dir="$OUTPUT_DIR/$filename"
    mkdir -p "$pdf_output_dir"

    echo "Converting: $pdf"

    # Output files will be like:
    # page-1.jpg, page-2.jpg, ...
    pdftoppm -jpeg -r "$DPI" "$pdf" "$pdf_output_dir/page"

    echo "Saved JPG files in: $pdf_output_dir"
done

echo "All PDFs converted."
