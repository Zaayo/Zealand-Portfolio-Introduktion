#!/bin/bash

cp /etc/passwd /tmp/passwd.old

while inotifywait -e modify,create, delete /etc/passwd; do
diff /tmp/passwd.old /etc/passwd >> /var/log/passwd_changes.log
cp /etc/passwd /tmp/passwd.old
done
