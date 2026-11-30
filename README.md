Made by Zack Sanchez

Course - IT3200 UVU

Cloud Provider - AWS


Each VM runs a different OS on t3.micro

1 - Linux
2 - Windows
3 - Kali


Image Publisher and Image Identifier

Ubuntu - (owner `099720109477`) - `ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*`

Windows - (owner `amazon`) - `Windows_Server-2022-English-Full-Base-*`

Kali - (owner `aws-marketplace`) - `debian-kali-last-snapshot-amd64-*`


Terraform Variables Used to Select Each Image

`ubuntu_ami_name_filter`
`windows_ami_name_filter`
`kali_ami_name_filter`


Prerequisites

Terraform Version 1.5.0
AWS CLI Intstalled and Configured with IAM User with EC2 permissions
Kali Subscription on AWS Marketplace


Deployment

Clone this github repository using git clone

cd terraform-uvu-ut3200-zacksanchez

terraform init

terraform plan

terraform apply

type yes when asked

to change the name either edit the variable name or use a command

to destroy tyoe terraform destroy in your console
