#!/bin/bash
set -e

echo "Promoting packages from testing → main..."
reprepro -b . copy arexos arexos-testing
