#!/bin/bash
# GC content calculator 

for f in ../data/Q1/*.fasta; do
    filename=$(basename "$f")

    total=$(grep -v "^>" "$f" | grep -o "[ATGCatgc]" | wc -l)
    gc=$(grep -v "^>" "$f" | grep -o "[GCgc]" | wc -l)
    pct=$(bc <<< "scale=2; $gc*100/$total")

    echo -e "$filename\t$total\t$gc\t$pct" >> ../results/gc_results.txt
done


