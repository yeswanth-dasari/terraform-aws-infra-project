provider "aws" {
  region = var.aws_region
}

module "vpc" {
  source = "./modules/vpc"
  name   = "${var.project_name}-vpc"
  cidr   = var.vpc_cidr
  public_subnet_cidrs = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  tags = var.tags
}

module "alb" {
  source = "./modules/alb"
  name   = "${var.project_name}-alb"
  vpc_id = module.vpc.vpc_id
  public_subnets = module.vpc.public_subnet_ids
  tags = var.tags
}

module "ec2" {
  source = "./modules/ec2"
  name   = "${var.project_name}-app"
  subnet_ids = module.vpc.private_subnet_ids
  ami = var.ami_id
  instance_type = var.instance_type
  tags = var.tags
}
