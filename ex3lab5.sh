#!/bin/bash

verifica_ip() {
    local host="$1"
    local ip="$2"
    local dns_server="$3"

    dns_ip=$(nslookup "$host" "$dns_server" 2>/dev/null | awk '/^Name:/{getline; print $2; exit}')

    if [[ -n "$dns_ip" && "$ip" != "$dns_ip" ]]; then
        echo "Bogus IP for $host in /etc/hosts!"
    fi
}

cat /etc/hosts | while read -r ip nume rest; do
    [[ -z "$ip" || "$ip" == \#* ]] && continue

    verifica_ip "$nume" "$ip" "8.8.8.8"
done
echo "Modificat de Delia"
