import ./network

package cups cups-browsed ipp-usb
systemd -e {cups,cups-browsed,ipp-usb}.service

package freecad prusa-slicer
symlink -u res/prusa/PrusaSlicer.ini .config/PrusaSlicer/PrusaSlicer.ini
symlink -u res/prusa/AnycubicKobra2.ini .config/PrusaSlicer/printer/AnycubicKobra2.ini
symlink -u res/prusa/Normal.ini .config/PrusaSlicer/print/Normal.ini
symlink -u res/prusa/PLA.ini .config/PrusaSlicer/filament/PLA.ini

package kdenlive tenacity
copy -um 444 res/kdenlive.toml .config/kdenliverc

package via-bin
copy res/udev/via.rules /etc/udev/rules.d/10-via.rules

package retroarch retroarch-assets-ozone
persist -u .config/retroarch
BACKUP+=("/home/pascal/.config/retroarch/{retroarch.cfg,autoconfig,config,saves}")

package prismlauncher
persist -u .local/share/PrismLauncher
BACKUP+=("/home/pascal/.local/share/PrismLauncher/instances/*/minecraft/saves")

package supertuxkart
persist -u {.config,.local/share}/supertuxkart
BACKUP+=("/home/pascal/{.config,.local/share}/supertuxkart")

write /etc/systemd/system/alsa-restore.service.d/auto-mute.conf << EOF
[Service]
ExecStartPost=/usr/bin/amixer -c 2 sset "Auto-Mute Mode" Disabled
EOF

package k3b qemu-full quickemu
