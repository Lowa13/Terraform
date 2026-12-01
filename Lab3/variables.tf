variable "name" {
  description = "Nom de l'instance EC2"
  type        = string
  default     = "ec2-lchavin"
}

variable "instance_type" {
  description = "Type d'instance EC2"
  type        = string
  default     = "t2.micro"
}

variable "aws_region" {
  description = "Région AWS"
  type        = string
  default     = "eu-west-3"
}

variable "availability_zone" {
  description = "Zone de disponibilité du sous-réseau à récupérer via datasource"
  type        = string
  default     = "eu-west-3a"
}

variable "public_key_path" {
  description = "Chemin vers la clé publique SSH"
  type        = string
  default     = null
}
