copy res/systemd/resolved.conf /etc/systemd/resolved.conf
write /etc/tmpfiles.d/resolvconf.conf "L+! /etc/resolv.conf - - - - ../run/systemd/resolve/stub-resolv.conf"
systemd -e systemd-resolved.service

package fping
copy -x res/bin/dynhostmgr.sh /usr/local/lib/dynhostmgr/dynhostmgr.sh
copy res/hosts /etc/hosts
systemd -ie dynhostmgr.service

if ((DRY)); then
  TCP=(1234)
  UDP=(1234)
else
  copy -v "TCP=$(IFS="," && echo "${TCP[*]}")" -v "UDP=$(IFS="," && echo "${UDP[*]}")" res/nftables.conf /etc/nftables.conf
  systemd -e nftables.service
fi

write /etc/sysctl.d/forwarding.conf << EOF
net.ipv4.ip_forward = 1
net.ipv6.conf.all.forwarding = 1
EOF
