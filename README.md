# automated-webstack-deployment

Small learning project for provisioning a basic AWS EC2 application server with Terraform.

The current version is intentionally simple: no remote backend, no database, no load balancer, and no backups yet. The main focus is learning Terraform fundamentals, EC2 provisioning, SSH access design, and preparing the project for later Ansible and GitLab CI/CD work.

## Current Scope

Terraform currently creates:

- an AWS EC2 key pair in AWS from the provided public key for initial `ec2-user` access
- a security group in the default VPC
- SSH access from one configured public IP address
- HTTP access on port `80`
- one Amazon Linux 2023 EC2 instance
- an `ansible` user created through `cloud-init` in `user_data`
- output values for the public IP, public DNS name, and SSH command

The project uses the default VPC and default subnets to reduce complexity while learning the basics.

## Repository Layout

```text
terraform/
├── provider.tf               # Terraform and AWS provider configuration
├── variables.tf              # Input variables
├── terraform.tfvars.example  # Example local variable values
├── network_data.tf           # Reads the default VPC and subnets
├── key_pair.tf               # Registers the bootstrap EC2 key pair in AWS
├── sg.tf                     # Security group and rules
├── ec2.tf                    # EC2 instance and cloud-init user bootstrap
└── outputs.tf                # Useful values after apply
```

## Prerequisites

- Terraform `>= 1.14.0, < 2.0`
- an AWS account
- AWS credentials configured locally
- one public SSH key for `ec2-user` bootstrap access
- one public SSH key for the `ansible` user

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

- set `bootstrap_public_key` to the public key used for initial `ec2-user` access
- set `ansible_public_key` to the public key used for the `ansible` user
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

The EC2 instance can be reached in two ways:

- `ec2-user` through the AWS key pair created by Terraform
- `ansible` through the public key injected by `cloud-init` in `user_data`

Example:

```sh
ssh -i ~/.ssh/ansible-bootstrap ansible@PUBLIC_IP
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
- Terraform receives only public SSH keys as input.
- Private keys stay on your laptop now and can later be stored in GitLab CI/CD variables.

## Next Steps

Planned next steps:

- generate Ansible inventory from Terraform outputs
- rebuild the Ansible part from scratch with a simpler layout
- install Docker and Nginx with Ansible
- add Traefik as a reverse proxy
- introduce GitLab CI/CD
- later, add remote Terraform state when CI/CD starts managing infrastructure
