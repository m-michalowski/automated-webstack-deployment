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

variable "ssh_public_key_path" {
  description = "Path to the public SSH key used for initial EC2 access."
  type        = string
  default     = "~/.ssh/m-michalowski.pub"
}

variable "my_ip_cidr" {
  description = "Your public IP address in CIDR notation, used for SSH access."
  type        = string
}

variable "server_name" {
  description = "Name tag used for the EC2 instance and related resources."
  type        = string
}
