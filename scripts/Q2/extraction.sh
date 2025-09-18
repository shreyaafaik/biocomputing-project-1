#!/bin/bash

input=../../data/Q2/ubbuniprot.fasta
output=../../results/tripletaa.txt

> "$output"

seq=$(grep -v "^>" "$input" | tr -d '\n')

triplets=$(echo "$seq" | grep -o -E "[AVILMFWP][RHKDE][FYW]")

echo "$triplets"
echo "$triplets" >> "$output"

