#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
p=$(mktemp -d)/profile
cp -r /usr/share/archiso/configs/releng "$p"
cat "$here/packages.txt" >> "$p/packages.x86_64"
cp -r "$here/airootfs/." "$p/airootfs/"
c="$p/airootfs/etc/skel/.config"
mkdir -p "$c/autostart"
printf '[Icons]\nTheme=Skyline\n' > "$c/kdeglobals"
printf '[Daemon]\nAutolock=false\n' > "$c/kscreenlockerrc"
printf '[Desktop Entry]\nType=Application\nName=Skyline layout\nExec=bash /usr/local/bin/skyline-layout\n' > "$c/autostart/skyline.desktop"
sed -i 's/^iso_name=.*/iso_name="skyline-os"/; s/^iso_label=.*/iso_label="SKYLINE_OS"/; s/^iso_application=.*/iso_application="Skyline OS Live"/' "$p/profiledef.sh"
s="$p/airootfs/etc/systemd/system"
mkdir -p "$s/multi-user.target.wants"
# use NetworkManager (Plasma's Wi-Fi menu) instead of the console network tools
rm -f "$s"/multi-user.target.wants/{iwd,systemd-networkd}.service "$s"/sockets.target.wants/systemd-networkd* "$s"/network-online.target.wants/systemd-networkd*
for u in NetworkManager bluetooth; do ln -sf "/usr/lib/systemd/system/$u.service" "$s/multi-user.target.wants/$u.service"; done
ln -sf /etc/systemd/system/skyline-live.service "$s/multi-user.target.wants/skyline-live.service"
ln -sf /usr/lib/systemd/system/sddm.service "$s/display-manager.service"
mkarchiso -v -r -w /tmp/skyline-work -o "$here/out" "$p"
