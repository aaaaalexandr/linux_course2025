#!/bin/bash

sed 's/[{}"]//g; s/,//g; s/ //g' config.json | awk '{print "CONF_" $0}' > conf.txt

for line in $(cat conf.txt); do
    export "$line"
done
