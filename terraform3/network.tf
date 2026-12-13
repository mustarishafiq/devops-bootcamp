module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 5.0"

  name = "tf3-vpc"
  cidr = "10.20.0.0/16"

  azs             = ["ap-southeast-1a"]
  public_subnets  = ["10.20.1.0/24"]
  private_subnets = ["10.20.2.0/24"]

  enable_nat_gateway = true
  single_nat_gateway = true
}
