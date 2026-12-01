variable "aws_region" {
  description = "Région AWS cible"
  type        = string
  default     = "eu-west-3"
}

variable "vpc_name" {
  description = "Tag Name du VPC partagé pour le Lab 5"
  type        = string
  default     = "Lab5-6"
}

variable "student_pair" {
  description = "Identifiant du binôme (ex: student_5_6), utilisé pour retrouver le sous-réseau student_X_Y_Private et préfixer les ASG"
  type        = string
  default     = "student_19_6"
}

variable "private_subnet_name" {
  description = "Tag Name exact du sous-réseau privé créé par Student X (par défaut : <student_pair>_Private)"
  type        = string
  default     = null
}

variable "internal_sg_name" {
  description = "Nom (group-name) du Security Group interne créé par Student X"
  type        = string
  default     = "internal"
}

variable "target_group_names" {
  description = "Noms des Target Groups de l'ALB créé par Student X (clés : nginx, tomcat). Laisser vide tant que Student X n'a pas déployé l'ALB."
  type        = map(string)
  default     = {}
}

variable "apps" {
  description = "Les 2 applications déployées via le module ASG (correspondent aux chemins /nginx et /tomcat de l'ALB)"
  type        = list(string)
  default     = ["nginx", "tomcat"]
}

variable "instance_type" {
  description = "Type d'instance EC2 (t2.micro ou t3.micro)"
  type        = string
  default     = "t3.micro"
}

variable "asg_min_size" {
  description = "Nombre minimum d'instances par ASG"
  type        = number
  default     = 2
}

variable "asg_max_size" {
  description = "Nombre maximum d'instances par ASG"
  type        = number
  default     = 2
}
