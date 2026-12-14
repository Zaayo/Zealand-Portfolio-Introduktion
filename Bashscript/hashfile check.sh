#!/bin/bash

cd /home/zayo/Skrivebord/bash-øvelser

find -maxdepth 1 -type f -name " *. txt" -exec bash -c "sha256sum '{}' > '{}'.sha256" \;

hashfile

exit;
