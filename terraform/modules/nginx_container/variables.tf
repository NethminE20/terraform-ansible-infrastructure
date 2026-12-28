variable "container_name" {
  description = "Name of the Nginx Docker container"
  type        = string
}

variable "network_name" {
  description = "Docker network to attach the container to"
  type        = string
}

variable "external_port" {
  description = "Host port exposed for Nginx"
  type        = number
}

variable "image_name" {
  description = "Docker image for Nginx"
  type        = string
  default     = "nginx:alpine"
}

variable "memory_mb" {
  description = "Memory limit for the container in MB"
  type        = number
  default     = 128
}

variable "restart_policy" {
  description = "Container restart policy"
  type        = string
  default     = "unless-stopped"
}

variable "environment" {
  description = "Environment label for the container"
  type        = string
  default     = "dev"
}
