variable "db_password" {
  description = "Mdp admin de la bdd"
  type        = string
  sensitive   = true
}

variable "bastion_sg_id" {
  description = "Id du bastion"
  type        = string
  default     = null
}
