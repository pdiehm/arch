package zfs-linux-lts
run sed -i "s/Priority: high/Priority: default/" /etc/zfs/zed.d/zed-functions.sh
write -x /usr/bin/hostname "#!/bin/sh" "cat /etc/hostname"

conf /etc/mkinitcpio.conf "HOOKS=(base udev keyboard autodetect microcode modconf block filesystems root zfs fsck)"
run mkinitcpio --allpresets

systemd -e {zfs,zfs-import}.target {zfs-import-scan,zfs-mount,zfs-zed}.service
timer zfs-scrub-all weekly /usr/bin/zpool scrub -a

copy -s host/bowser/zfs /usr/local/keys/zfs
systemd -ie zfs-load-key.service

write /etc/zfs/zed.d/zed.rc << EOF
ZED_NOTIFY_VERBOSE=1
ZED_NTFY_URL="https://ntfy.pdiehm.dev"
ZED_NTFY_TOPIC="bowser"
ZED_NTFY_ACCESS_TOKEN="$(secret ntfy)"
EOF
