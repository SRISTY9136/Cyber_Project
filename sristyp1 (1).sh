#!/bin/bash

echo "Enter Target IP:"
read target

echo "Scanning common ports on $target..."

for port in 22 21 23 80 443 3306
do
    timeout 1 bash -c "echo > /dev/tcp/$target/$port" 2>/dev/null &&
    echo "Port $port is OPEN" ||
    echo "Port $port is CLOSED"
done

