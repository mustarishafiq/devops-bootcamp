data "http" "myip" {
  url = "https://checkip.amazonaws.com"
}

module "sg" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "~> 5.0"

  name        = "prometheus-sg"
  description = "Allow SSH, Prometheus UI 9090, and node_exporter 9100 inside VPC"
  vpc_id      = module.vpc.vpc_id

  ingress_with_cidr_blocks = [
    {
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      description = "SSH"
      cidr_blocks = "${chomp(data.http.myip.response_body)}/32"
    },
    {
      from_port   = 9090
      to_port     = 9090
      protocol    = "tcp"
      description = "Prometheus UI"
      cidr_blocks = "${chomp(data.http.myip.response_body)}/32"
    },
    {
      from_port   = 9100
      to_port     = 9100
      protocol    = "tcp"
      description = "node_exporter from VPC"
      cidr_blocks = "10.20.0.0/16"
    }
  ]
  egress_rules = ["all-all"]
}
