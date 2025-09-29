provider "aws" {
  region = var.region
}

data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

resource "aws_security_group" "sg_ssh" {
  name        = "encontro8-sg-ssh"
  description = "Permitir acesso SSH"
  vpc_id      = data.aws_vpc.default.id

  ingress {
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

resource "aws_instance" "vm_micro" {
  ami                    = var.ami
  instance_type          = var.instance_type
  subnet_id              = element(data.aws_subnets.default.ids, 0)
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.sg_ssh.id]

  tags = {
    Name = "juliana-terraform"
  }
}
