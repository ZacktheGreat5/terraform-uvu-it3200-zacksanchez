variable "aws_region" {
  type    = string
  default = "us-west-2"
}

variable "course" {
  type    = string
  default = "it3200"
}

variable "student_name" {
  type        = string
  description = "1098"
  default     = "ZackSanchez"
}

variable "ubuntu_instance_type" {
  type    = string
  default = "t3.micro"
}

variable "windows_instance_type" {
  type    = string
  default = "t3.micro"
}

variable "kali_instance_type" {
  type    = string
  default = "t3.micro"
}

variable "ubuntu_ami_name_filter" {
  type    = string
  default = "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"
}

variable "windows_ami_name_filter" {
  type    = string
  default = "Windows_Server-2022-English-Full-Base-*"
}

variable "kali_ami_name_filter" {
  type    = string
  default = "debian-kali-last-snapshot-amd64-*"
}