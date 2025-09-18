#!/bin/bash

pdb=../../data/ubb_pdb
output=../../results/alaninedistances.txt

residues=(); x=(); y=(); z=()

while read -r res cx cy cz; do residues+=("$res"); x+=("$cx"); y+=("$cy"); z+=("$cz"); done < <(grep "^ATOM" "$pdb" | grep "ALA" | grep " CA " | grep " A " | awk '{print $6, $7, $8, $9}')

> "$output"; echo -e "Residue_i\tResidue_j\tDistance" >> "$output"

for ((i=0;i<${#residues[@]};i++)); do for ((j=i+1;j<${#residues[@]};j++)); do dx=$(echo "${x[i]} - ${x[j]}" | bc -l); dy=$(echo "${y[i]} - ${y[j]}" | bc -l); dz=$(echo "${z[i]} - ${z[j]}" | bc -l); dist=$(echo "scale=2; sqrt($dx*$dx + $dy*$dy + $dz*$dz)" | bc -l); echo -e "Residue_${residues[i]}\tResidue_${residues[j]}\t$dist" >> "$output"; done; done

echo "Distances saved in $output"

