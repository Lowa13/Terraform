terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "eu-west-3"
}

resource "aws_key_pair" "ssh_key" {
  key_name   = "ec2-key-chavin"
  public_key = file("${path.module}/ec2_key.pub")
}

resource "aws_security_group" "allow_ssh" {
  name        = "allow-ssh-chavin"
  description = "Autorise les connexions SSH"
  vpc_id      = "vpc-01b6138c71cc82aba"

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "my_vm" {
  ami                         = "ami-092c64119783c2f31"
  instance_type               = "t2.micro"
  subnet_id                   = "subnet-0855fbfcf29f845c3"
  vpc_security_group_ids      = [aws_security_group.allow_ssh.id]
  key_name                    = aws_key_pair.ssh_key.key_name
  associate_public_ip_address = true

  tags = {
    Name = "ec2-chavin"
  }
}

output "instance_public_ip" {
  description = "Adresse IP publique de l'instance EC2"
  value       = aws_instance.my_vm.public_ip
}

output "ssh_command" {
  description = "Commande SSH"
  value       = "ssh -i ./ec2_key ec2-user@${aws_instance.my_vm.public_ip}"
}