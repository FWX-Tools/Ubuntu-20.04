#!/bin/bash
set -e

# Railway ngasih PORT random, kalau nggak ada pakai 8080
export PORT=${PORT:-8080}

# Set password root
if [ -n "$ROOT_PASSWORD" ]; then
    echo "root:${ROOT_PASSWORD}" | chpasswd
fi

# Pastikan host key ada
ssh-keygen -A
mkdir -p /var/run/sshd

# Jalanin sshd di port 22 (internal)
/usr/sbin/sshd -D -e -p 22 &

# Forward port $PORT ke 22 pakai socat biar Railway ngira kita jalan di port $PORT
socat TCP-LISTEN:${PORT},fork,reuseaddr TCP:127.0.0.1:22
