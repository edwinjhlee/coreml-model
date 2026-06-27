#!/usr/bin/env python3
"""
YAML to TSV converter
Usage: python3 convert.py [index.yml] [index.tsv]
"""
import sys
import yaml

YAML_FILE = sys.argv[1] if len(sys.argv) > 1 else "index.yml"
TSV_FILE = sys.argv[2] if len(sys.argv) > 2 else "index.tsv"

with open(YAML_FILE, 'r') as f:
    data = yaml.safe_load(f)

models = data['models']
keys = list(models[0].keys())

# Write TSV
with open(TSV_FILE, 'w') as f:
    # Header
    f.write('\t'.join(keys) + '\n')
    # Data
    for m in models:
        f.write('\t'.join(str(m[k]) for k in keys) + '\n')

print(f"Done: {TSV_FILE}")
print(f"Total: {len(models)} models")

# Show preview
with open(TSV_FILE, 'r') as f:
    for i, line in enumerate(f):
        if i < 3:
            print(line.rstrip())