#!/bin/bash
# YAML to TSV converter using ONLY jq + shell
# Note: requires yq (which wraps jq for YAML)
# Install: brew install yq

YAML_FILE="${1:-index.yml}"
TSV_FILE="${2:-index.tsv}"

if ! command -v yq &> /dev/null; then
    echo "Error: yq not found. Install with: brew install yq"
    exit 1
fi

echo "Converting $YAML_FILE to $TSV_FILE..."

# Convert YAML to JSON, then use jq
yq -o json "$YAML_FILE" | jq -r '.models | (.[0] | keys_unsorted | join("\t")), (.[] | .[keys_unsorted[]] | tostring | gsub("\n"; "")) | join("\t")' > "$TSV_FILE"

echo "Done: $TSV_FILE"
echo ""
echo "Preview:"
head -3 "$TSV_FILE"