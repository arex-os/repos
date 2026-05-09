#!/bin/bash

mkdir -p build
cd build

# --- README.md ---
cat > README.md << 'EOF'
# Arex OS Build System

This repository contains the live-build configuration used to generate
Arex OS ISO images based on Debian Testing with GNOME, Flatpak, and
project-specific defaults.

To build an ISO:
    ./scripts/build.sh
EOF

# --- Directory structure ---
mkdir -p config/auto
mkdir -p config/package-lists
mkdir -p config/includes.chroot/etc/default
mkdir -p config/includes.binary
mkdir -p config/hooks
mkdir -p config/branding/plymouth
mkdir -p scripts

# --- config/auto/config ---
cat > config/auto/config << 'EOF'
#!/bin/bash
lb config \
    --mode debian \
    --distribution testing \
    --architectures amd64 \
    --archive-areas "main contrib non-free non-free-firmware" \
    --debian-installer live \
    --debian-installer-gui true \
    --bootappend-live "boot=live components quiet splash" \
    --binary-images iso-hybrid \
    --apt-recommends true \
    --updates true \
    --security true
EOF
chmod +x config/auto/config

# --- base.list.chroot ---
cat > config/package-lists/base.list.chroot << 'EOF'
systemd
systemd-sysv
sudo
bash
ca-certificates
curl
wget
vim
less
EOF

# --- desktop.list.chroot ---
cat > config/package-lists/desktop.list.chroot << 'EOF'
gnome-shell
gnome-session
gnome-control-center
gnome-terminal
nautilus
gdm3
flatpak
gnome-software
gnome-software-plugin-flatpak
EOF

# --- firmware.list.chroot ---
cat > config/package-lists/firmware.list.chroot << 'EOF'
firmware-linux
firmware-linux-nonfree
firmware-misc-nonfree
EOF

# --- locale file ---
cat > config/includes.chroot/etc/default/locale << 'EOF'
LANG=en_US.UTF-8
LC_ALL=en_US.UTF-8
EOF

# --- zram hook ---
cat > config/hooks/010-zram.hook.chroot << 'EOF'
#!/bin/bash
echo "zram enabled" > /etc/modprobe.d/zram.conf
EOF
chmod +x config/hooks/010-zram.hook.chroot

# --- performance tuning hook ---
cat > config/hooks/020-performance-tuning.hook.chroot << 'EOF'
#!/bin/bash
echo "vm.swappiness=10" >> /etc/sysctl.conf
EOF
chmod +x config/hooks/020-performance-tuning.hook.chroot

# --- placeholder branding ---
echo "Branding placeholder" > config/branding/plymouth/placeholder.txt
touch config/branding/wallpaper.png

# --- build script ---
cat > scripts/build.sh << 'EOF'
#!/bin/bash
set -e
sudo lb clean
sudo lb config
sudo lb build
EOF
chmod +x scripts/build.sh

echo "Build repo created with full initial structure and contents."
