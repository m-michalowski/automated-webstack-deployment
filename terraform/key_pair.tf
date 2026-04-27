resource "aws_key_pair" "deployer" {
  key_name   = "devops-learning-deployer"
  public_key = file(pathexpand(var.ssh_public_key_path))
}
