#!/bin/bash
n=${1:-10}
while [ "$n" -ge 0 ]; do
  stars=$(printf "%${n}s" "" | tr ' ' '*')
  printf "\r%3d %s " "$n" "$stars"
  sleep 1
  n=$((n-1))
done
printf "\n"