
# Railway Linux Environment

Ubuntu 22.04 development environment.

## Included

- Node.js 22
- NPM
- Python 3
- pip
- Python venv
- Git
- Curl and Wget
- Nano and Vim
- TMUX and Screen
- HTOP
- Build Essential
- OpenSSH Client
- jq
- DNS Utilities

## Workspace

/data/projects
/data/scripts
/data/backups

## Railway Setup

1. Deploy using Dockerfile.
2. Create Railway Volume.
3. Mount volume at /data.
4. Deploy service.
5. Access using Railway CLI.

## Access

railway login
railway link
railway ssh

## Environment Test

/usr/local/bin/railway-test

## Local Docker Test

bash tests/docker-smoke.sh

## Important

This environment is intended for personal development
and administration through Railway SSH.

It does not provide a public SSH server, VPN,
proxy, NAT gateway, or public VPS service.
