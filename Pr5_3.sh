#!/bin/bash

awk -F, 'NR>1 {sum[$3]+= $4*$5} END {for(c in sum) print c, sum[c]}' products.csv | sort -k2 -nr

sed '/,0$/d' products.csv > available_products.csv