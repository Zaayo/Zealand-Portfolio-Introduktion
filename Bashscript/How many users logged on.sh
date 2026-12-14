#!/bin/bash

users=$(users | xargs -n1 | sort -u)
for u in $users; do
w -h | awk '{print $1" " $3}' | grep -m1 $u
done
