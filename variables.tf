variable "image_name" {
  description = "Image Docker"
  type        = string
  default     = "nginx:latest"
}

variable "container_name_prefix" {
  description = "Nom Conteneur"
  type        = string
  default     = "nginx-lab2"
}

variable "container_memory" {
  description = "Mémoire"
  type        = number
  default     = 128
}

variable "privileged" {
  description = "Exécuter le conteneur en mode privilégié"
  type        = bool
  default     = false
}

variable "container_count" {
  description = "Nombre de conteneurs"
  type        = number
  default     = 5
}

variable "internal_port" {
  description = "Port interne"
  type        = number
  default     = 80
}

variable "starting_port" {
  description = "Port externe"
  type        = number
  default     = 3000
}