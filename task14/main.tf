provider "aws" {
  region = var.aws_region
}


module "network" {
  source     = "./modules/network"
  project_id = var.project_id
  aws_region = var.aws_region
}

module "network_security" {
  source           = "./modules/network_security"
  project_id       = var.project_id
  vpc_id           = module.network.vpc_id
  allowed_ip_range = var.allowed_ip_range
}

module "application" {
  source             = "./modules/application"
  project_id         = var.project_id
  subnet_ids         = module.network.subnet_ids
  ssh_sg_id          = module.network_security.ssh_sg_id
  public_http_sg_id  = module.network_security.public_http_sg_id
  private_http_sg_id = module.network_security.private_http_sg_id
  instance_type      = var.instance_type
  vpc_id             = module.network.vpc_id # ADD THIS
}