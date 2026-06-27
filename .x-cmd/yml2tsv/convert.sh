#!/bin/bash
# YAML to TSV converter using jq + python
# Usage: ./convert.sh [index.yml] [index.tsv]

YAML_FILE="${1:-index.yml}"
TSV_FILE="${2:-index.tsv}"

echo "Converting $YAML_FILE to $TSV_FILE..."

# Use python for YAML parsing (has pyyaml installed)
python3 << EOF
import yaml
import sys

yaml_file = "$YAML_FILE"
tsv_file = "$TSV_FILE"

with open(yaml_file, 'r') as f:
    data = yaml.safe_load(f)

models = data['models']
keys = list(models[0].keys())

with open(tsv_file, 'w') as f:
    f.write('\t'.join(keys) + '\n')
    for m in models:
        f.write('\t'.join(str(m[k]) for k in keys) + '\n')

print(f"Done: {tsv_file}")
print(f"Total: {len(models)} models")
EOF

echo ""
echo "Preview:"
head -3 "$TSV_FILE"