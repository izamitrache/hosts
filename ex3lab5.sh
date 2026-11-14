#!/bin/bash

cat /etc/hosts | while read -r ip nume rest; do
    [[ -z "$ip" || "$ip" == \#* ]] && continue

    dns_ip=$(nslookup "$nume" 2>/dev/null | awk '/^Name:/{getline; print $2; exit}')

    if [[ -n "$dns_ip" && "$ip" != "$dns_ip" ]]; then
        echo "Bogus IP for $nume in /etc/hosts!"
    fi
done
