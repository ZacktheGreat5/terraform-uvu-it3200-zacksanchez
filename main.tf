data "aws_vpc" "default" {
  default = true
}

resource "aws_security_group" "vm" {
  name        = "uvu-${var.course}-${var.student_name}-sg"
  description = "No inbound access; egress only"
  vpc_id      = data.aws_vpc.default.id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical
  filter {
    name   = "name"
    values = [var.ubuntu_ami_name_filter]
  }
}

data "aws_ami" "windows" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = [var.windows_ami_name_filter]
  }
}

data "aws_ami" "kali" {
  most_recent = true
  owners      = ["aws-marketplace"]
  filter {
    name   = "name"
    values = [var.kali_ami_name_filter]
  }
}

#VMs
module "ubuntu" {
  source             = "./modules/vm"
  name               = "ubuntu-uvu-${var.course}-${var.student_name}"
  os                 = "ubuntu"
  ami_id             = data.aws_ami.ubuntu.id
  instance_type      = var.ubuntu_instance_type
  security_group_ids = [aws_security_group.vm.id]
}

module "windows" {
  source             = "./modules/vm"
  name               = "windows-uvu-${var.course}-${var.student_name}"
  os                 = "windows"
  ami_id             = data.aws_ami.windows.id
  instance_type      = var.windows_instance_type
  security_group_ids = [aws_security_group.vm.id]
}

module "kali" {
  source             = "./modules/vm"
  name               = "kali-uvu-${var.course}-${var.student_name}"
  os                 = "kali"
  ami_id             = data.aws_ami.kali.id
  instance_type      = var.kali_instance_type
  security_group_ids = [aws_security_group.vm.id]
}