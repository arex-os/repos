#!/bin/bash

mkdir -p kernel
cd kernel

# --- README.md ---
cat > README.md << 'EOF'
# Arex OS Kernel Packaging

This repository contains the Debian-style packaging for the Arex OS kernel.
It provides two kernel variants:

1. Standard Kernel (default)
2. Performance / Low-Latency Kernel

The kernel is based on Debian Testing sources with minimal, documented
configuration changes and optional patches.
EOF

# Directory structure
mkdir -p debian/source
mkdir -p debian/patches
mkdir -p debian/config
mkdir -p scripts
mkdir -p patches

# --- debian/control ---
cat > debian/control << 'EOF'
Source: arexos-kernel
Section: kernel
Priority: optional
Maintainer: Arex OS Developers <dev@arexos.org>
Build-Depends:
 debhelper-compat (= 13),
 bc,
 bison,
 flex,
 libssl-dev,
 libelf-dev,
 dwarves,
 kmod,
 cpio
Standards-Version: 4.6.2

Package: linux-image-arexos-standard
Architecture: amd64
Depends: \${misc:Depends}
Description: Arex OS Standard Kernel
 A stable, well-tested kernel based on Debian Testing.

Package: linux-image-arexos-performance
Architecture: amd64
Depends: \${misc:Depends}
Description: Arex OS Performance Kernel
 A low-latency kernel tuned for gaming, audio, and development workloads.
EOF

# --- debian/changelog ---
cat > debian/changelog << 'EOF'
arexos-kernel (0.1) unstable; urgency=medium

  * Initial kernel packaging skeleton.

 -- Arex OS Developers <dev@arexos.org>  Sat, 09 May 2026 12:00:00 +0200
EOF

# --- debian/rules ---
cat > debian/rules << 'EOF'
#!/usr/bin/make -f

%:
    dh $@

override_dh_auto_build:
    echo "Building Arex OS kernel..."
    # Kernel build commands will be added later.

override_dh_auto_install:
    echo "Installing kernel..."
    # Install steps will be added later.
EOF
chmod +x debian/rules

# --- debian/source/format ---
echo "3.0 (quilt)" > debian/source/format

# --- debian/patches/series ---
echo "# Add patch filenames here" > debian/patches/series

# --- Kernel config files ---
cat > debian/config/config.common << 'EOF'
# Common kernel config options for Arex OS
CONFIG_ZSWAP=y
CONFIG_Z3FOLD=y
CONFIG_ZSMALLOC=y
EOF

cat > debian/config/config.standard << 'EOF'
# Standard kernel config overrides
CONFIG_PREEMPT_VOLUNTARY=y
EOF

cat > debian/config/config.performance << 'EOF'
# Performance kernel config overrides
CONFIG_PREEMPT=y
CONFIG_HZ_1000=y
EOF

# --- Placeholder patch ---
cat > patches/placeholder.patch << 'EOF'
--- a/init/main.c
+++ b/init/main.c
@@ -1,3 +1,3 @@
 /* Placeholder patch for Arex OS kernel */
-/* No-op */
+/* Arex OS kernel patch placeholder */
EOF

# --- build-kernel.sh ---
cat > scripts/build-kernel.sh << 'EOF'
#!/bin/bash
set -e

echo "Fetching Debian kernel source..."
apt source linux

echo "Applying Arex OS packaging..."
cp -r debian linux-*/debian

cd linux-*/

echo "Building kernel..."
dpkg-buildpackage -us -uc -j$(nproc)

echo "Kernel build complete."
EOF
chmod +x scripts/build-kernel.sh

echo "Kernel repo created with full initial structure and contents."
