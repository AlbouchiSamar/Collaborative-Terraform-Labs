module "webserver" {
  source = "./modules/webserver"

  nginx_image  = var.nginx_image
  python_image = var.python_image
  network_name = var.network_name
  host_port    = var.host_port
}
