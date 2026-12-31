#!/usr/bin/env bash

set -euo pipefail
shopt -s dotglob globstar nullglob
trap "rm -f /var/tmp/backup.tgz" EXIT

if [[ -x /usr/local/lib/backup/pre.sh ]]; then bash -e /usr/local/lib/backup/pre.sh; fi
tar cvzf /var/tmp/backup.tgz @TARGETS@

if [[ -x /usr/local/lib/backup/post.sh ]]; then bash -e /usr/local/lib/backup/post.sh; fi
scp -i /usr/local/keys/backup -P 65522 /var/tmp/backup.tgz "pascal@bowser:archive/Backups/@HOST@_$(date -I).tgz"
