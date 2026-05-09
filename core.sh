#!/bin/bash

mkdir -p core
cd core

# --- README.md ---
cat > README.md << 'EOF'
# Arex OS Core Components

This repository contains the core identity of Arex OS:
- Branding (GRUB, Plymouth, wallpapers, os-release)
- Installer configuration
- System metapackages
- Welcome App + Layout Switcher
- Integration scripts

These components define the user-facing identity of the distribution.
EOF

# Directory structure
mkdir -p branding/grub
mkdir -p branding/plymouth
mkdir -p branding/wallpapers
mkdir -p installer/branding
mkdir -p metapackages/arexos-desktop
mkdir -p metapackages/arexos-system
mkdir -p welcome/app
mkdir -p welcome/layout-switcher
mkdir -p scripts

# --- os-release ---
cat > branding/os-release << 'EOF'
NAME="Arex OS"
VERSION="0.1"
ID=arexos
PRETTY_NAME="Arex OS 0.1 (Prototype)"
HOME_URL="https://arexos.org"
SUPPORT_URL="https://github.com/arex-os"
EOF

# --- GRUB theme ---
cat > branding/grub/theme.txt << 'EOF'
# Arex OS GRUB Theme (placeholder)
title-text: "Arex OS"
EOF

# --- Plymouth theme ---
cat > branding/plymouth/arexos.plymouth << 'EOF'
[Plymouth Theme]
Name=Arex OS
Description=Arex OS Boot Theme
ModuleName=script

[script]
ImageDir=/usr/share/plymouth/themes/arexos
EOF

touch branding/plymouth/logo.png
touch branding/wallpapers/default.png

# --- Installer config ---
cat > installer/calamares.conf << 'EOF'
# Calamares Installer Configuration (placeholder)
branding: arexos
EOF

cat > installer/branding/branding.desc << 'EOF'
---
name: "Arex OS"
version: "0.1"
welcome: "Welcome to Arex OS"
EOF

# --- Metapackage: arexos-desktop ---
cat > metapackages/arexos-desktop/control << 'EOF'
Source: arexos-desktop
Section: metapackages
Priority: optional
Maintainer: Arex OS Developers <dev@arexos.org>
Standards-Version: 4.6.2

Package: arexos-desktop
Architecture: all
Depends:
 gnome-shell,
 gnome-session,
 gdm3,
 flatpak,
 gnome-software,
 gnome-software-plugin-flatpak
Description: Arex OS Desktop Environment
 Installs the default Arex OS GNOME desktop.
EOF

cat > metapackages/arexos-desktop/rules << 'EOF'
#!/usr/bin/make -f
%:
    dh $@
EOF
chmod +x metapackages/arexos-desktop/rules

cat > metapackages/arexos-desktop/changelog << 'EOF'
arexos-desktop (0.1) unstable; urgency=medium

  * Initial desktop metapackage.

 -- Arex OS Developers <dev@arexos.org>
EOF

# --- Metapackage: arexos-system ---
cat > metapackages/arexos-system/control << 'EOF'
Source: arexos-system
Section: metapackages
Priority: required
Maintainer: Arex OS Developers <dev@arexos.org>
Standards-Version: 4.6.2

Package: arexos-system
Architecture: all
Depends:
 arexos-desktop,
 systemd,
 sudo
Description: Arex OS System Base
 Installs core system defaults and integration components.
EOF

cat > metapackages/arexos-system/rules << 'EOF'
#!/usr/bin/make -f
%:
    dh $@
EOF
chmod +x metapackages/arexos-system/rules

cat > metapackages/arexos-system/changelog << 'EOF'
arexos-system (0.1) unstable; urgency=medium

  * Initial system metapackage.

 -- Arex OS Developers <dev@arexos.org>
EOF

# --- Welcome App ---
cat > welcome/app/main.py << 'EOF'
#!/usr/bin/env python3

print("Welcome to Arex OS (placeholder)")
EOF
chmod +x welcome/app/main.py

# --- Layout Switcher ---
cat > welcome/layout-switcher/switcher.py << 'EOF'
#!/usr/bin/env python3

print("Layout Switcher (placeholder)")
EOF
chmod +x welcome/layout-switcher/switcher.py

# --- install-core.sh ---
cat > scripts/install-core.sh << 'EOF'
#!/bin/bash
set -e

echo "Installing Arex OS core components..."
EOF
chmod +x scripts/install-core.sh

echo "Core repo created with full initial structure and contents."
