# CI/CD 4 - GHCR & Self-Hosted Runner di EC2

- Workflow `containerize.yaml` membina imej Docker dan menolaknya ke GitHub Container Registry (`ghcr.io`) menggunakan `docker/login-action` dan `docker/build-push-action` dengan kebenaran `packages: write`.
- Self-hosted runner dipasang di pelayan EC2 (melalui AWS SSM) sebagai servis systemd (`./svc.sh install && ./svc.sh start`) supaya GitHub Actions dapat menjalankan arahan deploy terus di pelayan.
- Job `deploy` (`runs-on: self-hosted`, `needs: build-push`) menarik imej terkini dan memulakan semula container dengan `docker compose up -d --pull always`.
