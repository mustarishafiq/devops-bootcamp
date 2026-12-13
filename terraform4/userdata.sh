#!/bin/bash
set -eux
curl -fsSL https://get.docker.com | sh
mkdir -p /opt/rackula
cat <<'EOF' > /opt/rackula/compose.yaml
services:
  rackula:
    image: ghcr.io/rackulalives/rackula:latest
    container_name: rackula
    restart: unless-stopped
    ports:
      - "8080:8080"
EOF
cd /opt/rackula && docker compose up -d
