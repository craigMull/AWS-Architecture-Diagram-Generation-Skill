#!/usr/bin/env bash
#
# Export a Draw.io (.drawio) file to PNG using the Draw.io Desktop CLI.
#
# Usage:
#   ./export-png.sh <input.drawio> [output.png] [scale] [border]
#
# Arguments:
#   input.drawio  - Path to the .drawio source file (required)
#   output.png    - Output PNG path (default: same name with .png extension)
#   scale         - Export scale factor (default: 2)
#   border        - Border padding in pixels (default: 20)
#
# Examples:
#   ./export-png.sh diagrams/architecture.drawio
#   ./export-png.sh diagrams/architecture.drawio docs/arch.png 3 10

set -euo pipefail

INPUT_FILE="${1:?Usage: export-png.sh <input.drawio> [output.png] [scale] [border]}"
OUTPUT_FILE="${2:-${INPUT_FILE%.drawio}.png}"
SCALE="${3:-2}"
BORDER="${4:-20}"

# Detect Draw.io CLI
DRAWIO_CMD=""

if [[ "$OSTYPE" == "darwin"* ]]; then
    # macOS
    if [[ -x "/Applications/draw.io.app/Contents/MacOS/draw.io" ]]; then
        DRAWIO_CMD="/Applications/draw.io.app/Contents/MacOS/draw.io"
    fi
elif command -v drawio &>/dev/null; then
    DRAWIO_CMD="drawio"
elif [[ -x "/snap/bin/drawio" ]]; then
    DRAWIO_CMD="/snap/bin/drawio"
fi

if [[ -z "$DRAWIO_CMD" ]]; then
    echo "ERROR: Draw.io Desktop CLI not found." >&2
    echo "" >&2
    echo "Install Draw.io Desktop:" >&2
    echo "  macOS:  brew install --cask drawio" >&2
    echo "  Linux:  snap install drawio" >&2
    echo "" >&2
    echo "Or open the .drawio file in https://app.diagrams.net and export manually." >&2
    exit 1
fi

echo "Using Draw.io at: $DRAWIO_CMD"
echo "Exporting: $INPUT_FILE -> $OUTPUT_FILE (scale: ${SCALE}x, border: ${BORDER}px)"

"$DRAWIO_CMD" \
    --export \
    --format png \
    --scale "$SCALE" \
    --border "$BORDER" \
    --output "$OUTPUT_FILE" \
    "$INPUT_FILE"

echo "Export successful: $OUTPUT_FILE"
