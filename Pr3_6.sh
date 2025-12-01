#!/bin/bash

for host in "$@"; do
    ping -c 1 "$host"
done