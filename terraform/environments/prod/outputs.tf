output "container_name" {
  description = "Created Nginx container name"
  value       = module.nginx.container_name
}

output "container_id" {
  description = "Created Nginx container ID"
  value       = module.nginx.container_id
}

output "nginx_url" {
  description = "Nginx application URL"
  value       = module.nginx.url
}

output "docker_network" {
  description = "Created Docker network"
  value       = module.network.network_name
}
