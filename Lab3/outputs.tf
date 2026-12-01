output "instance_public_ip" {
  description = "Adresse IP publique"
  value       = aws_instance.my_vm.public_ip
}

output "instance_public_dns" {
  description = "DNS public"
  value       = aws_instance.my_vm.public_dns
}

output "ssh_command" {
  description = "Commande SSH"
  value       = "ssh -i ./ec2_key ec2-user@${aws_instance.my_vm.public_ip}"
}
