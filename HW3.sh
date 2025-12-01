#!/bin/bash

curl -L "https://ftp.ebi.ac.uk/pub/databases/gencode/Gencode_human/release_41/gencode.v41.basic.annotation.gff3.gz" -o "/Users/rosa_canina/hw3/data/gencode.v41.basic.annotation.gff3.gz"

annotation_file="/Users/rosa_canina/hw3/data/gencode.v41.basic.annotation.gff3.gz"

cd "/Users/rosa_canina/hw3"
mkdir -p "terminal_task/results"

gunzip -c "$annotation_file" |
awk '
    $3 == "gene" && $9 ~ /gene_type=unprocessed_pseudogene/ {
        match($9, /gene_name=[^;]+/)
        name = substr($9, RSTART+10, RLENGTH-10)

        chromosoma = $1
        start = $4
        end   = $5
        strand = $7

        if (strand == "+") {
            new_start = start
            new_end = start + 1
        } else {
            new_start = end
            new_end = end + 1
        }

        print chromosoma "\t" new_start "\t" new_end "\t" strand "\t" name
    }
' > terminal_task/results/result.tsv




