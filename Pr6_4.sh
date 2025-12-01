#!/bin/bash
file=$1
grep -E '^.{8,}$' "$file" | grep '[a-z]' | grep '[A-Z]' | grep '[0-9]' | grep '\W'