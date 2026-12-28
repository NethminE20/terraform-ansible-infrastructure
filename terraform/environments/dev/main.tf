module "network" {
  source = "../../modules/docker_network"

  network_name = "${var.environment}-network"
}

module "nginx" {
  source = "../../modules/nginx_container"

  container_name = var.nginx_container_name
  network_name   = module.network.network_name
  external_port  = var.nginx_external_port
  memory_mb      = var.nginx_memory_mb
  environment    = var.environment
}
