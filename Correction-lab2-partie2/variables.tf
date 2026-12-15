variable "nginx_image" {
  description = "Image Docker utilisée pour le frontend Nginx"
  type        = string
  default     = "nginx:latest"
}

variable "python_image" {
  description = "Image Docker utilisée pour le backend Python"
  type        = string
  default     = "python:3.12-slim"
}

variable "network_name" {
  description = "Nom du réseau Docker"
  type        = string
  default     = "my_network"
}

variable "host_port" {
  description = "Port publié sur la machine hôte"
  type        = number
  default     = 8089
}
