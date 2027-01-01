write /etc/locale.gen "$(sed -E "s/.*=(\S+)\.(\S+)$/\1.\2 \2/" res/locale.conf | sort -u)"
copy res/locale.conf /etc/locale.conf
run locale-gen

symlink /usr/share/zoneinfo/Europe/Berlin /etc/localtime
systemd -e systemd-timesyncd.service
run hwclock --systohc
