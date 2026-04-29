output "instance_public_ip" {
  description = "Public IP address of the EC2 instance."
  value       = aws_instance.main.public_ip
}

output "instance_public_dns" {
  description = "Public DNS name of the EC2 instance."
  value       = aws_instance.main.public_dns
}

output "ssh_command" {
  description = "SSH command for connecting to the EC2 instance."
  value       = "ssh ec2-user@${aws_instance.main.public_dns}"
}

resource "local_file" "inventory" {
  content = templatefile("templates/inventory.tpl",
    {
      instance_public_ip = aws_instance.main.public_ip
    }
  )
  filename = "../ansible/inventory.ini"
}
