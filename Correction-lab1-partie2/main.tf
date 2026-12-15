module "networking" {
  source = "./modules/networking"
}

module "computing" {
  source = "./modules/computing"

  vpc_id    = module.networking.vpc_id
  subnet_id = module.networking.subnet_id
}
