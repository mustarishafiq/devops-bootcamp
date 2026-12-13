resource "local_file" "inventory" {
  content = templatefile("${path.module}/inventory.ini.tftpl", {
    node1_ip = module.node1.public_ip
    node2_ip = module.node2.public_ip
  })
  filename = "${path.module}/inventory.ini"
}
