#!/bin/bash
data_dir="../../data/Q2"
results_dir="../../results/Q2"
translated_file="$results_dir/translatedubb.fasta"

mkdir -p "$results_dir"

grep -v ">" "$data_dir/cds_ubb.fasta" | tr -d '\n' | fold -w3 | sed -e 's/ATG/M/g; s/TTT/F/g; s/TTC/F/g; s/TTA/L/g; s/TTG/L/g; s/CTT/L/g; s/CTC/L/g; s/CTA/L/g; s/CTG/L/g; s/ATT/I/g; s/ATC/I/g; s/ATA/I/g; s/GTT/V/g; s/GTC/V/g; s/GTA/V/g; s/GTG/V/g; s/TCT/S/g; s/TCC/S/g; s/TCA/S/g; s/TCG/S/g; s/AGT/S/g; s/AGC/S/g; s/CCT/P/g; s/CCC/P/g; s/CCA/P/g; s/CCG/P/g; s/ACT/T/g; s/ACC/T/g; s/ACA/T/g; s/ACG/T/g; s/GCT/A/g; s/GCC/A/g; s/GCA/A/g; s/GCG/A/g; s/TAT/Y/g; s/TAC/Y/g; s/TAA/\*/g; s/TAG/\*/g; s/TGA/\*/g; s/CAT/H/g; s/CAC/H/g; s/CAA/Q/g; s/CAG/Q/g; s/AAT/N/g; s/AAC/N/g; s/AAA/K/g; s/AAG/K/g; s/GAT/D/g; s/GAC/D/g; s/GAA/E/g; s/GAG/E/g; s/TGT/C/g; s/TGC/C/g; s/TGG/W/g; s/CGT/R/g; s/CGC/R/g; s/CGA/R/g; s/CGG/R/g; s/AGA/R/g; s/AGG/R/g; s/GGT/G/g; s/GGC/G/g; s/GGA/G/g; s/GGG/G/' | tr -d '\n' > "$translated_file"

# Compare sequences without headers, newlines, and stop codon
if diff <(grep -v ">" "$translated_file" | tr -d '\n' | sed 's/\*$//') <(grep -v ">" "$data_dir/ubbuniprot.fasta" | tr -d '\n'); then
    echo "translated protein sequence matches the UniProt reference."
else
    echo "sequences do not match"
fi
