output "public_subnet_id" {
  description = "ID du sous-réseau public en eu-west-3a (pour le Bastion de Student B)"
  value       = aws_subnet.public_a.id
}

output "public_subnet_name" {
  description = "Tag Name du sous-réseau public (pour datasource côté Student B)"
  value       = aws_subnet.public_a.tags["Name"]
}

output "rds_security_group_id" {
  description = "ID du Security Group RDS"
  value       = aws_security_group.rds.id
}

output "rds_security_group_name" {
  description = "Nom du Security Group RDS"
  value       = aws_security_group.rds.name
}

output "rds_endpoint" {
  description = "Adresse de la base RDS PostgreSQL"
  value       = aws_db_instance.postgres.address
}
