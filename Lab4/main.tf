locals {
  name_prefix     = "${var.name}-${terraform.workspace}"
  public_key_path = coalesce(var.public_key_path, "${path.module}/ec2_key.pub")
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

data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }

  filter {
    name   = "default-for-az"
    values = ["true"]
  }
}

resource "aws_key_pair" "ssh_key" {
  key_name   = "${local.name_prefix}-key"
  public_key = file(local.public_key_path)
}

resource "aws_security_group" "allow_ssh" {
  name        = "allow-ssh-${local.name_prefix}"
  description = "Autorise les connexions SSH pour ${local.name_prefix}"
  vpc_id      = data.aws_vpc.default.id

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

  tags = {
    Name      = "allow-ssh-${local.name_prefix}"
    Workspace = terraform.workspace
  }
}

resource "aws_launch_template" "my_vm" {
  name_prefix   = "${local.name_prefix}-lt-"
  image_id      = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type
  key_name      = aws_key_pair.ssh_key.key_name

  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [aws_security_group.allow_ssh.id]
  }

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name      = local.name_prefix
      Workspace = terraform.workspace
    }
  }

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_autoscaling_group" "my_asg" {
  name                = "${local.name_prefix}-asg"
  vpc_zone_identifier = data.aws_subnets.default.ids
  min_size            = var.asg_min_size
  max_size            = var.asg_max_size
  desired_capacity    = coalesce(var.asg_desired_capacity, var.asg_min_size)

  launch_template {
    id      = aws_launch_template.my_vm.id
    version = "$Latest"
  }

  tag {
    key                 = "Name"
    value               = local.name_prefix
    propagate_at_launch = true
  }

  tag {
    key                 = "Workspace"
    value               = terraform.workspace
    propagate_at_launch = true
  }
}
