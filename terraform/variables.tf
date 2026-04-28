variable "aws_region" {
  description = "AWS region where Terraform will create resources."
  type        = string
  default     = "eu-north-1"
}

variable "aws_profile" {
  description = "Optional AWS profile name from ~/.aws/credentials. Leave null to use environment variables."
  type        = string
  default     = null
}

variable "bootstrap_public_key" {
  description = "Public SSH key for initial ec2-user access"
  type        = string
}

variable "ansible_public_key" {
  description = "Public SSH key for the ansible user"
  type        = string
}

variable "my_ip_cidr" {
  description = "Your public IP address in CIDR notation, used for SSH access."
  type        = string
}

variable "server_name" {
  description = "Name tag used for the EC2 instance and related resources."
  type        = string
}
