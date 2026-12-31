#!/usr/bin/env bash

set -euo pipefail
declare -A CONFIG ADDRESS HOST ALIVE
ALIVE["100::"]=0

while read -r _ host addrs; do
  read -ra addrs <<< "$addrs"
  CONFIG[$host]="${addrs[*]}"
  ADDRESS[$host]=""

  for addr in "${addrs[@]}"; do
    HOST[$addr]="$host"
    ALIVE[$addr]=""
  done
done < <(grep "^#dynamic" /etc/hosts)

while read -r addr _ _ alive _; do
  if [[ $alive == 64 ]]; then alive=1; else alive=0; fi
  if [[ ${ALIVE[$addr]} == "$alive" ]]; then continue; fi
  ALIVE[$addr]="$alive"

  host="${HOST[$addr]}"
  read -ra addrs <<< "${CONFIG[$host]}"

  for addr in "${addrs[@]}" "100::"; do
    if ((ALIVE[$addr])); then break; fi
  done

  if [[ ${ADDRESS[$host]} != "$addr" ]]; then
    echo "$host: $addr"
    ADDRESS[$host]="$addr"
    sed -Ei "s/^\S+ $host .*/$addr $host # dynamic/" /etc/hosts
  fi
done < <(fping --loop --quiet "${!HOST[@]}")
