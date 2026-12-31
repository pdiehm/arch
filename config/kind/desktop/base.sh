package pipewire pipewire-{alsa,pulse} wireplumber wiremix alsa-utils rtkit
persist -u .local/state/wireplumber

package networkmanager nm-connection-editor network-manager-applet dnsmasq
systemd -e NetworkManager.service

package bluez bluez-utils
persist /var/lib/bluetooth
systemd -e bluetooth.service
conf /etc/bluetooth/main.conf "AutoEnable=false"

package fontconfig noto-fonts noto-fonts-{extra,cjk,emoji} ttf-cascadia-code-nerd
symlink -u res/fontconfig.xml .config/fontconfig/fonts.conf

package xdg-utils xdg-user-dirs archlinux-xdg-menu adwaita-icon-theme
copy res/user-dirs.defaults /etc/xdg/user-dirs.defaults
symlink -u res/mimeapps.list .config/mimeapps.list

package greetd greetd-tuigreet
copy res/greetd.toml /etc/greetd/config.toml
systemd -e greetd.service

package hyprland hyprpaper hyprlock hypridle hyprshutdown xdg-desktop-portal-hyprland
symlink -u res/hypr .config/hypr
symlink -u res/keyboard.xkb .local/share/keyboard.xkb
symlink -u res/wallpaper.jpg .local/share/wallpaper.jpg
