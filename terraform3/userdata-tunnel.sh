#!/bin/bash
set -eux
curl -fsSL https://get.docker.com | sh
docker network create tunnel-net
docker run -d --name web --network tunnel-net --restart unless-stopped nginx:alpine
docker run -d --name cloudflared --network tunnel-net --restart unless-stopped   cloudflare/cloudflared:latest tunnel --no-autoupdate run --token "${tunnel_token}"
