#!/bin/bash
set -e

if [ -z "$1" ]; then
    echo "Usage: ./add-package.sh <package.deb>"
    exit 1
fi

PACKAGE="$1"

echo "Adding package to distro-testing..."
reprepro -b . includedeb arexos-testing "$PACKAGE"
