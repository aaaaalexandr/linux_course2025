#!/bin/bash

file=$1

tr ' ' '\n' < "$file" | sort | uniq -c | sort -nr | head -10



