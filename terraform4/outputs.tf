output "rackula_url" {
  value = "http://${module.rackula_server.public_ip}:8080"
}
