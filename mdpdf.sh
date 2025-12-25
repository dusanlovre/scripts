#!/usr/bin/env bash

# This is a quick tool to merge markdown files in a folder to a PDF.
# Useful for batch export for Obsidian users
# Requires pandoc:

set -e

show_help() {
    cat << EOF
Usage:
  $(basename "$0") [OPTIONS] <input-folder> <output.pdf>

Description:
  Recursively finds all Markdown (.md) files in <input-folder>,
  concatenates them in sorted order, and converts them to a single PDF
  using pandoc.

  Each file is preceded by a level-1 heading (#) based on the filename.

Arguments:
  input-folder   Folder to search for .md files (recursively)
  output.pdf     Output PDF filename

Options:
  -h, --help     Show this help message and exit

Example:
  $(basename "$0") "~/Obsidian/2025/11 November" november-2025.pdf
EOF
}

if [[ "$1" == "-h" || "$1" == "--help" ]]; then
    show_help
    exit 0
fi

if [[ $# -ne 2 ]]; then
    echo "Missing input folder and output filename."
    echo
    show_help
    exit 1
fi

INPUT_DIR="$1"
OUTPUT_FILE="$2"

if [[ ! -d "$INPUT_DIR" ]]; then
    echo "Input folder does not exist:"
    echo "  $INPUT_DIR"
    exit 1
fi

find "$INPUT_DIR" -type f -name "*.md" | sort | while IFS= read -r f; do
    echo ""
    echo ""
    echo "# $(basename "$f" .md)"
    echo ""
    cat "$f"
    echo ""
    echo ""
done | pandoc -o "$OUTPUT_FILE"

echo "PDF generated: $OUTPUT_FILE"

