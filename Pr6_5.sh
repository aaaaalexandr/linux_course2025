#!/bin/bash
file=$1
grep -o '<a [^>]*>' "$file"