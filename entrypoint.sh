#!/bin/bash
set -e

# Railway ngasih PORT random, kalau nggak ada default 8080
export PORT=${PORT:-8080}

# Set password root dari env
if [ -n "$ROOT_PASSWORD" ]; then
    echo "root:${ROOT_PASSWORD}" | chpasswd
fi

# Pastikan host key SSH ada
ssh-keygen -A
mkdir -p /var/run/sshd

# Jalanin SSH di port 22
/usr/sbin/sshd -D -e -p 22 &

# Forward port $PORT ke 22 pakai socat
exec socat TCP-LISTEN:${PORT},fork,reuseaddr TCP:127.0.0.1:22
