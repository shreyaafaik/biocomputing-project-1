#!/bin/bash

data_file=../../data/data/Q2/homologous.txt

max_len=0
max_id=""
current_seq=""
current_id=""

while read line; do
if [[ "$line" =~ ^> ]]; then
if [[ -n "$current_seq" ]] && (( ${#current_seq} > max_len )); then
max_len=${#current_seq}
max_id="$current_id"
fi
current_id="$line"
current_seq=""
else
current_seq+="$line"
fi
done < "$data_file"

if [[ -n "$current_seq" ]] && (( ${#current_seq} > max_len )); then
max_len=${#current_seq}
max_id="$current_id"
fi

echo "Longest Sequence ID: $max_id"
echo "Length: $max_len"

