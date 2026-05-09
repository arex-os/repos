#!/bin/bash

mkdir -p repos
cd repos

# --- README.md ---
cat > README.md << 'EOF'
# Arex OS APT Repository Infrastructure

This repository contains the APT repository configuration for Arex OS.
It provides two channels:

1. distro-main (stable)
2. distro-testing (staging)

The repository is built using reprepro and signed with the Arex OS GPG key.
EOF

# Directory structure
mkdir -p gpg
mkdir -p reprepro/conf
mkdir -p reprepro/incoming
mkdir -p scripts
mkdir -p structure/distro-main
mkdir -p structure/distro-testing

# --- GPG key generation script ---
cat > gpg/generate-key.sh << 'EOF'
#!/bin/bash
gpg --batch --gen-key <<EOF2
Key-Type: RSA
Key-Length: 4096
Name-Real: Arex OS Repository
Name-Email: repo@arexos.org
Expire-Date: 0
EOF2
EOF
chmod +x gpg/generate-key.sh

# Placeholder keys
echo "GPG PRIVATE KEY PLACEHOLDER" > gpg/arexos.gpg
echo "GPG PUBLIC KEY PLACEHOLDER" > gpg/arexos.pub

# --- reprepro distributions ---
cat > reprepro/conf/distributions << 'EOF'
Origin: Arex OS
Label: Arex OS
Suite: stable
Codename: arexos
Architectures: amd64
Components: main
Description: Arex OS Stable Repository
SignWith: yes

Origin: Arex OS
Label: Arex OS
Suite: testing
Codename: arexos-testing
Architectures: amd64
Components: main
Description: Arex OS Testing Repository
SignWith: yes
EOF

# --- reprepro options ---
cat > reprepro/conf/options << 'EOF'
verbose
basedir .
EOF

# --- incoming config ---
cat > reprepro/conf/incoming << 'EOF'
Name: incoming
IncomingDir: incoming
TempDir: tmp
Allow: arexos arexos-testing
EOF

# --- incoming README ---
echo "Place incoming .deb packages here." > reprepro/incoming/README

# --- add-package.sh ---
cat > scripts/add-package.sh << 'EOF'
#!/bin/bash
set -e

if [ -z "$1" ]; then
    echo "Usage: ./add-package.sh <package.deb>"
    exit 1
fi

PACKAGE="$1"

echo "Adding package to distro-testing..."
reprepro -b . includedeb arexos-testing "$PACKAGE"
EOF
chmod +x scripts/add-package.sh

# --- promote.sh ---
cat > scripts/promote.sh << 'EOF'
#!/bin/bash
set -e

echo "Promoting packages from testing → main..."
reprepro -b . copy arexos arexos-testing
EOF
chmod +x scripts/promote.sh

# --- rebuild.sh ---
cat > scripts/rebuild.sh << 'EOF'
#!/bin/bash
set -e

echo "Rebuilding repository metadata..."
reprepro -b . export
EOF
chmod +x scripts/rebuild.sh

echo "Repos repo created with full initial structure and contents."
