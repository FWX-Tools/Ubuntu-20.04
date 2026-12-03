#!/usr/bin/env bash
set -Eeuo pipefail

log() {
    printf '[INIT] %s\n' "$*"
}

log "Starting Railway Linux Environment"

# ─── Setup SSH ───
if [[ -n "${ROOT_PASSWORD:-}" ]]; then
    echo "root:${ROOT_PASSWORD}" | chpasswd
    log "Root password set dari ROOT_PASSWORD env"
else
    log "WARNING: ROOT_PASSWORD kosong, root password default (tidak aman)"
fi

# Pastikan sshd_config allow password login
sed -i 's/^#\?PermitRootLogin.*/PermitRootLogin yes/' /etc/ssh/sshd_config
sed -i 's/^#\?PasswordAuthentication.*/PasswordAuthentication yes/' /etc/ssh/sshd_config

# Railway inject PORT, fallback ke 22
SSH_PORT="${PORT:-22}"
log "SSH daemon akan jalan di port ${SSH_PORT}"

# Pastikan /run/sshd ada
mkdir -p /run/sshd

# Generate host keys kalo belum ada
ssh-keygen -A 2>/dev/null || true

# Start sshd
/usr/sbin/sshd -D -p "${SSH_PORT}" -e &
SSHD_PID=$!

# ─── Workspace ───
mkdir -p /data/projects
mkdir -p /data/scripts
mkdir -p /data/backups

if [[ ! -w /data ]]; then
    log "ERROR: /data is not writable. Check Railway Volume mount."
    exit 1
fi

# ─── Info ───
log "Ubuntu: $(. /etc/os-release && echo "$PRETTY_NAME")"
log "Architecture: $(uname -m)"
log "Node.js: $(node --version)"
log "NPM: $(npm --version)"
log "Python: $(python3 --version 2>&1)"
log "Git: $(git --version)"
log "TMUX: $(tmux -V)"
log "Workspace: /data"

# ─── Tunggu sshd ───
wait $SSHD_PID
