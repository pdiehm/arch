import ./base
import ./pacman
import ./boot
import ./user
import ./locale
import ./network
import ./docker
import ./programs

package zram-generator
write /etc/systemd/zram-generator.conf "[zram0]"

package openssh
copy res/ssh/sshd_config /etc/ssh/sshd_config
copy res/ssh/known_hosts /etc/ssh/ssh_known_hosts
copy -s "host/$HOST_NAME/ssh/host" /etc/ssh/host_key
copy -sm 444 "host/$HOST_NAME/ssh/auth" /etc/ssh/authorized_keys
systemd -m sshdgenkeys.service
systemd -e sshd.service
TCP+=(65522)

package fwupd
persist /var/lib/fwupd
systemd -e fwupd-refresh.timer

systemd -e fstrim.timer
systemd -d systemd-userdbd.socket
persist /var/lib/systemd
persist -u .local/share/systemd

if ((DRY)); then
  BACKUP=()
elif ((${#BACKUP[@]})); then
  copy -x -v "HOST=$HOST_NAME" -v "TARGETS=${BACKUP[*]}" res/bin/backup.sh /usr/local/lib/backup/backup.sh
  copy -s ssh/backup /usr/local/keys/backup
  timer -nh bowser backup "Sat 03:00" /usr/local/lib/backup/backup.sh
fi

package pkgstats wireguard-tools \
  bat eza fd ripgrep jq pv fzf rsync parallel lsof \
  fastfetch usbutils pciutils dmidecode duf ncdu \
  curl xh openbsd-netcat doggo mtr tcpdump \
  btrfs-progs e2fsprogs exfatprogs dosfstools \
  libarchive zip unzip
