import ./network

package tlp
systemd -e tlp.service
systemd -m systemd-rfkill.{service,socket}

write -au .config/dropin/hyprland.lua << EOF
hl.monitor({ output = "eDP-1", scale = 1.5 })
hl.bind("SHIFT + XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -d 'chromeos::kbd_backlight' set +50%"), { locked = true })
hl.bind("SHIFT + XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -d 'chromeos::kbd_backlight' set 50%-"), { locked = true })
EOF
