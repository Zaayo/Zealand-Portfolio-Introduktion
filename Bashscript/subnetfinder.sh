#!/bin/bash

for ip in {Den ønsket ip}{1 .. 254}; do
  if ping -c 1 -W 1 "$ip" > /dev/null 2>&1; then
      echo "$ip er aktiv"
  else
      echo "$ip er ikke aktiv"
  fi
done
