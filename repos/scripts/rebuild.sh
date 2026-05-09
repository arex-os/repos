#!/bin/bash
set -e

echo "Rebuilding repository metadata..."
reprepro -b . export
