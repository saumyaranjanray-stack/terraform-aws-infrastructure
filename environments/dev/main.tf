module "vpc" {
  source = "../../modules/vpc"

  vpc_cidr          = var.vpc_cidr
  subnet_cidr       = var.private_subnet_cidr
  availability_zone = var.availability_zone
  project_name      = var.project_name
}