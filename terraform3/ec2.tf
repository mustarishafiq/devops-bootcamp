data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }
}

data "aws_ssm_parameter" "tunnel_token" {
  name = "/devops-bootcamp-2026/tunnel-token"
}

module "my_server_public" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "~> 5.0"

  name                   = "tf3-public-server"
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = "t3.micro"
  subnet_id              = module.vpc.public_subnets[0]
  vpc_security_group_ids = [module.sg.security_group_id]
  iam_instance_profile   = "EC2-SSM-Role"
  user_data              = templatefile("${path.module}/userdata.sh", {})
}

module "my_server_private" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "~> 5.0"

  name                 = "tf3-private-tunnel"
  ami                  = data.aws_ami.ubuntu.id
  instance_type        = "t3.micro"
  subnet_id            = module.vpc.private_subnets[0]
  iam_instance_profile = "EC2-SSM-Role"
  user_data = templatefile("${path.module}/userdata-tunnel.sh", {
    tunnel_token = data.aws_ssm_parameter.tunnel_token.value
  })
}
