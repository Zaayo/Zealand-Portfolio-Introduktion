#!/bin/bash

free=$(df / | awk 'NR == 2 {print 100-$5}')

if [ $free -lt 10 ]; then
echo "Der er kun $free% ledig diskplads!"
else
echo "Diskplads OK: $free% ledig."

diskspace *

fi
