data "aws_availability_zones" "available" {
  state = "available"
}

locals {
  azs = slice(data.aws_availability_zones.available.names, 0, 2)
}

module "vpc" {
  source = "./modules/vpc"

  name       = var.project
  cidr_block = var.vpc_cidr
}

module "subnets" {
  source = "./modules/subnets"

  name                 = var.project
  vpc_id               = module.vpc.vpc_id
  internet_gateway_id  = module.vpc.internet_gateway_id
  availability_zones   = local.azs
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
}

module "web_sg" {
  source = "./modules/security_group"

  name        = "${var.project}-web"
  description = "SSH and HTTP access for ${var.project}"
  vpc_id      = module.vpc.vpc_id

  ingress_rules = [
    {
      description = "SSH"
      protocol    = "tcp"
      from_port   = 22
      to_port     = 22
      cidr_blocks = var.ssh_cidr_blocks
    },
    {
      description = "App HTTP"
      protocol    = "tcp"
      from_port   = var.app_port
      to_port     = var.app_port
      cidr_blocks = var.http_cidr_blocks
    },
  ]
}

module "web" {
  source = "./modules/ec2"

  name               = "${var.project}-web"
  instance_type      = var.instance_type
  subnet_id          = module.subnets.public_subnet_ids[0]
  security_group_ids = [module.web_sg.security_group_id]
  key_name           = var.key_name

  user_data = templatefile("${path.module}/templates/user_data.sh.tftpl", {
    repo_url = var.app_repo_url
    app_port = var.app_port
  })
}
