#!/bin/bash

mkdir -p system
cd system

# --- README.md ---
cat > README.md << 'EOF'
# Arex OS System Integration

This repository contains GNOME defaults, performance tuning, branding,
and system-level configuration for Arex OS.

These files are applied during ISO build and installed into the final system.
EOF

# Directory structure
mkdir -p gsettings
mkdir -p performance
mkdir -p gdm
mkdir -p branding
mkdir -p services
mkdir -p scripts

# --- GNOME defaults ---
cat > gsettings/00-defaults.gschema.override << 'EOF'
[org.gnome.desktop.interface]
clock-show-seconds=false
enable-animations=true
color-scheme='prefer-dark'

[org.gnome.desktop.wm.preferences]
button-layout='appmenu:minimize,maximize,close'

[org.gnome.desktop.background]
picture-uri='file:///usr/share/backgrounds/arexos/wallpaper.png'
EOF

cat > gsettings/01-extensions.gschema.override << 'EOF'
[org.gnome.shell]
disable-user-extensions=false
enabled-extensions=['dash-to-dock@micxgx.gmail.com']
EOF

# --- Performance tuning ---
cat > performance/sysctl.conf << 'EOF'
vm.swappiness=10
vm.dirty_ratio=10
vm.dirty_background_ratio=5
EOF

cat > performance/zram.conf << 'EOF'
ALGO=zstd
PERCENT=50
EOF

cat > performance/scheduler.conf << 'EOF'
# Use BFQ for HDD/SSD
ACTION=="add|change", KERNEL=="sd[a-z]", ATTR{queue/scheduler}="bfq"
EOF

# --- GDM configuration ---
cat > gdm/custom.conf << 'EOF'
[daemon]
WaylandEnable=true

[security]
AllowRoot=false
EOF

# --- Branding ---
touch branding/wallpaper.png

cat > branding/gdm-background.css << 'EOF'
#lockDialogGroup {
    background: url("/usr/share/backgrounds/arexos/wallpaper.png");
    background-size: cover;
}
EOF

# --- Services ---
cat > services/disable-unnecessary-services.conf << 'EOF'
disable bluetooth.service
disable avahi-daemon.service
disable cups.service
EOF

cat > services/power-profiles.conf << 'EOF'
[Power]
default-profile=balanced
EOF

# --- apply-defaults.sh ---
cat > scripts/apply-defaults.sh << 'EOF'
#!/bin/bash
set -e

echo "Applying GNOME defaults..."
glib-compile-schemas /usr/share/glib-2.0/schemas

echo "Applying performance tuning..."
cp performance/sysctl.conf /etc/sysctl.d/99-arexos.conf
cp performance/zram.conf /etc/default/zram
cp performance/scheduler.conf /etc/udev/rules.d/60-arexos-scheduler.rules

echo "Applying GDM branding..."
mkdir -p /usr/share/backgrounds/arexos
cp branding/wallpaper.png /usr/share/backgrounds/arexos/
cp branding/gdm-background.css /usr/share/gnome-shell/theme/

echo "System defaults applied."
EOF
chmod +x scripts/apply-defaults.sh

echo "System repo created with full initial structure and contents."
