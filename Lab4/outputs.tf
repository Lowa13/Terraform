output "workspace" {
  description = "Workspace Terraform actif"
  value       = terraform.workspace
}

output "asg_name" {
  description = "Nom de l'Auto Scaling Group"
  value       = aws_autoscaling_group.my_asg.name
}

output "asg_min_size" {
  description = "Capacité minimale de l'Auto Scaling Group"
  value       = aws_autoscaling_group.my_asg.min_size
}

output "asg_max_size" {
  description = "Capacité maximale de l'Auto Scaling Group"
  value       = aws_autoscaling_group.my_asg.max_size
}

output "launch_template_id" {
  description = "ID du Launch Template"
  value       = aws_launch_template.my_vm.id
}

output "ami_id" {
  description = "ID de l'AMI utilisée"
  value       = data.aws_ami.amazon_linux.id
}

output "subnet_ids" {
  description = "IDs des sous-réseaux utilisés par l'ASG"
  value       = data.aws_subnets.default.ids
}
