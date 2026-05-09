#!/bin/bash
gpg --batch --gen-key <<EOF2
Key-Type: RSA
Key-Length: 4096
Name-Real: Arex OS Repository
Name-Email: repo@arexos.org
Expire-Date: 0
EOF2
