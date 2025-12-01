#!/bin/bash

test_file=$1

touch if_all_ok_this_file_must_be_empty.txt

if [[ "$test_file" == *.tsv || "$test_file" == *.csv ]]; then
	cat "$test_file" | 
	awk '
	NR==1 { n = NF } 
	NF != n
	' > if_all_ok_this_file_must_be_empty.txt
fi

if [[ ! -s if_all_ok_this_file_must_be_empty.txt ]];then
	echo 'Ваша таблица имеет одинаковое количество значений в каждом столбце'
fi
