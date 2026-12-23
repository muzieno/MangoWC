#!/bin/sh
# install-mango.sh: Void Linux setup for mangowc (Wayland), using doas or sudo
set -eu

# Use doas if present, otherwise sudo
if command -v doas >/dev/null 2>&1; then
    PRIV=doas
elif command -v sudo >/dev/null 2>&1; then
    PRIV=sudo
else
    echo "Neither doas nor sudo is installed. Install one first." >&2
    exit 1
fi

# Sync repository index and upgrade the system in one step
$PRIV xbps-install -Syu

PACKAGES="
alsa-pipewire
brightnessctl
cava
curl
elogind
fastfetch
foot
git
gpu-screen-recorder
grim
htop
intel-video-accel
libayatana-appindicator
libwebkit2gtk41
#luciole
mangowc
mesa-dri
mpv
neovim
#noctalia
pipewire
pulseaudio-utils
slurp
upower
wireplumber
xdg-desktop-portal
xdg-desktop-portal-wlr
xdg-desktop-portal-gtk
xwayland-satellite
"
$PRIV xbps-install -y $PACKAGES

# Enable runit services by linking them into the service directory, skipping any already enabled
for svc in dbus elogind; do
    if [ ! -e "/var/service/$svc" ]; then
        $PRIV ln -s "/etc/sv/$svc" /var/service/
    fi
done

echo "Done. Reboot with: $PRIV reboot"
