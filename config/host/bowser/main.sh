import ./network
import ./zfs

persist -u shared
BACKUP+=("/home/pascal/shared")

package nut
PW="$SRANDOM$SRANDOM"
copy res/nut/ups.conf /etc/nut/ups.conf
write -x /usr/local/lib/nut/notify.sh "#!/bin/sh" 'ntfy "[nut] $1"'
copy -o nut -m 400 -v "PASSWORD=$PW" res/nut/upsd.users /etc/nut/upsd.users
copy -o nut -m 400 -v "PASSWORD=$PW" res/nut/upsmon.conf /etc/nut/upsmon.conf
systemd -e {nut,nut-driver}.target {nut-driver-enumerator,nut-server,nut-monitor}.service

package smartmontools
write /etc/smartd.conf "DEVICESCAN -m @ALL"
write -x /usr/share/smartmontools/smartd_warning.d/ntfy.sh "#!/bin/sh" 'ntfy "[smart] $SMARTD_MESSAGE"'
systemd -e smartd.service

timer backup-gc monthly /usr/bin/find /home/pascal/archive/Backups -mindepth 1 -mtime +30 -delete
