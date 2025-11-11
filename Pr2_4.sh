#!/bin/bash

path_to_fasta=$1

if [[ $path_to_fasta == *.fa || $path_to_fasta == *.fasta || $path_to_fasta == *.fna ]]; then
    echo 'Это фаста файл'
else
    echo 'Это не фаста файл'
fi