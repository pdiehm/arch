copy res/mirrorlist /etc/pacman.d/mirrorlist
conf -e /etc/pacman.conf Color VerbosePkgLists
write -a /etc/fstab "LABEL=root /var/cache/pacman/pkg btrfs subvol=pkgs 0 2"

run pacman-key --init
run pacman-key --populate
run pacman-key --add "$(use res/pkgs.pub)"
run pacman-key --lsign-key "7DE2C90A53A02A69AB1FA5B3AE6EE767144EF751"
write -a /etc/pacman.conf "" "[pkgs]" "Server = https://pdiehm.github.io/arch/pkgs"

package arch-install-scripts dosfstools btrfs-progs cryptsetup sudo gcc git
timer pacman-gc monthly /usr/bin/pacman --noconfirm --sync --clean
upgrade pacman --noconfirm --sync --refresh --sysupgrade
upgrade pacman --files --refresh

# HACK: https://gitlab.archlinux.org/pacman/pacman/-/work_items/297
write /etc/systemd/system/pacman-gc.service.d/remove-dirs.conf << EOF
[Service]
ExecStartPost=/usr/bin/find /var/cache/pacman/pkg -type d -empty -delete
EOF
