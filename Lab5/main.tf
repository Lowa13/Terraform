locals {
  private_subnet_name = coalesce(var.private_subnet_name, "${var.student_pair}_Private")
}

data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }
}

# VPC "Lab5-6"
data "aws_vpc" "lab" {
  filter {
    name   = "tag:Name"
    values = [var.vpc_name]
  }
}

# Sous-réseau privé "student_X_Y_Private" créé par Student X
data "aws_subnet" "private" {
  vpc_id = data.aws_vpc.lab.id

  filter {
    name   = "tag:Name"
    values = [local.private_subnet_name]
  }
}

# Security Group "internal" créé par Student X
data "aws_security_group" "internal" {
  vpc_id = data.aws_vpc.lab.id

  filter {
    name   = "group-name"
    values = [var.internal_sg_name]
  }
}

# Target Groups de l'ALB créé par Student X (pour /nginx et /tomcat)
data "aws_lb_target_group" "student_x" {
  for_each = var.target_group_names
  name     = each.value
}

module "asg" {
  for_each = toset(var.apps)
  source   = "./modules/asg"

  name              = "${var.student_pair}-${each.key}"
  ami_id            = data.aws_ami.amazon_linux.id
  instance_type     = var.instance_type
  min_size          = var.asg_min_size
  max_size          = var.asg_max_size
  subnet_ids        = [data.aws_subnet.private.id]
  security_group_id = data.aws_security_group.internal.id
  target_group_arns = contains(keys(data.aws_lb_target_group.student_x), each.key) ? [data.aws_lb_target_group.student_x[each.key].arn] : []
  user_data = <<-EOF
    #!/bin/bash
    TOKEN=$(curl -s -X PUT http://169.254.169.254/latest/api/token -H "X-aws-ec2-metadata-token-ttl-seconds: 300")
    ID=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/instance-id)
    mkdir -p /srv/${each.key}
    echo "<h1>${each.key}</h1><p>served by $ID</p>" | tee /srv/index.html /srv/${each.key}/index.html
    cd /srv && nohup python3 -m http.server 80 >/dev/null 2>&1 &
  EOF
}
