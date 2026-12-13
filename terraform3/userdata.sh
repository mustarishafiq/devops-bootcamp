#!/bin/bash
set -eux
curl -fsSL https://get.docker.com | sh
usermod -aG docker ssm-user || true
docker run -d --name web --restart unless-stopped -p 80:80 nginx:alpine
