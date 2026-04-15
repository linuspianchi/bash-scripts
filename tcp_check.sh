#!/bin/bash

while IFS= read -r zeile; do
peer_ip=$( echo "$zeile" | awk '{print $5}')
domain=$(nslookup "$peer_ip")
echo "$domain"
done < <(ss -t)
