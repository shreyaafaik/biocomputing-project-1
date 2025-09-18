#!/bin/bash
data_file=../../data/Q2/homologous.txt
result_file=../../results/cysteinepct.txt
names=(A B C D E)
count_seq=0
sequence=""
: > "$result_file"
while read line; do
    if [[ "$line" =~ ^> ]]; then
        if [[ -n "$sequence" ]]; then
            total_length=${#sequence}
            count_c=$(echo "$sequence" | grep -o "C" | wc -l)
            if [ "$total_length" -ne 0 ]; then
                percentage=$(echo "scale=2; ($count_c / $total_length) * 100" | bc)
                echo "${names[$count_seq]} ${percentage}%" >> "$result_file"
                ((count_seq++))
            fi
        fi
        sequence=""
    else
        sequence+="$line"
    fi
done < "$data_file"

if [[ -n "$sequence" ]]; then
    total_length=${#sequence}
    count_c=$(echo "$sequence" | grep -o "C" | wc -l)
    if [ "$total_length" -ne 0 ]; then
        percentage=$(echo "scale=2; ($count_c / $total_length) * 100" | bc)
        echo "${names[$count_seq]} ${percentage}%" >> "$result_file"
    fi
fi
