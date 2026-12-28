output "container_id" {
  description = "Created Nginx container ID"
  value       = docker_container.nginx.id
}

output "container_name" {
  description = "Created Nginx container name"
  value       = docker_container.nginx.name
}

output "url" {
  description = "Nginx application URL"
  value       = "http://localhost:${var.external_port}"
}
