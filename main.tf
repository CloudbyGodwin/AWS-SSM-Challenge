module "vpc_a" {
  source     = "./modules/vpc"
  vpc_name   = "${var.project_prefix}-vpc-a"
  cidr_block = var.vpc1_cidr
}

module "vpc_b" {
  source     = "./modules/vpc"
  vpc_name   = "${var.project_prefix}-vpc-b"
  cidr_block = var.vpc2_cidr
}

