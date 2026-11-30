output "name" {
  value = var.name
}

output "instance_id" {
  value = aws_instance.this.id
}

output "ami_id" {
  value = aws_instance.this.ami
}