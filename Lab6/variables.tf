variable "db_password" {
  description = "Mot de passe administrateur de la base RDS PostgreSQL (min 8 caractères, sans / @ \" ni espace)"
  type        = string
  sensitive   = true
}

variable "bastion_sg_id" {
  description = "Step 3 : ID du Security Group Bastion de Student B (laisser null au Step 1)"
  type        = string
  default     = null
}
