# ec2.tf - Replace data source with hardcoded AMI

# REMOVE this entire block:
# data "aws_ami" "ubuntu" { ... }

# USE hardcoded AMI:
locals {
  ubuntu_ami = "ami-0c1a7f89451184c8b"  # Ubuntu 22.04 LTS, ap-south-1
}

# Bastion Host (Public)
resource "aws_instance" "bastion" {
  ami                    = local.ubuntu_ami
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public[0].id
  vpc_security_group_ids = [aws_security_group.public.id]
  key_name               = var.key_name

  tags = {
    Name        = "${var.project_name}-bastion"
    Environment = var.environment
  }
}

# Private App Server
resource "aws_instance" "private" {
  ami                    = local.ubuntu_ami
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.private[0].id
  vpc_security_group_ids = [aws_security_group.private.id]
  key_name               = var.key_name

  tags = {
    Name        = "${var.project_name}-private-app"
    Environment = var.environment
  }
}