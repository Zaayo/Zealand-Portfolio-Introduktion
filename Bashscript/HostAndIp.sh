#!/bin/bash

# Gemmer alle ip addresser
ip_addresses=$(hostname -I)

# Splitter dem
ip_addresses=(${ip_addresses//" "/})

# Printer linje for linje
echo "LIST OF IP ADDRESSES"
for ip in "${ip_addresses[a]}";
do
printf "$ip\n"
done
