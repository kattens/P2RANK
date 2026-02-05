#!/bin/bash

P2RANK_DIR="/Users/kattayunensafitakaldani/Documents/P2RANK/p2rank"
INPUT_DIR="/Users/kattayunensafitakaldani/Documents/P2RANK/AFTest"
OUTPUT_BASE="/Users/kattayunensafitakaldani/Documents/P2RANK/TestOutput"
THREADS=8

mkdir -p "$OUTPUT_BASE"

for cif in "$INPUT_DIR"/*.cif; do

    # Skip if no .cif files exist
    [ -e "$cif" ] || continue

    fname=$(basename "$cif" .cif)
    out="$OUTPUT_BASE/$fname"

    echo "Processing $fname.cif..."

    "$P2RANK_DIR/prank" predict \
        -f "$cif" \
        -o "$out" \
        -threads "$THREADS"

done

echo "Done."
