variable "name" {
  description = "Nom de base de l'Auto Scaling Group et du Launch Template"
  type        = string
}

variable "ami_id" {
  description = "ID de l'AMI à utiliser dans le Launch Template"
  type        = string
}

variable "instance_type" {
  description = "Type d'instance EC2 (t2.micro ou t3.micro)"
  type        = string
  default     = "t3.micro"

  validation {
    condition     = contains(["t2.micro", "t3.micro"], var.instance_type)
    error_message = "instance_type doit être t2.micro ou t3.micro."
  }
}

variable "min_size" {
  description = "Nombre minimum d'instances dans l'Auto Scaling Group"
  type        = number
  default     = 2
}

variable "max_size" {
  description = "Nombre maximum d'instances dans l'Auto Scaling Group"
  type        = number
  default     = 2
}

variable "desired_capacity" {
  description = "Capacité désirée de l'ASG (par défaut : égale à min_size)"
  type        = number
  default     = null
}

variable "subnet_ids" {
  description = "Liste des IDs de sous-réseaux sur lesquels déployer l'ASG"
  type        = list(string)
}

variable "security_group_id" {
  description = "ID du Security Group à associer aux instances EC2 de l'ASG"
  type        = string
}

variable "target_group_arns" {
  description = "Liste des ARNs de Target Groups de l'ALB"
  type        = list(string)
  default     = []
}

variable "user_data" {
  description = "Script user_data (texte brut) exécuté au démarrage de chaque instance EC2"
  type        = string
  default     = ""
}

variable "key_name" {
  description = "Nom optionnel de la paire de clés SSH"
  type        = string
  default     = null
}
