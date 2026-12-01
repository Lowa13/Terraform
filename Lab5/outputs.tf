output "ami_id" {
  description = "ID de l'AMI Amazon Linux 2023 récupérée via datasource"
  value       = data.aws_ami.amazon_linux.id
}

output "vpc_id" {
  description = "ID du VPC Lab5-6 récupéré via datasource"
  value       = data.aws_vpc.lab.id
}

output "private_subnet_id" {
  description = "ID du sous-réseau privé de Student X récupéré via datasource"
  value       = data.aws_subnet.private.id
}

output "internal_sg_id" {
  description = "ID du Security Group internal récupéré via datasource"
  value       = data.aws_security_group.internal.id
}

output "asg_names" {
  description = "Noms des Auto Scaling Groups déployés (nginx et tomcat)"
  value       = { for k, m in module.asg : k => m.asg_name }
}

output "asg_arns" {
  description = "ARNs des Auto Scaling Groups déployés"
  value       = { for k, m in module.asg : k => m.asg_arn }
}

output "launch_template_ids" {
  description = "IDs des Launch Templates déployés"
  value       = { for k, m in module.asg : k => m.launch_template_id }
}
