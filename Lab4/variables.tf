variable "name" {
  description = "Nom de base des ressources (suffixé automatiquement par le workspace)"
  type        = string
  default     = "ec2-lchavin"
}

variable "instance_type" {
  description = "Type d'instance EC2"
  type        = string
  default     = "t2.micro"
}

variable "aws_region" {
  description = "Région AWS cible"
  type        = string
  default     = "eu-west-3"
}

variable "asg_min_size" {
  description = "Nombre minimum d'instances dans l'Auto Scaling Group"
  type        = number
  default     = 1

  validation {
    condition     = var.asg_min_size >= 0
    error_message = "asg_min_size doit être supérieur ou égal à 0."
  }
}

variable "asg_max_size" {
  description = "Nombre maximum d'instances dans l'Auto Scaling Group"
  type        = number
  default     = 2

  validation {
    condition     = var.asg_max_size >= 1
    error_message = "asg_max_size doit être supérieur ou égal à 1."
  }
}

variable "asg_desired_capacity" {
  description = "Capacité désirée de l'Auto Scaling Group (par défaut : égale à asg_min_size)"
  type        = number
  default     = null
}

variable "public_key_path" {
  description = "Chemin vers la clé publique SSH (par défaut : ec2_key.pub dans le dossier)"
  type        = string
  default     = null
}
