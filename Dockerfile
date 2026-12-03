
FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    LANG=C.UTF-8 \
    LC_ALL=C.UTF-8

RUN apt-get update && apt-get install -y --no-install-recommends \
    bash \
    ca-certificates \
    curl \
    wget \
    git \
    unzip \
    zip \
    tar \
    gzip \
    bzip2 \
    xz-utils \
    tmux \
    sudo \
    nano \
    vim \
    htop \
    screen \
    less \
    jq \
    procps \
    iproute2 \
    dnsutils \
    netcat-openbsd \
    openssh-client \
    openssh-server \
    gnupg \
    build-essential \
    pkg-config \
    python3 \
    python3-pip \
    python3-venv \
    python3-dev \
    && rm -rf /var/lib/apt/lists/*

# Install Node.js 22
RUN install -d -m 0755 /etc/apt/keyrings \
    && curl -fsSL https://deb.nodesource.com/gpgkey/nodesource-repo.gpg.key \
    | gpg --dearmor -o /etc/apt/keyrings/nodesource.gpg \
    && chmod 0644 /etc/apt/keyrings/nodesource.gpg \
    && echo "deb [signed-by=/etc/apt/keyrings/nodesource.gpg] https://deb.nodesource.com/node_22.x nodistro main" \
    > /etc/apt/sources.list.d/nodesource.list \
    && apt-get update \
    && apt-get install -y --no-install-recommends nodejs \
    && rm -rf /var/lib/apt/lists/*

# Workspace
RUN mkdir -p /data/projects /data/scripts /data/backups \
    && chmod 0755 /data /data/projects /data/scripts /data/backups

WORKDIR /data

COPY entrypoint.sh /usr/local/bin/railway-entrypoint
COPY tests/test.sh /usr/local/bin/railway-test

RUN chmod 0755 /usr/local/bin/railway-entrypoint \
    /usr/local/bin/railway-test

ENTRYPOINT ["/usr/local/bin/railway-entrypoint"]
