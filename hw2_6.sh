#!/bin/bash

file=$1
species=$2

if [[ $species != 'human' && $species != 'mouse' && $species != 'rat' && $species != 'fly' ]]; then
    echo 'Данный вид не поддерживается. Список поддерживаемых видов: human, mouse, rat, fly'
else
    echo 'Обрабатываю '$file
fi