#!/bin/sh

cat /dev/null > /tmp/test

for i in $(ps aux | awk '{print $5}'); do
echo "$i" >> /tmp/test
done

cat /tmp/test
