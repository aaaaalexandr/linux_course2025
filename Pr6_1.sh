#!/bin/bash
file=$1
grep -v '^#' "$file" | grep '[a-z0-9]\+\.com' | grep -v '-'