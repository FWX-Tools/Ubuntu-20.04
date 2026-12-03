
#!/usr/bin/env bash
set -Eeuo pipefail

log() {
    printf '[INIT] %s\n' "$*"
}

log "Starting Railway Linux Environment"

# Create workspace
mkdir -p /data/projects
mkdir -p /data/scripts
mkdir -p /data/backups

# Check volume permission
if [[ ! -w /data ]]; then
    echo "[ERROR] /data is not writable."
    echo "[ERROR] Check Railway Volume mount."
    exit 1
fi

# System information
log "Ubuntu: $(. /etc/os-release && echo "$PRETTY_NAME")"
log "Architecture: $(uname -m)"

# Installed tools
log "Node.js: $(node --version)"
log "NPM: $(npm --version)"
log "Python: $(python3 --version 2>&1)"
log "Git: $(git --version)"
log "TMUX: $(tmux -V)"

log "Workspace: /data"
log "Initialization completed."

# Railway SSH is used for administration.
# No public SSH daemon is started.
exec sleep infinity
