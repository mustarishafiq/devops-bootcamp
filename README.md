# DevOps Bootcamp 2026: latihan

Kod dan nota latihan saya sepanjang DevOps Bootcamp. Projek akhir yang menggabungkan semuanya ada di [devops-bootcamp-project](https://github.com/mustarishafiq/devops-bootcamp-project).

## Kandungan

| Folder | Latihan |
|---|---|
| [`cloudflare1`](cloudflare1), [`cloudflare2`](cloudflare2) | Nota DNS, Pages, proksi dan Cloudflare Tunnel |
| [`docker4`](docker4) | Docker Compose dengan beberapa container |
| [`cicd4`](cicd4) | Nota CI/CD 1 hingga 4 |
| [`terraform1`](terraform1) | VPC, subnet, internet gateway, route table dan security group |
| [`terraform2`](terraform2) | State di S3 dengan lock, EC2, variables dan outputs |
| [`terraform3`](terraform3) | Modul AWS dari Registry, Docker melalui user data, Cloudflare Tunnel |
| [`terraform4`](terraform4) | Terraform MCP server dan Rackula |
| [`ansible1`](ansible1) | Inventori dijana Terraform, playbook nginx yang idempoten |
| [`ansible2`](ansible2) | Besarkan disk, templat Jinja2 dan handler |
| [`prometheus`](prometheus) | `node_exporter` dan pelayan Prometheus melalui Ansible |
| [`grafana`](grafana) | Prometheus dan Grafana dengan Docker Compose, serta eksport dashboard |

## Nota

- Setiap folder Terraform berdiri sendiri. Jalankan `terraform init` dan `terraform plan` dari dalam folder itu.
- Sumber AWS boleh dikenakan caj. Jalankan `terraform destroy` selepas selesai.
- Kod ini untuk pembelajaran, bukan untuk production.
