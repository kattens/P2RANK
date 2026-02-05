#!/bin/bash

P2RANK_DIR="/Users/kattayunensafitakaldani/Documents/P2RANK/p2rank"
INPUT_DIR="/Users/kattayunensafitakaldani/Documents/P2RANK/Malaria"
OUTPUT_BASE="/Users/kattayunensafitakaldani/Documents/P2RANK/AFOutput"
THREADS=8

mkdir -p "$OUTPUT_BASE"

for pdb in "$INPUT_DIR"/*; do
    fname=$(basename "$pdb")
    out="$OUTPUT_BASE/$fname"

    echo "Processing $fname..."

    "$P2RANK_DIR/prank" predict -f "$pdb" -o "$out" -threads "$THREADS"

done

echo "Done."
