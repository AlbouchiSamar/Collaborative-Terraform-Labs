module "networking" {
  source = "./modules/networking"

  vpc_cidr    = var.vpc_cidr
  subnet_cidr = var.subnet_cidr
}

module "computing" {
  source = "./modules/computing"

  vpc_id         = module.networking.vpc_id
  subnet_id      = module.networking.subnet_id
  instance_type  = var.instance_type
  instance_count = var.instance_count
}
