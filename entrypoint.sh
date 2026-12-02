#!/bin/bash
set -e

# set password root dari env Railway
if [ -n "$ROOT_PASSWORD" ]; then
    echo "root:${ROOT_PASSWORD}" | chpasswd
fi

# pastikan host key ada
ssh-keygen -A

# buat direktori runtime sshd
mkdir -p /var/run/sshd

# jalankan sshd di foreground
exec /usr/sbin/sshd -D -e
