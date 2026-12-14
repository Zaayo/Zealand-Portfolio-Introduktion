#!/bin/bash

ss -Int | grep ':22'
rc=$?

if [ $rc -eq 0 ]; then
    echo "Port 22 er åben"
else
   echo "Port 22 er lukket"
fi
