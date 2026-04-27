# automated-webstack-deployment

Small learning project for provisioning a basic AWS EC2 application server with Terraform.

The goal is to keep the first version intentionally simple: no remote backend, no database, no load balancer, no backups. This repository is a foundation for practicing Terraform first, then adding Ansible, Nginx, containers, Traefik, and GitLab CI/CD later.

## Current Scope

Terraform currently creates:

- an AWS EC2 key pair from a local public SSH key
- a security group in the default VPC
- SSH access from one configured public IP address
- HTTP access on port `80`
- one Amazon Linux 2023 EC2 instance
- output values for the public IP, public DNS name, and SSH command

The project uses the default VPC and default subnets to reduce the number of moving parts while learning the basics.

## Repository Layout

```text
terraform/
├── provider.tf               # Terraform and provider version and configuration
├── variables.tf              # Input variables
├── terraform.tfvars.example  # Example local variable values
├── network_data.tf           # Reads the default VPC and subnets
├── key_pair.tf               # Imports a public SSH key into AWS
├── sg.tf                     # Security group and rules
├── ec2.tf                    # EC2 instance
└── outputs.tf                # Useful values after apply
```

## Prerequisites

- Terraform `>= 1.14.0, < 2.0`
- an AWS account
- AWS credentials configured locally
- an SSH key pair on your machine

## Local AWS Credentials

GitLab CI/CD variables are available only inside GitLab pipelines. For local Terraform runs, configure AWS credentials on your laptop.

Create `~/.aws/credentials`:

```ini
[devops-learning]
aws_access_key_id = YOUR_ACCESS_KEY_ID
aws_secret_access_key = YOUR_SECRET_ACCESS_KEY
```

Create `~/.aws/config`:

```ini
[profile devops-learning]
region = eu-north-1
output = json
```

## Usage

Copy the example variables file:

```sh
cd terraform
cp terraform.tfvars.example terraform.tfvars
```

Edit `terraform.tfvars`:

- set `ssh_public_key_path` to your public SSH key
- set `my_ip_cidr` to your public IP address with `/32`
- adjust `server_name` if needed

You can check your public IP with:

```sh
curl https://checkip.amazonaws.com
```

Run Terraform:

```sh
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

After apply:

```sh
terraform output
terraform output ssh_command
```

When you are done practicing, destroy the resources:

```sh
terraform destroy
```

## Cost Notes

This project creates an EC2 instance with a public IPv4 address. Both can generate AWS costs. Keep the instance only while practicing and run `terraform destroy` when you no longer need it.

## Security Notes

- Do not commit `terraform.tfvars`, `terraform.tfstate`, private keys, or AWS credentials.
- SSH is restricted to `my_ip_cidr`.
- HTTP is open to the internet on port `80`.
- The public SSH key is uploaded to AWS; the private key stays on your laptop.

## Next Steps

Planned learning steps:

- create an Ansible inventory from Terraform outputs
- use Ansible to install and configure Nginx
- deploy a containerized demo application
- add Traefik as a reverse proxy
- introduce GitLab CI/CD
- later, add remote Terraform state when CI/CD starts managing infrastructure
