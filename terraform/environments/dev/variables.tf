variable "docker_host" {
  description = "Docker daemon socket or host URI"
  type        = string
  default     = "unix:///home/nethmin/.docker/desktop/docker.sock"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

variable "nginx_container_name" {
  description = "Name of the Nginx container"
  type        = string
  default     = "dev-nginx"
}

variable "nginx_external_port" {
  description = "Host port exposed for Nginx"
  type        = number
  default     = 8080
}

variable "nginx_memory_mb" {
  description = "Memory limit for the Nginx container in MB"
  type        = number
  default     = 128
}
