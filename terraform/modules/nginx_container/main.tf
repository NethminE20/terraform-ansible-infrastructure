resource "docker_image" "nginx" {
  name         = var.image_name
  keep_locally = true
}

resource "docker_container" "nginx" {
  name  = var.container_name
  image = docker_image.nginx.image_id

  restart = var.restart_policy
  memory  = var.memory_mb

  labels {
    label = "environment"
    value = var.environment
  }

  labels {
    label = "managed_by"
    value = "terraform"
  }

  networks_advanced {
    name = var.network_name
  }

  ports {
    internal = 80
    external = var.external_port
    ip       = "127.0.0.1"
  }
}
