#!/bin/zsh

parametr=$1
slovo=$2

if [[ $parametr == '-u' ]]; then
    echo "$slovo" | tr '[:lower:]' '[:upper:]'
elif [[ $parametr == '-l' ]]; then
    echo "$slovo" | tr '[:upper:]' '[:lower:]'
fi